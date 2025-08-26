# Ollama Docker Deployment

A complete Docker-based deployment for Ollama with Open Web UI. Run local LLMs with a beautiful web interface in minutes!

---

## 🚀 Quick Start

### Prerequisites
- Docker installed
- Docker Compose installed
- At least 8GB RAM (16GB recommended)
- 20GB+ free disk space for models

### Installation
```bash
# Clone the repository
git clone <your-repo-url>
cd ollama-docker-deployment

# Run automated setup (recommended)
./setup.sh

# Or manual setup
cp .env.example .env  # Edit if needed
docker-compose up -d
```

---

## 📊 Access Points
- **Web UI:** [http://localhost:3001](http://localhost:3001)  
- **Ollama API:** [http://localhost:11434](http://localhost:11434)  
- **API Documentation:** [http://localhost:11434/api](http://localhost:11434/api)  

---

## 🔧 Management Commands
Use the `run.sh` script for easy management:

```bash
# Start all services
./run.sh start

# Stop all services
./run.sh stop

# Restart services
./run.sh restart

# View real-time logs
./run.sh logs

# Check container status
./run.sh status

# Update to latest versions
./run.sh update

# Download a model (e.g., llama2)
./run.sh pull-model llama2

# List downloaded models
./run.sh list-models

# Create backup of all data
./run.sh backup
```

---

## 🤖 API Usage Examples

### Python
```python
import requests

def chat_with_ollama(message, model="llama2"):
    response = requests.post(
        "http://localhost:11434/api/chat",
        json={
            "model": model,
            "messages": [{"role": "user", "content": message}],
            "stream": False
        }
    )
    return response.json()

# Usage
response = chat_with_ollama("Why is the sky blue?")
print(response['message']['content'])
```

### JavaScript / Node.js
```javascript
async function ollamaChat(message, model = "llama2") {
    const response = await fetch('http://localhost:11434/api/chat', {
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

// Usage
ollamaChat("Hello!").then(console.log);
```

### curl Commands
```bash
# List available models
curl http://localhost:11434/api/tags

# Chat completion
curl http://localhost:11434/api/chat -d '{
  "model": "llama2",
  "messages": [
    {"role": "user", "content": "Explain quantum computing"}
  ]
}'

# Generate text
curl http://localhost:11434/api/generate -d '{
  "model": "llama2",
  "prompt": "Once upon a time",
  "stream": false
}'
```

---

## 📦 Popular Models to Download
```bash
# Download models via CLI
./run.sh pull-model llama2       # Meta's Llama 2
./run.sh pull-model mistral      # Mistral 7B
./run.sh pull-model codellama    # Code-specific model
./run.sh pull-model phi          # Microsoft Phi-2
./run.sh pull-model gemma        # Google's Gemma
./run.sh pull-model mixtral      # Mixtral 8x7B
```

Or download through Web UI:
1. Open [http://localhost:3001](http://localhost:3001)
2. Click **Models** in sidebar
3. Search and download models

---

## ⚙️ Configuration
Edit the `.env` file for custom settings:

```env
# Web UI Port (change if 3001 is occupied)
WEBUI_PORT=3001

# Ollama API Port (change if 11434 is occupied)
OLLAMA_PORT=11434

# GPU Support (uncomment if you have NVIDIA GPU)
# NVIDIA_VISIBLE_DEVICES=all
# NVIDIA_DRIVER_CAPABILITIES=compute,utility
```

---

## 🎯 First Time Setup
1. Open [http://localhost:3001](http://localhost:3001)  
2. Create an admin account (first user becomes admin)  
3. Download models through UI or CLI  
4. Start chatting with your models!  

---

## 🔧 Advanced Configuration

### GPU Support (NVIDIA)
1. Ensure NVIDIA drivers are installed
2. Install NVIDIA Container Toolkit:
```bash
distribution=$(. /etc/os-release;echo $ID$VERSION_ID)
curl -s -L https://nvidia.github.io/nvidia-docker/gpgkey | sudo apt-key add -
curl -s -L https://nvidia.github.io/nvidia-docker/$distribution/nvidia-docker.list | sudo tee /etc/apt/sources.list.d/nvidia-docker.list
sudo apt-get update && sudo apt-get install -y nvidia-container-toolkit
sudo systemctl restart docker
```
3. Uncomment GPU lines in `docker-compose.yml`
4. Restart: `./run.sh restart`

### Custom Model Directory
To use a custom directory for models, modify `docker-compose.yml`:
```yaml
volumes:
  - /path/to/your/models:/root/.ollama
```

---

## 🆘 Troubleshooting

### Common Issues

**Port already in use:**
```bash
WEBUI_PORT=3002
OLLAMA_PORT=11435
./run.sh restart
```

**Permission denied:**
```bash
sudo usermod -aG docker $USER
newgrp docker
```

**Models not downloading:**
```bash
# Check internet connection
# Check disk space: df -h
# Check Docker logs: ./run.sh logs
```

**Web UI not connecting to Ollama:**
```bash
./run.sh status
docker network inspect ollama-network
```

### Debug Commands
```bash
docker-compose logs ollama
docker-compose logs ollama-webui
docker ps -a
docker stats
docker system df
```

---

## 📊 Monitoring
```bash
docker stats ollama ollama-webui
docker-compose logs -f
docker inspect ollama | grep -i health
```

---

## 🔒 Security Notes
- Change default ports when exposing to internet  
- Use reverse proxy (Nginx) for HTTPS in production  
- Set strong passwords for Web UI admin accounts  
- Regularly update containers: `./run.sh update`  

---

## 📝 File Structure
```
ollama-docker-deployment/
├── docker-compose.yml    # Main deployment configuration
├── .env.example          # Environment variables template
├── .env                  # Your configuration (created during setup)
├── .gitignore            # Git ignore rules
├── setup.sh              # Automated setup script
├── run.sh                # Management script
├── README.md             # This documentation
└── examples/             # API usage examples
    ├── python-example.py
    ├── javascript-example.js
    └── curl-examples.sh
```

---

## 🗂️ Data Persistence
- Models: `ollama_data` volume  
- Web UI data: `open-webui` volume  

Backup your data:
```bash
./run.sh backup
```

---

## 🚀 Performance Tips
- Use GPU if available (much faster)  
- Start with smaller models (mistral, phi) if you have limited RAM  
- Close unused applications to free up memory  
- Use quantized models for better performance  

---

## 🤝 Support
- Check the troubleshooting section above  
- Check Docker logs: `./run.sh logs`  
- Ensure you have enough disk space and RAM  
- Verify Docker and Docker Compose are properly installed  

---

## 📜 License
MIT License – feel free to use, modify, and distribute!  

---

🎉 **Happy Coding!**  
Your Ollama deployment is now ready! Start exploring:  

- Chat with models through the Web UI  
- Integrate with your applications using the API  
- Experiment with different models and prompts  
- Build amazing AI-powered applications!

