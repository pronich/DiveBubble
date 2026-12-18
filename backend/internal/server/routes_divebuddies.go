package server

import (
	"context"
	"errors"
	"log"
	"net/http"
	"time"

	"divebubble_be/internal/auth"
	"divebubble_be/internal/divelog"
	"divebubble_be/internal/push"
	"divebubble_be/internal/realtime"

	"github.com/google/uuid"
)

// maxSharedPoints keeps the public chart light; it only draws the shape of the dive.
const maxSharedPoints = 240

func registerDiveBuddyRoutes(mux *http.ServeMux, svc *divelog.Service, authIssuer *auth.TokenIssuer, pushSvc *push.Service, publisher *realtime.Publisher) {
	svc.OnChanged = func(ctx context.Context, userIDs ...uuid.UUID) {
		ctx = context.WithoutCancel(ctx)
		go func() {
			for _, id := range userIDs {
				// Only that diver may subscribe to their own "#id" channel.
				if err := publisher.Publish(ctx, "diver:#"+id.String(), map[string]string{"event": "dive_log_changed"}); err != nil {
					log.Printf("realtime: dive log change for %s: %v", id, err)
				}
			}
		}()
	}
	svc.OnProposed = func(ctx context.Context, from uuid.UUID, e divelog.Entry, to []uuid.UUID) {
		name := senderName(ctx, svc, from)
		body := name + " tagged you on a dive. Add it to your log?"
		if e.SiteName != nil {
			body = name + " tagged you on a dive at " + *e.SiteName + ". Add it to your log?"
		}
		pushSvc.SendToUsers(context.WithoutCancel(ctx), to, push.Notification{
			Title: "Dive from a buddy", Body: body,
			Data: map[string]string{"type": "dive_proposal", "entryId": e.ID.String()},
		})
	}
	svc.OnBuddyRequested = func(ctx context.Context, from, to uuid.UUID) {
		pushSvc.SendToUsers(context.WithoutCancel(ctx), []uuid.UUID{to}, push.Notification{
			Title: "Buddy request", Body: senderName(ctx, svc, from) + " wants to add you as a buddy.",
			Data: map[string]string{"type": "dive_buddy_request", "userId": from.String()},
		})
	}

	mux.HandleFunc("GET /shared-dives/{id}", handleGetSharedDive(svc))
	mux.HandleFunc("GET /dive-proposals", withAuth(authIssuer, handleListDiveProposals(svc)))
	mux.HandleFunc("DELETE /dive-proposals/{id}", withAuth(authIssuer, handleDeclineDiveProposal(svc)))
	mux.HandleFunc("GET /dive-buddies", withAuth(authIssuer, handleListDiveBuddies(svc)))
	mux.HandleFunc("POST /dive-buddies/{userId}", withAuth(authIssuer, handleRequestDiveBuddy(svc)))
	mux.HandleFunc("POST /dive-buddies/{userId}/accept", withAuth(authIssuer, handleAcceptDiveBuddy(svc)))
	mux.HandleFunc("DELETE /dive-buddies/{userId}", withAuth(authIssuer, handleRemoveDiveBuddy(svc)))
	mux.HandleFunc("GET /dive-buddies/{userId}/dives", withAuth(authIssuer, handleListSharedDives(svc)))
}

func senderName(ctx context.Context, svc *divelog.Service, id uuid.UUID) string {
	if name, err := svc.Repo.UserName(ctx, id); err == nil && name != "" {
		return name
	}
	return "A buddy"
}

type sharedDiveResponse struct {
	ID               uuid.UUID    `json:"id"`
	GroupID          uuid.UUID    `json:"groupId"`
	UserID           uuid.UUID    `json:"userId"`
	Name             string       `json:"name"`
	DivedAt          time.Time    `json:"divedAt"`
	UTCOffsetMinutes *int         `json:"utcOffsetMinutes,omitempty"`
	Country          *string      `json:"country,omitempty"`
	SiteName         *string      `json:"siteName,omitempty"`
	MaxDepthM        *float64     `json:"maxDepthM,omitempty"`
	DurationMinutes  *int         `json:"durationMinutes,omitempty"`
	PhotoURL         *string      `json:"photoUrl,omitempty"`
	Depths           [][2]float64 `json:"depths,omitempty"`
}

// toSharedDive is what buddies and link holders may see: no notes, no buddy names, a light chart.
func toSharedDive(e divelog.Entry, name string) sharedDiveResponse {
	out := sharedDiveResponse{
		ID: e.ID, GroupID: e.GroupID.UUID, UserID: e.UserID, Name: name, DivedAt: e.DivedAt,
		UTCOffsetMinutes: e.UTCOffsetMinutes, Country: e.Country, SiteName: e.SiteName,
		MaxDepthM: e.MaxDepthM, DurationMinutes: e.DurationMinutes, PhotoURL: e.PhotoURL,
	}
	step := (len(e.ProfileSamples) + maxSharedPoints - 1) / maxSharedPoints
	for i := 0; i < len(e.ProfileSamples); i += max(step, 1) {
		s := e.ProfileSamples[i]
		out.Depths = append(out.Depths, [2]float64{float64(s.OffsetSeconds), s.DepthM})
	}
	return out
}

func handleGetSharedDive(svc *divelog.Service) http.HandlerFunc {
	return func(w http.ResponseWriter, r *http.Request) {
		id, err := uuid.Parse(r.PathValue("id"))
		if err != nil {
			writeError(w, http.StatusNotFound, ErrCodeDiveLogEntryNotFound)
			return
		}
		e, name, err := svc.Shared(r.Context(), id)
		if err != nil {
			writeDiveLogError(w, err)
			return
		}
		writeJSON(w, http.StatusOK, toSharedDive(e, name))
	}
}

type diveProposalResponse struct {
	ID        uuid.UUID          `json:"id"`
	CreatedAt time.Time          `json:"createdAt"`
	Dive      sharedDiveResponse `json:"dive"`
}

func handleListDiveProposals(svc *divelog.Service) func(http.ResponseWriter, *http.Request, uuid.UUID) {
	return func(w http.ResponseWriter, r *http.Request, userID uuid.UUID) {
		proposals, err := svc.ListProposals(r.Context(), userID)
		if err != nil {
			writeError(w, http.StatusInternalServerError, ErrCodeGeneric)
			return
		}
		out := make([]diveProposalResponse, len(proposals))
		for i, p := range proposals {
			out[i] = diveProposalResponse{ID: p.ID, CreatedAt: p.CreatedAt, Dive: toSharedDive(p.Entry, senderName(r.Context(), svc, p.Entry.UserID))}
		}
		writeJSON(w, http.StatusOK, out)
	}
}

func handleDeclineDiveProposal(svc *divelog.Service) func(http.ResponseWriter, *http.Request, uuid.UUID) {
	return func(w http.ResponseWriter, r *http.Request, userID uuid.UUID) {
		id, err := uuid.Parse(r.PathValue("id"))
		if err != nil {
			writeError(w, http.StatusBadRequest, ErrCodeGeneric)
			return
		}
		if err := svc.DeclineProposal(r.Context(), id, userID); err != nil && !errors.Is(err, divelog.ErrNotFound) {
			writeError(w, http.StatusInternalServerError, ErrCodeGeneric)
			return
		}
		w.WriteHeader(http.StatusNoContent)
	}
}

type diveBuddyResponse struct {
	UserID             uuid.UUID  `json:"userId"`
	Name               string     `json:"name"`
	AvatarURL          *string    `json:"avatarUrl,omitempty"`
	CertificationLevel *string    `json:"certificationLevel,omitempty"`
	DiveCount          int        `json:"diveCount"`
	SharedDives        int        `json:"sharedDives"`
	LastSharedAt       *time.Time `json:"lastSharedAt,omitempty"`
}

type diveBuddyRequestResponse struct {
	UserID    uuid.UUID `json:"userId"`
	Name      string    `json:"name"`
	AvatarURL *string   `json:"avatarUrl,omitempty"`
	CreatedAt time.Time `json:"createdAt"`
}

type diveBuddiesResponse struct {
	Buddies  []diveBuddyResponse        `json:"buddies"`
	Requests []diveBuddyRequestResponse `json:"requests"`
}

func handleListDiveBuddies(svc *divelog.Service) func(http.ResponseWriter, *http.Request, uuid.UUID) {
	return func(w http.ResponseWriter, r *http.Request, userID uuid.UUID) {
		buddies, requests, err := svc.ListBuddies(r.Context(), userID)
		if err != nil {
			writeError(w, http.StatusInternalServerError, ErrCodeGeneric)
			return
		}
		out := diveBuddiesResponse{Buddies: []diveBuddyResponse{}, Requests: []diveBuddyRequestResponse{}}
		for _, b := range buddies {
			out.Buddies = append(out.Buddies, diveBuddyResponse{
				UserID: b.UserID, Name: b.Name, AvatarURL: b.AvatarURL, CertificationLevel: b.CertificationLevel,
				DiveCount: b.DiveCount, SharedDives: b.SharedDives, LastSharedAt: b.LastSharedAt,
			})
		}
		for _, q := range requests {
			out.Requests = append(out.Requests, diveBuddyRequestResponse{UserID: q.UserID, Name: q.Name, AvatarURL: q.AvatarURL, CreatedAt: q.CreatedAt})
		}
		writeJSON(w, http.StatusOK, out)
	}
}

func buddyIDFromPath(w http.ResponseWriter, r *http.Request) (uuid.UUID, bool) {
	id, err := uuid.Parse(r.PathValue("userId"))
	if err != nil {
		writeError(w, http.StatusBadRequest, ErrCodeGeneric)
		return uuid.Nil, false
	}
	return id, true
}

func handleRequestDiveBuddy(svc *divelog.Service) func(http.ResponseWriter, *http.Request, uuid.UUID) {
	return func(w http.ResponseWriter, r *http.Request, userID uuid.UUID) {
		buddyID, ok := buddyIDFromPath(w, r)
		if !ok {
			return
		}
		accepted, err := svc.RequestBuddy(r.Context(), userID, buddyID)
		switch {
		case errors.Is(err, divelog.ErrNotFound):
			writeError(w, http.StatusNotFound, ErrCodeGeneric)
		case errors.Is(err, divelog.ErrInvalidArgument):
			writeError(w, http.StatusBadRequest, ErrCodeGeneric)
		case err != nil:
			writeError(w, http.StatusInternalServerError, ErrCodeGeneric)
		default:
			writeJSON(w, http.StatusOK, map[string]bool{"accepted": accepted})
		}
	}
}

func handleAcceptDiveBuddy(svc *divelog.Service) func(http.ResponseWriter, *http.Request, uuid.UUID) {
	return func(w http.ResponseWriter, r *http.Request, userID uuid.UUID) {
		buddyID, ok := buddyIDFromPath(w, r)
		if !ok {
			return
		}
		if err := svc.AcceptBuddy(r.Context(), userID, buddyID); err != nil {
			if errors.Is(err, divelog.ErrNotFound) {
				writeError(w, http.StatusNotFound, ErrCodeGeneric)
				return
			}
			writeError(w, http.StatusInternalServerError, ErrCodeGeneric)
			return
		}
		w.WriteHeader(http.StatusNoContent)
	}
}

func handleRemoveDiveBuddy(svc *divelog.Service) func(http.ResponseWriter, *http.Request, uuid.UUID) {
	return func(w http.ResponseWriter, r *http.Request, userID uuid.UUID) {
		buddyID, ok := buddyIDFromPath(w, r)
		if !ok {
			return
		}
		if err := svc.RemoveBuddy(r.Context(), userID, buddyID); err != nil {
			writeError(w, http.StatusInternalServerError, ErrCodeGeneric)
			return
		}
		w.WriteHeader(http.StatusNoContent)
	}
}

type sharedWithBuddyResponse struct {
	MyEntryID *uuid.UUID           `json:"myEntryId,omitempty"`
	Dive      diveLogEntryResponse `json:"dive"`
}

func handleListSharedDives(svc *divelog.Service) func(http.ResponseWriter, *http.Request, uuid.UUID) {
	return func(w http.ResponseWriter, r *http.Request, userID uuid.UUID) {
		buddyID, ok := buddyIDFromPath(w, r)
		if !ok {
			return
		}
		shared, err := svc.SharedEntries(r.Context(), userID, buddyID)
		if err != nil {
			writeError(w, http.StatusInternalServerError, ErrCodeGeneric)
			return
		}
		out := make([]sharedWithBuddyResponse, len(shared))
		for i, s := range shared {
			dive := toDiveLogEntryResponse(s.Entry)
			// Notes and the names they typed stay theirs.
			dive.Notes, dive.Buddies = nil, nil
			out[i] = sharedWithBuddyResponse{Dive: dive}
			if s.MyEntryID.Valid {
				out[i].MyEntryID = &s.MyEntryID.UUID
			}
		}
		writeJSON(w, http.StatusOK, out)
	}
}
