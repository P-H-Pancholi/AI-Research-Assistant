package utils

import (
	"context"

	"github.com/P-H-Pancholi/ai-research-assistant/internal/database"
	"github.com/jackc/pgx/v5/pgxpool"
)

var sessionFactory = make(map[int32]*database.ChatSession)

func GetSession(id int32, db *pgxpool.Pool) (*database.ChatSession, error) {
	if sessionFactory[id] == nil {
		queries := database.New(db)
		session, err := queries.GetSessionById(context.Background(), id)
		if err != nil {
			return nil, err
		}
		sessionFactory[id] = &session
	}
	return sessionFactory[id], nil
}

func CreateSession(db *pgxpool.Pool, username string) (*database.ChatSession, error) {
	queries := database.New(db)
	session, err := queries.CreateSession(context.Background(), username)
	if err != nil {
		return nil, err
	}
	sessionFactory[session.ID] = &session
	return &session, nil
}

func AddMessageToSession(db *pgxpool.Pool, message string, response string, sessionId int32) error {
	queries := database.New(db)
	m, err := queries.CreateQuestionMessage(context.Background(), database.CreateQuestionMessageParams{
		SessionID:      sessionId,
		MessageContent: message,
	})
	if err != nil {
		return err
	}

	_, err = queries.CreateAnswerMessage(context.Background(), database.CreateAnswerMessageParams{
		SessionID:      sessionId,
		MessageContent: response,
		QuestionID:     m.QuestionID,
	})
	if err != nil {
		return err
	}

	return nil
}

// func GetChatHistory(db *pgxpool.Pool, sessionId int32)([]ChatHistoryItem, error){
// 	queries := database.New(db)
// 	messages, err := queries.GetMessagesForSession(context.Background(), sessionId)
// }
