// Ollama API JavaScript Example
const fetch = require('node-fetch');

class OllamaClient {
    constructor(baseUrl = 'http://localhost:11434') {
        this.baseUrl = baseUrl;
    }

    async listModels() {
        const response = await fetch(`${this.baseUrl}/api/tags`);
        return await response.json();
    }

    async chat(model, message) {
        const response = await fetch(`${this.baseUrl}/api/chat`, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({
                model: model,
                messages: [{ role: 'user', content: message }],
                stream: false
            })
        });
        return await response.json();
    }
}

// Usage example
async function main() {
    const client = new OllamaClient();
    
    // List models
    console.log('Available models:');
    const models = await client.listModels();
    models.models.forEach(model => {
        console.log(`  - ${model.name}`);
    });
    
    // Chat example
    console.log('\n🤖 Chat example:');
    const response = await client.chat('llama2', 'Hello! How are you?');
    console.log(`Response: ${response.message.content}`);
}

main().catch(console.error);
