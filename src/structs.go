package main

import (
	"github.com/jackc/pgx/v5/pgxpool"
	"github.com/openai/openai-go/v3"
)

type Server struct {
	Client openai.Client
	model  string
	dbConn *pgxpool.Pool
}

type AskRequest struct {
	Id       int    `json:"id"`
	Username string `json:"username"`
	Prompt   string `json:"prompt"`
}

type AskResponse struct {
	Response string `json:"response,omitempty"`
	Error    string `json:"error,omitempty"`
	Tokens   string `json:"tokens"`
}

type ChatMessage struct {
	Role    string `json:"role"`
	Content string `json:"content"`
}

type ChatCompletionRequest struct {
	Model    string        `json:"model"`
	Messages []ChatMessage `json:"messages"`
}

type ChatCompletionResponse struct {
	Choices []struct {
		Message struct {
			Content string `json:"content"`
		} `json:"message"`
	} `json:"choices"`

	Error *struct {
		Message string `json:"message"`
	} `json:"error,omitempty"`
}
