-- +goose Up
-- +goose StatementBegin
DO $$
BEGIN
    CREATE TYPE roles AS ENUM ('developer', 'user', 'assistant');
EXCEPTION
    WHEN duplicate_object THEN NULL;
END
$$;
CREATE TABLE IF NOT EXISTS chat_sessions(
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    username TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
-- +goose StatementEnd

CREATE TABLE IF NOT EXISTS chat_messages (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    session_id INT NOT NULL,
    message_content TEXT NOT NULL,
    message_role ROLES NOT NULL,
    question_id INT DEFAULT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT message_session FOREIGN KEY (session_id)
    REFERENCES chat_sessions(id)
    ON DELETE CASCADE,
    CONSTRAINT question_message FOREIGN KEY (question_id)
    REFERENCES chat_messages(id)
);

-- +goose Down
DROP TABLE IF EXISTS chat_messages;
DROP TABLE IF EXISTS chat_sessions;
DROP TYPE IF EXISTS ROLES;