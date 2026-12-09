-- name: GetMessagesForSession :many
SELECT m.message_content AS Message, m.message_role AS Role, q.message_content AS Question 
FROM chat_messages m 
INNER JOIN chat_messages q ON m.question_id = q.id
WHERE m.session_id = $1;

-- name: CreateSession :one
INSERT INTO chat_sessions
(username) 
VALUES 
($1)
RETURNING *;

-- name: CreateQuestionMessage :one
INSERT INTO chat_messages
(session_id, message_content, message_role)
VALUES
($1, $2, 'user')
RETURNING *;

-- name: CreateAnswerMessage :one
INSERT INTO chat_messages 
(session_id, message_content, message_role, question_id)
VALUES
($1, $2, 'assistant', $3)
RETURNING *;


-- name: GetSessionById :one
SELECT id, username, created_at FROM chat_sessions WHERE id = $1;