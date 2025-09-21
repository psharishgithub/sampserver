# SA-MP Server Docker Management
# Use these commands to manage your SA-MP server

.PHONY: help build start stop restart logs shell clean status

# Default target
help: ## Show this help message
	@echo "SA-MP Server Docker Commands:"
	@echo ""
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-15s\033[0m %s\n", $$1, $$2}'

build: ## Build the SA-MP server Docker image
	docker compose build

start: ## Start the SA-MP server
	docker compose up -d

stop: ## Stop the SA-MP server
	docker compose down

restart: ## Restart the SA-MP server
	docker compose restart

logs: ## View server logs
	docker compose logs -f samp-server

shell: ## Access server shell
	docker compose exec samp-server /bin/bash

status: ## Show server status
	docker compose ps

clean: ## Remove containers and images
	docker compose down --rmi all --volumes

dev: ## Start in development mode (with logs)
	docker compose up --build

rebuild: ## Rebuild and start fresh
	docker compose down && docker compose up --build -d

backup: ## Backup persistent data
	docker run --rm -v sampserver_samp-logs:/data -v $(PWD)/backups:/backup alpine tar czf /backup/samp-logs-$(shell date +%Y%m%d_%H%M%S).tar.gz -C /data .
	docker run --rm -v sampserver_samp-scriptfiles:/data -v $(PWD)/backups:/backup alpine tar czf /backup/samp-scriptfiles-$(shell date +%Y%m%d_%H%M%S).tar.gz -C /data .
	docker run --rm -v sampserver_samp-saves:/data -v $(PWD)/backups:/backup alpine tar czf /backup/samp-saves-$(shell date +%Y%m%d_%H%M%S).tar.gz -C /data .
