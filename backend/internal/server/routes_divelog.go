package server

import (
	"encoding/json"
	"errors"
	"io"
	"net/http"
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
	mux.HandleFunc("PUT /divelog/{id}", withAuth(authIssuer, handleUpdateDiveLogEntry(svc)))
	mux.HandleFunc("DELETE /divelog/{id}", withAuth(authIssuer, handleDeleteDiveLogEntry(svc)))
	mux.HandleFunc("POST /divelog/{id}/photo", withAuth(authIssuer, handleUploadDiveLogPhoto(svc, uploadSvc)))
	mux.HandleFunc("DELETE /divelog/{id}/photo", withAuth(authIssuer, handleDeleteDiveLogPhoto(svc)))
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

type profileSampleResponse struct {
	OffsetSeconds int      `json:"offsetSeconds"`
	DepthM        float64  `json:"depthM"`
	TemperatureC  *float64 `json:"temperatureC,omitempty"`
	NDLSeconds    *int     `json:"ndlSeconds,omitempty"`
	StopDepthM    *float64 `json:"stopDepthM,omitempty"`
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
	ProfileSamples  []profileSampleResponse `json:"profileSamples,omitempty"`
	CreatedAt       time.Time               `json:"createdAt"`
	Gases           []divelog.Gas           `json:"gases,omitempty"`

	UTCOffsetMinutes *int            `json:"utcOffsetMinutes,omitempty"`
	PhotoURL         *string         `json:"photoUrl,omitempty"`
	Buddies          []divelog.Buddy `json:"buddies,omitempty"`
	ComputerDiveID   *string         `json:"computerDiveId,omitempty"`
}

func toDiveLogEntryResponse(e divelog.Entry) diveLogEntryResponse {
	var tripID *uuid.UUID
	if e.TripID.Valid {
		tripID = &e.TripID.UUID
	}
	samples := make([]profileSampleResponse, len(e.ProfileSamples))
	for i, s := range e.ProfileSamples {
		samples[i] = profileSampleResponse{OffsetSeconds: s.OffsetSeconds, DepthM: s.DepthM, TemperatureC: s.TemperatureC, NDLSeconds: s.NDLSeconds, StopDepthM: s.StopDepthM}
	}
	return diveLogEntryResponse{
		ID: e.ID, TripID: tripID, Source: string(e.Source), DivedAt: e.DivedAt,
		MaxDepthM: e.MaxDepthM, AvgDepthM: e.AvgDepthM, DurationMinutes: e.DurationMinutes, MinTemperatureC: e.MinTemperatureC,
		Country: e.Country, SiteName: e.SiteName, Latitude: e.Latitude, Longitude: e.Longitude, Notes: e.Notes,
		ProfileSamples: samples, CreatedAt: e.CreatedAt, Gases: e.Gases, UTCOffsetMinutes: e.UTCOffsetMinutes,
		PhotoURL: e.PhotoURL, Buddies: e.Buddies, ComputerDiveID: e.ComputerDiveID,
	}
}

func handleListDiveLog(svc *divelog.Service) func(http.ResponseWriter, *http.Request, uuid.UUID) {
	return func(w http.ResponseWriter, r *http.Request, userID uuid.UUID) {
		entries, err := svc.ListByUser(r.Context(), userID)
		if err != nil {
			writeError(w, http.StatusInternalServerError, ErrCodeGeneric)
			return
		}
		out := make([]diveLogEntryResponse, len(entries))
		for i, e := range entries {
			out[i] = toDiveLogEntryResponse(e)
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
}

func (r createDiveLogEntryRequest) computerData() *divelog.ComputerData {
	if r.ComputerDiveID == nil || len(r.ProfileSamples) == 0 {
		return nil
	}
	return &divelog.ComputerData{DiveID: *r.ComputerDiveID, AvgDepthM: r.AvgDepthM, ProfileSamples: r.ProfileSamples}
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

		e, err := svc.CreateManual(r.Context(), userID, divelog.CreateManualInput{
			DivedAt: req.DivedAt, MaxDepthM: req.MaxDepthM, DurationMinutes: req.DurationMinutes,
			MinTemperatureC: req.MinTemperatureC, Country: req.Country, SiteName: req.SiteName, Notes: req.Notes,
			UTCOffsetMinutes: req.UTCOffsetMinutes, ID: req.ID,
			Gases: orEmpty(req.Gases), Buddies: orEmpty(req.Buddies), Computer: req.computerData(),
		})
		if err != nil {
			writeDiveLogError(w, err)
			return
		}
		writeJSON(w, http.StatusCreated, toDiveLogEntryResponse(e))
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

		e, err := svc.Update(r.Context(), id, userID, divelog.UpdateInput{
			DivedAt: req.DivedAt, MaxDepthM: req.MaxDepthM, DurationMinutes: req.DurationMinutes,
			MinTemperatureC: req.MinTemperatureC, Country: req.Country, SiteName: req.SiteName, Notes: req.Notes,
			Gases: req.Gases, Buddies: req.Buddies, Computer: req.computerData(),
		})
		if err != nil {
			writeDiveLogError(w, err)
			return
		}
		writeJSON(w, http.StatusOK, toDiveLogEntryResponse(e))
	}
}

type importDiveLogResponse struct {
	Imported int `json:"imported"`
	Skipped  int `json:"skipped"`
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
			case errors.Is(err, divelog.ErrUnrecognizedFormat):
				writeError(w, http.StatusBadRequest, ErrCodeUnrecognizedDiveLogFormat)
			default:
				writeError(w, http.StatusInternalServerError, ErrCodeGeneric)
			}
			return
		}
		writeJSON(w, http.StatusOK, importDiveLogResponse{Imported: result.Imported, Skipped: result.Skipped})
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
		writeJSON(w, http.StatusOK, toDiveLogEntryResponse(e))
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
		writeJSON(w, http.StatusOK, toDiveLogEntryResponse(e))
	}
}
