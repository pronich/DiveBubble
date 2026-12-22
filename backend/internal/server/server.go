package server

import (
	"context"
	"database/sql"
	"log"
	"net/http"
	"path/filepath"

	"divebubble_be/internal/account"
	"divebubble_be/internal/auth"
	"divebubble_be/internal/buddy"
	"divebubble_be/internal/certification"
	"divebubble_be/internal/config"
	"divebubble_be/internal/divecenter"
	"divebubble_be/internal/divelog"
	"divebubble_be/internal/email"
	"divebubble_be/internal/expense"
	"divebubble_be/internal/gear"
	"divebubble_be/internal/message"
	"divebubble_be/internal/moderation"
	"divebubble_be/internal/profile"
	"divebubble_be/internal/push"
	"divebubble_be/internal/realtime"
	"divebubble_be/internal/transport"
	"divebubble_be/internal/trip"
	"divebubble_be/internal/upload"
	"divebubble_be/internal/waitlist"
)

func New(cfg config.Config, db *sql.DB) http.Handler {
	diveCenterSvc := divecenter.NewService(divecenter.NewRepository(db))
	tripRepo := trip.NewRepository(db)
	tripSvc := trip.NewService(tripRepo, diveCenterSvc)
	messageSvc := message.NewService(message.NewRepository(db))
	moderationSvc := moderation.NewService(moderation.NewRepository(db))
	transportSvc := transport.NewService(transport.NewRepository(db))
	expenseSvc := expense.NewService(expense.NewRepository(db))
	diveLogSvc := divelog.NewService(divelog.NewRepository(db))
	buddySvc := buddy.NewService(buddy.NewRepository(db))
	profileSvc := profile.NewService(profile.NewRepository(db))
	certificationSvc := certification.NewService(certification.NewRepository(db))
	gearSvc := gear.NewService(gear.NewRepository(db))
	var uploadBackend upload.Backend
	var vault upload.Vault
	if cfg.SpacesBucket != "" {
		spaces := upload.NewSpacesBackend(cfg.SpacesEndpoint, cfg.SpacesRegion, cfg.SpacesBucket, cfg.SpacesAccessKey, cfg.SpacesSecretKey, cfg.SpacesPublicURL)
		uploadBackend, vault = spaces, spaces
	} else {
		uploadBackend = upload.NewLocalBackend(cfg.UploadDir, cfg.PublicBaseURL)
		// Next to the uploads folder, never inside it: that one is served publicly.
		vault = upload.LocalVault{Dir: filepath.Join(filepath.Dir(cfg.UploadDir), "originals")}
	}
	diveLogSvc.Originals = vault
	uploadSvc := upload.NewService(uploadBackend)
	waitlistSvc := waitlist.NewService(waitlist.NewRepository(db))
	pushSvc, err := push.New(context.Background(), push.NewRepository(db), cfg.FirebaseCredentialsJSON)
	if err != nil {
		log.Fatalf("server: push: %v", err)
	}
	publisher := realtime.NewPublisher(cfg.CentrifugoURL, cfg.CentrifugoAPIKey)
	realtimeTokenIssuer := realtime.NewTokenIssuer(cfg.CentrifugoTokenSecret)

	identityRepo := auth.NewIdentityRepository(db)
	sessionRepo := auth.NewSessionRepository(db)
	authIssuer, err := auth.NewTokenIssuer(cfg.JWTSecret, cfg.AccessTokenTTL)
	if err != nil {
		log.Fatalf("server: %v", err)
	}
	appleKeys := auth.NewAppleKeySet()
	appleTokens, err := auth.NewAppleTokenClient(cfg.AppleTeamID, cfg.AppleKeyID, cfg.ApplePrivateKey, cfg.AppleAudience)
	if err != nil {
		log.Fatalf("server: %v", err)
	}
	accountSvc := account.NewService(account.NewRepository(db), identityRepo, appleTokens)
	accountSvc.Originals = vault
	emailCodeRepo := auth.NewEmailCodeRepository(db)
	emailSvc := email.New(cfg.ResendAPIKey, cfg.EmailFromAddress)

	mux := http.NewServeMux()
	mux.HandleFunc("GET /health", handleHealth)
	registerTripRoutes(mux, tripSvc, transportSvc, buddySvc, diveCenterSvc, profileSvc, authIssuer, pushSvc, accountSvc, messageSvc, publisher)
	registerMessageRoutes(mux, messageSvc, tripSvc, diveCenterSvc, profileSvc, authIssuer, publisher, pushSvc, moderationSvc)
	registerModerationRoutes(mux, moderationSvc, messageSvc, tripSvc, authIssuer)
	registerTransportRoutes(mux, transportSvc, tripSvc, diveCenterSvc, profileSvc, authIssuer, pushSvc, messageSvc, moderationSvc, publisher)
	registerExpenseRoutes(mux, expenseSvc, tripSvc, authIssuer)
	registerDiveLogRoutes(mux, diveLogSvc, uploadSvc, authIssuer)
	registerDiveBuddyRoutes(mux, diveLogSvc, authIssuer, pushSvc, publisher)
	registerBuddyRoutes(mux, buddySvc, tripSvc, diveCenterSvc, profileSvc, authIssuer, pushSvc, messageSvc, moderationSvc, publisher)
	registerRealtimeRoutes(mux, realtimeTokenIssuer, authIssuer)
	registerAuthRoutes(mux, cfg, identityRepo, sessionRepo, authIssuer, appleKeys, appleTokens, emailCodeRepo, emailSvc, diveCenterSvc)
	registerProfileRoutes(mux, profileSvc, authIssuer)
	registerCertificationRoutes(mux, certificationSvc, authIssuer)
	registerGearRoutes(mux, gearSvc, authIssuer)
	registerUploadRoutes(mux, uploadSvc, profileSvc, tripSvc, certificationSvc, diveCenterSvc, authIssuer)
	registerDiveCenterRoutes(mux, diveCenterSvc, identityRepo, profileSvc, authIssuer, emailSvc)
	registerWaitlistRoutes(mux, waitlistSvc)
	registerAccountRoutes(mux, accountSvc, authIssuer)
	registerPushRoutes(mux, pushSvc, authIssuer)
	// Dev-only local disk today, swappable for object storage (DigitalOcean Spaces) later without callers noticing.
	mux.Handle("GET /uploads/", http.StripPrefix("/uploads/", http.FileServer(http.Dir(cfg.UploadDir))))
	return withCORS(cfg.CORSAllowedOrigins, mux)
}

func handleHealth(w http.ResponseWriter, r *http.Request) {
	writeJSON(w, http.StatusOK, map[string]string{"status": "ok"})
}
