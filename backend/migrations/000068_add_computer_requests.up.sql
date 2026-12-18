-- Which dive computers divers ask for, to choose what to support over Bluetooth next.
CREATE TABLE computer_requests (
    id         UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    model      TEXT NOT NULL,
    user_id    UUID REFERENCES users(id) ON DELETE SET NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
