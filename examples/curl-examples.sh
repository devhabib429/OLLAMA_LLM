#!/bin/bash
# Ollama API curl examples

BASE_URL="http://localhost:11434"

echo "Ollama API Examples"
echo "==================="

# List models
echo "1. Listing available models:"
curl -s "$BASE_URL/api/tags" | jq .

# Chat example
echo -e "\n2. Chat example:"
curl -s "$BASE_URL/api/chat" -d '{
  "model": "llama2",
  "messages": [
    {"role": "user", "content": "Why is the sky blue?"}
  ],
  "stream": false
}' | jq .

# Generate text
echo -e "\n3. Text generation example:"
curl -s "$BASE_URL/api/generate" -d '{
  "model": "llama2",
  "prompt": "Explain quantum computing in simple terms",
  "stream": false
}' | jq .

echo -e "\nFor streaming responses, set \"stream\": true"
