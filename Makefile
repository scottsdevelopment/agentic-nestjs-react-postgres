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
	@echo "  make test [service]    - Run tests (service: backend|frontend|all)"
	@echo "  make test-watch [service] - Run tests in watch mode (service: backend|frontend)"
	@echo "  make test-coverage [service] - Run tests with coverage (service: backend|frontend)"
	@echo ""
	@echo "Utility commands:"
	@echo "  make clean           - Remove all containers and volumes"
	@echo "  make setup           - Complete development environment setup"
	@echo ""
	@echo "Examples:"
	@echo "  make setup           - Complete setup"
	@echo "  make install backend"
	@echo "  make shell postgres"
	@echo "  make test all        - Run all tests"
	@echo "  make test-coverage frontend"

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

# Test commands
test:
	@if [ -z "$(filter-out $@,$(MAKECMDGOALS))" ]; then \
		echo "Please specify a service: make test [backend|frontend|all]"; \
	elif [ "$(filter-out $@,$(MAKECMDGOALS))" = "all" ]; then \
		echo "🧪 Running all tests..."; \
		echo "📋 Backend tests:"; \
		docker compose exec backend sh -c "cd /app && npm test"; \
		echo "📋 Frontend tests:"; \
		docker compose exec frontend sh -c "cd /app && npm test"; \
	else \
		docker compose exec $(filter-out $@,$(MAKECMDGOALS)) sh -c "cd /app && npm test"; \
	fi

test-watch:
	@if [ -z "$(filter-out $@,$(MAKECMDGOALS))" ]; then \
		echo "Please specify a service: make test-watch [backend|frontend]"; \
	else \
		docker compose exec $(filter-out $@,$(MAKECMDGOALS)) sh -c "cd /app && npm run test:watch"; \
	fi

test-coverage:
	@if [ -z "$(filter-out $@,$(MAKECMDGOALS))" ]; then \
		echo "Please specify a service: make test-coverage [backend|frontend]"; \
	elif [ "$(filter-out $@,$(MAKECMDGOALS))" = "backend" ]; then \
		docker compose exec backend sh -c "cd /app && npm run test:cov"; \
	else \
		docker compose exec $(filter-out $@,$(MAKECMDGOALS)) sh -c "cd /app && npm run test:coverage"; \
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
