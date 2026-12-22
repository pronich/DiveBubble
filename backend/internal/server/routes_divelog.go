package server

import (
	"context"
	"encoding/json"
	"errors"
	"io"
	"log"
	"net/http"
	"strconv"
	"time"

	"divebubble_be/internal/auth"
	"divebubble_be/internal/divelog"
	"divebubble_be/internal/upload"

	"github.com/google/uuid"
)

// maxImportFileSize just guards against an absurd or malformed upload; a real dive log export is a few MB at most.
const maxImportFileSize = 10 << 20

// maxDiveBodySize fits a very long dive with a point every two seconds.
const maxDiveBodySize = 4 << 20

func registerDiveLogRoutes(mux *http.ServeMux, svc *divelog.Service, uploadSvc *upload.Service, authIssuer *auth.TokenIssuer) {
	mux.HandleFunc("GET /divelog", withAuth(authIssuer, handleListDiveLog(svc)))
	mux.HandleFunc("POST /divelog", withAuth(authIssuer, handleCreateDiveLogEntry(svc)))
	mux.HandleFunc("POST /divelog/import", withAuth(authIssuer, handleImportDiveLog(svc)))
	// Open to guests too: they are the ones most likely to have a computer we don't read yet.
	mux.HandleFunc("POST /computer-requests", optionalAuth(authIssuer, handleRequestComputer(svc)))
	mux.HandleFunc("GET /dive-places", handleDivePlaces(svc))
	mux.HandleFunc("PUT /divelog/{id}", withAuth(authIssuer, handleUpdateDiveLogEntry(svc)))
	mux.HandleFunc("DELETE /divelog/{id}", withAuth(authIssuer, handleDeleteDiveLogEntry(svc)))
	mux.HandleFunc("POST /divelog/{id}/photo", withAuth(authIssuer, handleUploadDiveLogPhoto(svc, uploadSvc)))
	mux.HandleFunc("DELETE /divelog/{id}/photo", withAuth(authIssuer, handleDeleteDiveLogPhoto(svc)))
	mux.HandleFunc("PUT /divelog/{id}/original", withAuth(authIssuer, handlePutDiveOriginal(svc)))
}

func writeDiveLogError(w http.ResponseWriter, err error) {
	switch {
	case errors.Is(err, divelog.ErrNotFound):
		writeError(w, http.StatusNotFound, ErrCodeDiveLogEntryNotFound)
	case errors.Is(err, divelog.ErrForbidden):
		writeError(w, http.StatusForbidden, ErrCodeNotYourDiveLogEntry)
	case errors.Is(err, divelog.ErrInvalidArgument):
		writeError(w, http.StatusBadRequest, ErrCodeDiveDateTimeRequired)
	case errors.Is(err, divelog.ErrTimeTaken):
		writeError(w, http.StatusConflict, ErrCodeDiveTimeTaken)
	default:
		writeError(w, http.StatusInternalServerError, ErrCodeGeneric)
	}
}

type diveLogEntryResponse struct {
	ID              uuid.UUID               `json:"id"`
	TripID          *uuid.UUID              `json:"tripId,omitempty"`
	Source          string                  `json:"source"`
	DivedAt         time.Time               `json:"divedAt"`
	MaxDepthM       *float64                `json:"maxDepthM,omitempty"`
	AvgDepthM       *float64                `json:"avgDepthM,omitempty"`
	DurationMinutes *int                    `json:"durationMinutes,omitempty"`
	MinTemperatureC *float64                `json:"minTemperatureC,omitempty"`
	Country         *string                 `json:"country,omitempty"`
	SiteName        *string                 `json:"siteName,omitempty"`
	Latitude        *float64                `json:"latitude,omitempty"`
	Longitude       *float64                `json:"longitude,omitempty"`
	Notes           *string                 `json:"notes,omitempty"`
	ProfileSamples  []divelog.ProfileSample `json:"profileSamples,omitempty"`
	CreatedAt       time.Time               `json:"createdAt"`
	Gases           []divelog.Gas           `json:"gases,omitempty"`

	UTCOffsetMinutes *int            `json:"utcOffsetMinutes,omitempty"`
	PhotoURL         *string         `json:"photoUrl,omitempty"`
	Buddies          []divelog.Buddy `json:"buddies,omitempty"`
	ComputerDiveID   *string         `json:"computerDiveId,omitempty"`
	ChartVersion     *int            `json:"chartVersion,omitempty"`
	GroupID          *uuid.UUID      `json:"groupId,omitempty"`
	SharedByUserID   *uuid.UUID      `json:"sharedByUserId,omitempty"`
	SharedByName     *string         `json:"sharedByName,omitempty"`
	// Other people's entries of the same dive; only in the owner's own list.
	GroupMembers []groupMemberResponse `json:"groupMembers,omitempty"`
}

type groupMemberResponse struct {
	EntryID   uuid.UUID `json:"entryId"`
	UserID    uuid.UUID `json:"userId"`
	Name      string    `json:"name"`
	AvatarURL *string   `json:"avatarUrl,omitempty"`
}

func nullUUIDPtr(id uuid.NullUUID) *uuid.UUID {
	if !id.Valid {
		return nil
	}
	return &id.UUID
}

func toDiveLogEntryResponse(e divelog.Entry) diveLogEntryResponse {
	var tripID *uuid.UUID
	if e.TripID.Valid {
		tripID = &e.TripID.UUID
	}
	return diveLogEntryResponse{
		ID: e.ID, TripID: tripID, Source: string(e.Source), DivedAt: e.DivedAt,
		MaxDepthM: e.MaxDepthM, AvgDepthM: e.AvgDepthM, DurationMinutes: e.DurationMinutes, MinTemperatureC: e.MinTemperatureC,
		Country: e.Country, SiteName: e.SiteName, Latitude: e.Latitude, Longitude: e.Longitude, Notes: e.Notes,
		ProfileSamples: e.ProfileSamples, CreatedAt: e.CreatedAt, Gases: e.Gases, UTCOffsetMinutes: e.UTCOffsetMinutes,
		PhotoURL: e.PhotoURL, Buddies: e.Buddies, ComputerDiveID: e.ComputerDiveID, ChartVersion: e.ChartVersion,
		GroupID: nullUUIDPtr(e.GroupID), SharedByUserID: nullUUIDPtr(e.SharedByUserID),
	}
}

// withGroup adds who else is in the dive and the sharer's name, looked up once per sharer.
func withGroup(ctx context.Context, svc *divelog.Service, e divelog.Entry, members []divelog.GroupMember, names map[uuid.UUID]string) diveLogEntryResponse {
	out := toDiveLogEntryResponse(e)
	for _, m := range members {
		out.GroupMembers = append(out.GroupMembers, groupMemberResponse{EntryID: m.EntryID, UserID: m.UserID, Name: m.Name, AvatarURL: m.AvatarURL})
	}
	if by := e.SharedByUserID; by.Valid {
		name, ok := names[by.UUID]
		if !ok {
			name, _ = svc.Repo.UserName(ctx, by.UUID)
			names[by.UUID] = name
		}
		if name != "" {
			out.SharedByName = &name
		}
	}
	return out
}

// entryReply is a saved entry as its owner sees it, group included.
func entryReply(ctx context.Context, svc *divelog.Service, userID uuid.UUID, e divelog.Entry) diveLogEntryResponse {
	var members []divelog.GroupMember
	if e.GroupID.Valid {
		all, err := svc.Repo.GroupMembers(ctx, userID)
		if err == nil {
			members = all[e.ID]
		}
	}
	return withGroup(ctx, svc, e, members, map[uuid.UUID]string{})
}

func handleListDiveLog(svc *divelog.Service) func(http.ResponseWriter, *http.Request, uuid.UUID) {
	return func(w http.ResponseWriter, r *http.Request, userID uuid.UUID) {
		entries, members, err := svc.ListWithGroups(r.Context(), userID)
		if err != nil {
			writeError(w, http.StatusInternalServerError, ErrCodeGeneric)
			return
		}
		names := map[uuid.UUID]string{}
		out := make([]diveLogEntryResponse, len(entries))
		for i, e := range entries {
			out[i] = withGroup(r.Context(), svc, e, members[e.ID], names)
		}
		writeJSON(w, http.StatusOK, out)
	}
}

type createDiveLogEntryRequest struct {
	DivedAt         time.Time `json:"divedAt"`
	MaxDepthM       *float64  `json:"maxDepthM"`
	DurationMinutes *int      `json:"durationMinutes"`
	MinTemperatureC *float64  `json:"minTemperatureC"`
	Country         *string   `json:"country"`
	SiteName        *string   `json:"siteName"`
	Notes           *string   `json:"notes"`
	// Only read on create: a dive keeps the offset it was logged with.
	UTCOffsetMinutes *int `json:"utcOffsetMinutes"`
	// Also create-only, see divelog.CreateManualInput.
	ID      *uuid.UUID       `json:"id"`
	Gases   *[]divelog.Gas   `json:"gases"`
	Buddies *[]divelog.Buddy `json:"buddies"`
	// Sent together, and only when the app has read the dive from a computer.
	ComputerDiveID *string                 `json:"computerDiveId"`
	AvgDepthM      *float64                `json:"avgDepthM"`
	ProfileSamples []divelog.ProfileSample `json:"profileSamples"`
	ChartVersion   *int                    `json:"chartVersion"`
	// Absent leaves the group as it is, null leaves it; older app versions never send it.
	GroupID json.RawMessage `json:"groupId"`
	// Create-only: whose QR or suggestion the dive came from.
	SharedByUserID *uuid.UUID `json:"sharedByUserId"`
}

// group reads groupId: nil when absent, an invalid NullUUID for null.
func (r createDiveLogEntryRequest) group() (*uuid.NullUUID, error) {
	if len(r.GroupID) == 0 {
		return nil, nil
	}
	var id *uuid.UUID
	if err := json.Unmarshal(r.GroupID, &id); err != nil {
		return nil, err
	}
	if id == nil {
		return &uuid.NullUUID{}, nil
	}
	return &uuid.NullUUID{UUID: *id, Valid: true}, nil
}

func (r createDiveLogEntryRequest) computerData() *divelog.ComputerData {
	if r.ComputerDiveID == nil || len(r.ProfileSamples) == 0 {
		return nil
	}
	return &divelog.ComputerData{DiveID: *r.ComputerDiveID, AvgDepthM: r.AvgDepthM, ProfileSamples: r.ProfileSamples, ChartVersion: r.ChartVersion}
}

func orEmpty[T any](items *[]T) []T {
	if items == nil {
		return nil
	}
	return *items
}

func handleCreateDiveLogEntry(svc *divelog.Service) func(http.ResponseWriter, *http.Request, uuid.UUID) {
	return func(w http.ResponseWriter, r *http.Request, userID uuid.UUID) {
		var req createDiveLogEntryRequest
		dec := json.NewDecoder(io.LimitReader(r.Body, maxDiveBodySize))
		if err := dec.Decode(&req); err != nil {
			writeError(w, http.StatusBadRequest, ErrCodeGeneric)
			return
		}

		group, err := req.group()
		if err != nil {
			writeError(w, http.StatusBadRequest, ErrCodeGeneric)
			return
		}
		var groupID *uuid.UUID
		if group != nil && group.Valid {
			groupID = &group.UUID
		}
		e, err := svc.CreateManual(r.Context(), userID, divelog.CreateManualInput{
			DivedAt: req.DivedAt, MaxDepthM: req.MaxDepthM, DurationMinutes: req.DurationMinutes,
			MinTemperatureC: req.MinTemperatureC, Country: req.Country, SiteName: req.SiteName, Notes: req.Notes,
			UTCOffsetMinutes: req.UTCOffsetMinutes, ID: req.ID,
			Gases: orEmpty(req.Gases), Buddies: orEmpty(req.Buddies), Computer: req.computerData(),
			GroupID: groupID, SharedByUserID: req.SharedByUserID,
		})
		if err != nil {
			writeDiveLogError(w, err)
			return
		}
		writeJSON(w, http.StatusCreated, entryReply(r.Context(), svc, userID, e))
	}
}

func handleUpdateDiveLogEntry(svc *divelog.Service) func(http.ResponseWriter, *http.Request, uuid.UUID) {
	return func(w http.ResponseWriter, r *http.Request, userID uuid.UUID) {
		id, err := uuid.Parse(r.PathValue("id"))
		if err != nil {
			writeError(w, http.StatusBadRequest, ErrCodeGeneric)
			return
		}

		var req createDiveLogEntryRequest
		dec := json.NewDecoder(io.LimitReader(r.Body, maxDiveBodySize))
		if err := dec.Decode(&req); err != nil {
			writeError(w, http.StatusBadRequest, ErrCodeGeneric)
			return
		}

		group, err := req.group()
		if err != nil {
			writeError(w, http.StatusBadRequest, ErrCodeGeneric)
			return
		}
		e, err := svc.Update(r.Context(), id, userID, divelog.UpdateInput{
			DivedAt: req.DivedAt, MaxDepthM: req.MaxDepthM, DurationMinutes: req.DurationMinutes,
			MinTemperatureC: req.MinTemperatureC, Country: req.Country, SiteName: req.SiteName, Notes: req.Notes,
			Gases: req.Gases, Buddies: req.Buddies, Computer: req.computerData(), Group: group,
		})
		if err != nil {
			writeDiveLogError(w, err)
			return
		}
		writeJSON(w, http.StatusOK, entryReply(r.Context(), svc, userID, e))
	}
}

type importDiveLogResponse struct {
	Imported int `json:"imported"`
	Skipped  int `json:"skipped"`
	// Completed dives were already logged without a chart and got the file's.
	Completed int `json:"completed"`
}

func handleImportDiveLog(svc *divelog.Service) func(http.ResponseWriter, *http.Request, uuid.UUID) {
	return func(w http.ResponseWriter, r *http.Request, userID uuid.UUID) {
		if err := r.ParseMultipartForm(maxImportFileSize + 1<<20); err != nil {
			writeError(w, http.StatusBadRequest, ErrCodeGeneric)
			return
		}
		file, _, err := r.FormFile("file")
		if err != nil {
			writeError(w, http.StatusBadRequest, ErrCodeGeneric)
			return
		}
		defer file.Close()

		data, err := io.ReadAll(io.LimitReader(file, maxImportFileSize))
		if err != nil {
			writeError(w, http.StatusBadRequest, ErrCodeGeneric)
			return
		}

		result, err := svc.Import(r.Context(), userID, data)
		if err != nil {
			switch {
			case errors.Is(err, divelog.ErrInvalidUDDF):
				writeError(w, http.StatusBadRequest, ErrCodeInvalidUDDFFile)
			case errors.Is(err, divelog.ErrInvalidCSV):
				writeError(w, http.StatusBadRequest, ErrCodeInvalidCSVFile)
			case errors.Is(err, divelog.ErrInvalidSQLite):
				writeError(w, http.StatusBadRequest, ErrCodeInvalidDivingLog6File)
			case errors.Is(err, divelog.ErrInvalidFIT):
				writeError(w, http.StatusBadRequest, ErrCodeInvalidFITFile)
			case errors.Is(err, divelog.ErrNoDivesInFIT):
				writeError(w, http.StatusBadRequest, ErrCodeNoDivesInFITFile)
			case errors.Is(err, divelog.ErrUnrecognizedFormat):
				writeError(w, http.StatusBadRequest, ErrCodeUnrecognizedDiveLogFormat)
			default:
				writeError(w, http.StatusInternalServerError, ErrCodeGeneric)
			}
			return
		}
		writeJSON(w, http.StatusOK, importDiveLogResponse{Imported: result.Imported, Skipped: result.Skipped, Completed: result.Completed})
	}
}

func handleDeleteDiveLogEntry(svc *divelog.Service) func(http.ResponseWriter, *http.Request, uuid.UUID) {
	return func(w http.ResponseWriter, r *http.Request, userID uuid.UUID) {
		id, err := uuid.Parse(r.PathValue("id"))
		if err != nil {
			writeError(w, http.StatusBadRequest, ErrCodeGeneric)
			return
		}
		if err := svc.Delete(r.Context(), id, userID); err != nil {
			writeDiveLogError(w, err)
			return
		}
		w.WriteHeader(http.StatusNoContent)
	}
}

func handleUploadDiveLogPhoto(svc *divelog.Service, uploadSvc *upload.Service) func(http.ResponseWriter, *http.Request, uuid.UUID) {
	return func(w http.ResponseWriter, r *http.Request, userID uuid.UUID) {
		id, err := uuid.Parse(r.PathValue("id"))
		if err != nil {
			writeError(w, http.StatusBadRequest, ErrCodeGeneric)
			return
		}
		if err := svc.CheckOwner(r.Context(), id, userID); err != nil {
			writeDiveLogError(w, err)
			return
		}
		file, header, err := parseUploadFile(r)
		if err != nil {
			writeError(w, http.StatusBadRequest, ErrCodeGeneric)
			return
		}
		defer file.Close()

		url, err := uploadSvc.Save("dives", file, header)
		if err != nil {
			writeUploadError(w, err)
			return
		}
		e, err := svc.SetPhoto(r.Context(), id, userID, &url)
		if err != nil {
			writeDiveLogError(w, err)
			return
		}
		writeJSON(w, http.StatusOK, entryReply(r.Context(), svc, userID, e))
	}
}

func handleDeleteDiveLogPhoto(svc *divelog.Service) func(http.ResponseWriter, *http.Request, uuid.UUID) {
	return func(w http.ResponseWriter, r *http.Request, userID uuid.UUID) {
		id, err := uuid.Parse(r.PathValue("id"))
		if err != nil {
			writeError(w, http.StatusBadRequest, ErrCodeGeneric)
			return
		}
		e, err := svc.SetPhoto(r.Context(), id, userID, nil)
		if err != nil {
			writeDiveLogError(w, err)
			return
		}
		writeJSON(w, http.StatusOK, entryReply(r.Context(), svc, userID, e))
	}
}

// handlePutDiveOriginal takes the bytes a computer gave for this dive, as ?format=shearwater&model=N.
func handlePutDiveOriginal(svc *divelog.Service) func(http.ResponseWriter, *http.Request, uuid.UUID) {
	return func(w http.ResponseWriter, r *http.Request, userID uuid.UUID) {
		id, err := uuid.Parse(r.PathValue("id"))
		model, modelErr := strconv.Atoi(r.URL.Query().Get("model"))
		if err != nil || modelErr != nil {
			writeError(w, http.StatusBadRequest, ErrCodeGeneric)
			return
		}
		data, err := io.ReadAll(io.LimitReader(r.Body, divelog.MaxComputerOriginalSize+1))
		if err != nil {
			writeError(w, http.StatusBadRequest, ErrCodeGeneric)
			return
		}
		err = svc.SetComputerOriginal(r.Context(), id, userID, r.URL.Query().Get("format"), model, data)
		switch {
		case err == nil:
			w.WriteHeader(http.StatusNoContent)
		case errors.Is(err, divelog.ErrInvalidArgument):
			writeError(w, http.StatusBadRequest, ErrCodeGeneric)
		default:
			writeDiveLogError(w, err)
		}
	}
}

func handleRequestComputer(svc *divelog.Service) func(http.ResponseWriter, *http.Request, uuid.UUID) {
	return func(w http.ResponseWriter, r *http.Request, userID uuid.UUID) {
		var req struct {
			Model string `json:"model"`
		}
		if err := json.NewDecoder(io.LimitReader(r.Body, 1<<12)).Decode(&req); err != nil {
			writeError(w, http.StatusBadRequest, ErrCodeGeneric)
			return
		}
		if err := svc.RequestComputer(r.Context(), userID, req.Model); err != nil {
			if errors.Is(err, divelog.ErrInvalidComputerModel) {
				writeError(w, http.StatusBadRequest, ErrCodeGeneric)
				return
			}
			log.Printf("request computer: %v", err)
			writeError(w, http.StatusInternalServerError, ErrCodeGeneric)
			return
		}
		w.WriteHeader(http.StatusNoContent)
	}
}

// handleDivePlaces suggests countries, or with ?country= the sites in one, from places several divers logged.
func handleDivePlaces(svc *divelog.Service) http.HandlerFunc {
	return func(w http.ResponseWriter, r *http.Request) {
		var (
			names []string
			err   error
		)
		if country := r.URL.Query().Get("country"); country != "" {
			names, err = svc.Repo.SitesIn(r.Context(), country)
		} else {
			names, err = svc.Repo.Countries(r.Context())
		}
		if err != nil {
			log.Printf("dive places: %v", err)
			writeError(w, http.StatusInternalServerError, ErrCodeGeneric)
			return
		}
		writeJSON(w, http.StatusOK, map[string][]string{"names": names})
	}
}
