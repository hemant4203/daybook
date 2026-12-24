CREATE TABLE users (
    id            UUID PRIMARY KEY,
    email         VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    threshold     SMALLINT     NOT NULL DEFAULT 75 CHECK (threshold BETWEEN 70 AND 80),
    time_zone     VARCHAR(64)  NOT NULL DEFAULT 'Asia/Kolkata',
    created_at    TIMESTAMPTZ  NOT NULL DEFAULT now()
);

CREATE TABLE tasks (
    id           UUID PRIMARY KEY,
    user_id      UUID         NOT NULL REFERENCES users (id) ON DELETE CASCADE,
    task_date    DATE         NOT NULL,
    title        VARCHAR(200) NOT NULL,
    done         BOOLEAN      NOT NULL DEFAULT FALSE,
    carried_from UUID         REFERENCES tasks (id),
    moved        VARCHAR(10)  CHECK (moved IN ('CARRIED', 'DROPPED')),
    deleted      BOOLEAN      NOT NULL DEFAULT FALSE,
    updated_at   TIMESTAMPTZ  NOT NULL DEFAULT now()
);

CREATE INDEX idx_tasks_user_date    ON tasks (user_id, task_date);
CREATE INDEX idx_tasks_user_updated ON tasks (user_id, updated_at);

CREATE TABLE daily_logs (
    id         UUID PRIMARY KEY,
    user_id    UUID          NOT NULL REFERENCES users (id) ON DELETE CASCADE,
    log_date   DATE          NOT NULL,
    hours      NUMERIC(4, 2) NOT NULL CHECK (hours BETWEEN 0 AND 24),
    updated_at TIMESTAMPTZ   NOT NULL DEFAULT now(),
    UNIQUE (user_id, log_date)
);

CREATE TABLE refresh_tokens (
    id         UUID PRIMARY KEY,
    user_id    UUID         NOT NULL REFERENCES users (id) ON DELETE CASCADE,
    token_hash VARCHAR(255) NOT NULL,
    expires_at TIMESTAMPTZ  NOT NULL,
    revoked    BOOLEAN      NOT NULL DEFAULT FALSE
);
