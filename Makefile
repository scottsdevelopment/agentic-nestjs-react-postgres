# NestJS + React + PostgreSQL Development Makefile

.PHONY: help build up down restart logs logs-follow shell install clean setup

# Default target
help:
	@echo "Available commands:"
	@echo "  make up              - Start all services"
	@echo "  make down            - Stop all services"
	@echo "  make restart         - Restart all services"
	@echo "  make build           - Build all services"
	@echo "  make logs [service]     - Show last 100 log lines (service: backend|frontend|postgres)"
	@echo "  make logs-follow [service] - Follow logs in real-time (service: backend|frontend|postgres)"
	@echo "  make status          - Show container status"
	@echo ""
	@echo "Development commands:"
	@echo "  make install [service] - Install dependencies (service: backend|frontend)"
	@echo "  make shell [service]   - Open shell (service: backend|frontend|postgres)"
	@echo ""
	@echo "Utility commands:"
	@echo "  make clean           - Remove all containers and volumes"
	@echo "  make setup           - Complete development environment setup"
	@echo ""
	@echo "Examples:"
	@echo "  make setup           - Complete setup"
	@echo "  make install backend"
	@echo "  make shell postgres"

# Docker Compose commands
up:
	docker compose up -d

down:
	docker compose down

restart:
	docker compose restart

build:
	docker compose build

logs:
	@if [ -z "$(filter-out $@,$(MAKECMDGOALS))" ]; then \
		docker compose logs --tail=100; \
	else \
		docker compose logs --tail=100 $(filter-out $@,$(MAKECMDGOALS)); \
	fi

logs-follow:
	@if [ -z "$(filter-out $@,$(MAKECMDGOALS))" ]; then \
		docker compose logs -f; \
	else \
		docker compose logs -f $(filter-out $@,$(MAKECMDGOALS)); \
	fi

status:
	docker compose ps

# Development commands
install:
	@if [ -z "$(filter-out $@,$(MAKECMDGOALS))" ]; then \
		echo "Please specify a service: make install [backend|frontend]"; \
	else \
		docker compose exec $(filter-out $@,$(MAKECMDGOALS)) sh -c "cd /app && npm install"; \
	fi

# Shell access
shell:
	@if [ -z "$(filter-out $@,$(MAKECMDGOALS))" ]; then \
		echo "Please specify a service: make shell [backend|frontend|postgres]"; \
	else \
		docker compose exec $(filter-out $@,$(MAKECMDGOALS)) sh; \
	fi

# Utility commands
clean:
	docker compose down -v
	docker system prune -f

# Complete development environment setup
setup:
	@echo "🔨 Building Docker images..."
	@make build
	@echo "📦 Installing dependencies..."
	@make install backend
	@make install frontend
	@echo "🚀 Starting services..."
	@make up
	@echo "⏳ Waiting for services to start..."
	@sleep 5
	@echo "📊 Checking service status..."
	@make status
	@echo ""
	@echo "✅ Development environment ready!"
	@echo "🌐 Backend: http://localhost:3000"
	@echo "🌐 Frontend: http://localhost:3001"
	@echo "🗄️  PostgreSQL: localhost:5432"
	@echo ""
	@echo "💡 Use 'make logs [service]' to view logs"
	@echo "💡 Use 'make shell [service]' to open a shell"

# Catch-all targets to prevent Make from trying to build argument targets
%:
	@:
