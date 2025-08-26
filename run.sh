#!/bin/bash

case "$1" in
    start)
        echo "Starting Ollama services..."
        docker-compose up -d
        ;;
    stop)
        echo "Stopping Ollama services..."
        docker-compose down
        ;;
    restart)
        echo "Restarting Ollama services..."
        docker-compose restart
        ;;
    logs)
        docker-compose logs -f
        ;;
    status)
        docker-compose ps
        ;;
    update)
        echo "Updating containers..."
        docker-compose pull
        docker-compose up -d
        ;;
    pull-model)
        if [ -z "$2" ]; then
            echo "Usage: ./run.sh pull-model <model-name>"
            echo "Example: ./run.sh pull-model llama2"
            exit 1
        fi
        echo "Pulling model: $2"
        docker exec ollama ollama pull $2
        ;;
    list-models)
        docker exec ollama ollama list
        ;;
    backup)
        echo "Creating backup..."
        BACKUP_DIR="backup/$(date +%Y%m%d_%H%M%S)"
        mkdir -p $BACKUP_DIR
        docker run --rm -v ollama_data:/source -v $(pwd)/$BACKUP_DIR:/backup alpine \
            tar czf /backup/ollama-backup.tar.gz -C /source .
        docker run --rm -v open-webui:/source -v $(pwd)/$BACKUP_DIR:/backup alpine \
            tar czf /backup/webui-backup.tar.gz -C /source .
        echo "Backup created in: $BACKUP_DIR"
        ;;
    *)
        echo "Usage: $0 {start|stop|restart|logs|status|update|pull-model|list-models|backup}"
        echo ""
        echo "Commands:"
        echo "  start         - Start all services"
        echo "  stop          - Stop all services"
        echo "  restart       - Restart all services"
        echo "  logs          - View logs (follow mode)"
        echo "  status        - Show container status"
        echo "  update        - Update to latest versions"
        echo "  pull-model    - Download a model (e.g., ./run.sh pull-model llama2)"
        echo "  list-models   - List downloaded models"
        echo "  backup        - Create backup of data"
        exit 1
        ;;
esac
