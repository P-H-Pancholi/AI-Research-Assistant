CREATE TYPE ROLES AS ENUM ('developer', 'user', 'assitant');

CREATE TABLE chat_sessions(
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    username TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE chat_messages (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    session_id INT NOT NULL,
    message_content TEXT NOT NULL,
    message_role ROLES NOT NULL,
    question_id BIGSERIAL DEFAULT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT message_session FOREIGN KEY (session_id)
    REFERENCES chat_sessions(id)
    ON DELETE CASCADE,
    CONSTRAINT question_message FOREIGN KEY (question_id)
    REFERENCES chat_messages(id)
);