package server

import (
	"encoding/json"
	"errors"
	"io"
	"net/http"
	"slices"
	"strings"
	"time"

	"divebubble_be/internal/auth"
	"divebubble_be/internal/profile"

	"github.com/google/uuid"
)

func registerProfileRoutes(mux *http.ServeMux, svc *profile.Service, authIssuer *auth.TokenIssuer) {
	mux.HandleFunc("GET /me", withAuth(authIssuer, handleGetProfile(svc)))
	mux.HandleFunc("PATCH /me", withAuth(authIssuer, handleUpdateProfile(svc)))
	mux.HandleFunc("GET /users/{id}", withAuth(authIssuer, handleGetPublicProfile(svc)))
	mux.HandleFunc("GET /public-profiles/{id}", handleGetWebProfile(svc))
}

type profileResponse struct {
	ID                    uuid.UUID `json:"id"`
	DisplayName           *string   `json:"displayName,omitempty"`
	AvatarURL             *string   `json:"avatarUrl,omitempty"`
	Location              *string   `json:"location,omitempty"`
	Bio                   *string   `json:"bio,omitempty"`
	DiveCount             int       `json:"diveCount"`
	CertificationLevel    *string   `json:"certificationLevel,omitempty"`
	CertificationAgency   *string   `json:"certificationAgency,omitempty"`
	CertificationNumber   *string   `json:"certificationNumber,omitempty"`
	CertificationPhotoURL *string   `json:"certificationPhotoUrl,omitempty"`
	CertificationVerified bool      `json:"certificationVerified"`
	Languages             string    `json:"languages"`
	MemberSince           time.Time `json:"memberSince"`
	ProfileVisibility     string    `json:"profileVisibility"`
	LogVisibility         string    `json:"logVisibility"`
	LinkName              *string   `json:"linkName,omitempty"`
	NameInLinks           string    `json:"nameInLinks"`
}

func toProfileResponse(p profile.Profile) profileResponse {
	return profileResponse{
		ID:                    p.UserID,
		DisplayName:           nullStringPtr(p.DisplayName),
		AvatarURL:             nullStringPtr(p.AvatarURL),
		Location:              nullStringPtr(p.Location),
		Bio:                   nullStringPtr(p.Bio),
		DiveCount:             p.DiveCount,
		CertificationLevel:    nullStringPtr(p.CertificationLevel),
		CertificationAgency:   nullStringPtr(p.CertificationAgency),
		CertificationNumber:   nullStringPtr(p.CertificationNumber),
		CertificationPhotoURL: nullStringPtr(p.CertificationPhotoURL),
		CertificationVerified: p.CertificationVerified,
		Languages:             p.Languages,
		MemberSince:           p.MemberSince,
		ProfileVisibility:     p.ProfileVisibility,
		LogVisibility:         p.LogVisibility,
		LinkName:              nullStringPtr(p.LinkName),
		NameInLinks:           p.NameInLinks(),
	}
}

func handleGetProfile(svc *profile.Service) func(http.ResponseWriter, *http.Request, uuid.UUID) {
	return func(w http.ResponseWriter, r *http.Request, userID uuid.UUID) {
		p, err := svc.Get(r.Context(), userID)
		if err != nil {
			writeError(w, http.StatusInternalServerError, ErrCodeGeneric)
			return
		}
		writeJSON(w, http.StatusOK, toProfileResponse(p))
	}
}

// publicProfileResponse omits certification agency/number/photo/verified, which stay private to the diver themselves.
type publicProfileResponse struct {
	ID                 uuid.UUID `json:"id"`
	DisplayName        *string   `json:"displayName,omitempty"`
	AvatarURL          *string   `json:"avatarUrl,omitempty"`
	Location           *string   `json:"location,omitempty"`
	Bio                *string   `json:"bio,omitempty"`
	DiveCount          int       `json:"diveCount"`
	CertificationLevel *string   `json:"certificationLevel,omitempty"`
	Languages          string    `json:"languages"`
	MemberSince        time.Time `json:"memberSince"`
	IsProductObserver  bool      `json:"isProductObserver"`
}

func toPublicProfileResponse(p profile.Profile) publicProfileResponse {
	return publicProfileResponse{
		ID:                 p.UserID,
		DisplayName:        nullStringPtr(p.DisplayName),
		AvatarURL:          nullStringPtr(p.AvatarURL),
		Location:           nullStringPtr(p.Location),
		Bio:                nullStringPtr(p.Bio),
		DiveCount:          p.DiveCount,
		CertificationLevel: nullStringPtr(p.CertificationLevel),
		Languages:          p.Languages,
		MemberSince:        p.MemberSince,
		IsProductObserver:  p.IsProductObserver,
	}
}

func handleGetPublicProfile(svc *profile.Service) func(http.ResponseWriter, *http.Request, uuid.UUID) {
	return func(w http.ResponseWriter, r *http.Request, _ uuid.UUID) {
		targetID, err := uuid.Parse(r.PathValue("id"))
		if err != nil {
			writeError(w, http.StatusBadRequest, ErrCodeGeneric)
			return
		}
		p, err := svc.Get(r.Context(), targetID)
		if err != nil {
			writeError(w, http.StatusNotFound, ErrCodeUserNotFound)
			return
		}
		// Others see the same total as the diver: typed-in count plus the log.
		if logged, err := svc.Repo.LoggedDiveCount(r.Context(), targetID); err == nil {
			p.DiveCount += logged
		}
		writeJSON(w, http.StatusOK, toPublicProfileResponse(p))
	}
}

type updateProfileRequest struct {
	DisplayName           *string `json:"displayName"`
	AvatarURL             *string `json:"avatarUrl"`
	Location              *string `json:"location"`
	Bio                   *string `json:"bio"`
	DiveCount             *int    `json:"diveCount"`
	CertificationLevel    *string `json:"certificationLevel"`
	CertificationAgency   *string `json:"certificationAgency"`
	CertificationNumber   *string `json:"certificationNumber"`
	CertificationPhotoURL *string `json:"certificationPhotoUrl"`
	CertificationVerified *bool   `json:"certificationVerified"`
	Languages             *string `json:"languages"`
	ProfileVisibility     *string `json:"profileVisibility"`
	LogVisibility         *string `json:"logVisibility"`
	LinkName              *string `json:"linkName"`
}

func handleUpdateProfile(svc *profile.Service) func(http.ResponseWriter, *http.Request, uuid.UUID) {
	return func(w http.ResponseWriter, r *http.Request, userID uuid.UUID) {
		body, err := io.ReadAll(io.LimitReader(r.Body, 1<<20))
		if err != nil {
			writeError(w, http.StatusBadRequest, ErrCodeGeneric)
			return
		}
		var req updateProfileRequest
		if err := json.Unmarshal(body, &req); err != nil {
			writeError(w, http.StatusBadRequest, ErrCodeGeneric)
			return
		}

		if req.DisplayName != nil {
			trimmed := strings.TrimSpace(*req.DisplayName)
			req.DisplayName = &trimmed
		}
		if req.Location != nil {
			trimmed := strings.TrimSpace(*req.Location)
			req.Location = &trimmed
		}
		if req.Bio != nil {
			trimmed := strings.TrimSpace(*req.Bio)
			req.Bio = &trimmed
		}
		badChoice := func(v *string, allowed ...string) bool { return v != nil && !slices.Contains(allowed, *v) }
		if badChoice(req.ProfileVisibility, profile.ProfileForBuddies, profile.ProfileForLink) ||
			badChoice(req.LogVisibility, profile.LogPrivate, profile.LogForBuddies) ||
			(req.LinkName != nil && len([]rune(strings.TrimSpace(*req.LinkName))) > 40) {
			writeError(w, http.StatusBadRequest, ErrCodeGeneric)
			return
		}

		p, err := svc.Update(r.Context(), userID, profile.UpdateParams{
			DisplayName:           req.DisplayName,
			AvatarURL:             req.AvatarURL,
			Location:              req.Location,
			Bio:                   req.Bio,
			DiveCount:             req.DiveCount,
			CertificationLevel:    req.CertificationLevel,
			CertificationAgency:   req.CertificationAgency,
			CertificationNumber:   req.CertificationNumber,
			CertificationPhotoURL: req.CertificationPhotoURL,
			CertificationVerified: req.CertificationVerified,
			Languages:             req.Languages,
			ProfileVisibility:     req.ProfileVisibility,
			LogVisibility:         req.LogVisibility,
			LinkName:              req.LinkName,
		})
		if err != nil {
			writeError(w, http.StatusInternalServerError, ErrCodeGeneric)
			return
		}
		writeJSON(w, http.StatusOK, toProfileResponse(p))
	}
}

type webCertificationResponse struct {
	Name   string  `json:"name"`
	Agency *string `json:"agency,omitempty"`
}

// webProfileResponse is what a browser may show; with Visible false only the name is filled in.
type webProfileResponse struct {
	Name                string                     `json:"name"`
	Visible             bool                       `json:"visible"`
	AvatarURL           *string                    `json:"avatarUrl,omitempty"`
	Location            *string                    `json:"location,omitempty"`
	Languages           string                     `json:"languages,omitempty"`
	CertificationLevel  *string                    `json:"certificationLevel,omitempty"`
	CertificationAgency *string                    `json:"certificationAgency,omitempty"`
	Certifications      []webCertificationResponse `json:"certifications,omitempty"`
	DiveCount           int                        `json:"diveCount,omitempty"`
	MaxDepthM           *float64                   `json:"maxDepthM,omitempty"`
	LastDiveAt          *time.Time                 `json:"lastDiveAt,omitempty"`
}

// handleGetWebProfile serves a profile link opened in a browser; nothing beyond the link name unless the diver opened it.
func handleGetWebProfile(svc *profile.Service) http.HandlerFunc {
	return func(w http.ResponseWriter, r *http.Request) {
		id, err := uuid.Parse(r.PathValue("id"))
		if err != nil {
			writeError(w, http.StatusNotFound, ErrCodeUserNotFound)
			return
		}
		p, err := svc.Get(r.Context(), id)
		if active, activeErr := svc.Repo.IsActive(r.Context(), id); err != nil || activeErr != nil || !active {
			writeError(w, http.StatusNotFound, ErrCodeUserNotFound)
			return
		}
		out := webProfileResponse{Name: p.NameInLinks()}
		if p.ProfileVisibility != profile.ProfileForLink {
			writeJSON(w, http.StatusOK, out)
			return
		}
		ctx := r.Context()
		logged, err1 := svc.Repo.LoggedDiveCount(ctx, id)
		stats, err2 := svc.Repo.LogStats(ctx, id)
		certs, err3 := svc.Repo.PublicCertifications(ctx, id)
		if err := errors.Join(err1, err2, err3); err != nil {
			writeError(w, http.StatusInternalServerError, ErrCodeGeneric)
			return
		}
		out.Visible = true
		out.AvatarURL, out.Location, out.Languages = nullStringPtr(p.AvatarURL), nullStringPtr(p.Location), p.Languages
		out.CertificationLevel, out.CertificationAgency = nullStringPtr(p.CertificationLevel), nullStringPtr(p.CertificationAgency)
		out.DiveCount, out.MaxDepthM, out.LastDiveAt = p.DiveCount+logged, stats.MaxDepthM, stats.LastDiveAt
		for _, c := range certs {
			out.Certifications = append(out.Certifications, webCertificationResponse{Name: c.Name, Agency: c.Agency})
		}
		writeJSON(w, http.StatusOK, out)
	}
}
