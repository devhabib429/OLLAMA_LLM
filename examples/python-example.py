#!/usr/bin/env python3
"""
Ollama API Python Example
"""

import requests
import json

class OllamaClient:
    def __init__(self, base_url="http://localhost:11434"):
        self.base_url = base_url
    
    def list_models(self):
        """List available models"""
        response = requests.get(f"{self.base_url}/api/tags")
        return response.json()
    
    def chat(self, model, message, stream=False):
        """Send chat message"""
        payload = {
            "model": model,
            "messages": [{"role": "user", "content": message}],
            "stream": stream
        }
        response = requests.post(f"{self.base_url}/api/chat", json=payload)
        return response.json()
    
    def generate(self, model, prompt, stream=False):
        """Generate text"""
        payload = {
            "model": model,
            "prompt": prompt,
            "stream": stream
        }
        response = requests.post(f"{self.base_url}/api/generate", json=payload)
        return response.json()

# Usage example
if __name__ == "__main__":
    client = OllamaClient()
    
    # List models
    print("Available models:")
    models = client.list_models()
    for model in models.get('models', []):
        print(f"  - {model['name']}")
    
    # Chat example
    print("\n🤖 Chat example:")
    response = client.chat("llama2", "Hello! How are you?")
    print(f"Response: {response['message']['content']}")
