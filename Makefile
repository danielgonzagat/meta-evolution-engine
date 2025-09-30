# Meta Evolution Engine Makefile
.PHONY: help build up down restart logs clean clone-repos test eval setup

# Default target
help:
	@echo "Meta Evolution Engine Commands:"
	@echo "  make setup          - Initial setup (clone repos, install deps)"
	@echo "  make build          - Build all Docker images"
	@echo "  make up             - Start all services"
	@echo "  make down           - Stop all services"
	@echo "  make restart        - Restart all services"
	@echo "  make logs           - Show logs from all services"
	@echo "  make logs-meta      - Show logs from meta-engine"
	@echo "  make logs-vllm      - Show logs from vLLM"
	@echo "  make clean          - Clean up containers and volumes"
	@echo "  make test           - Run tests"
	@echo "  make eval           - Run evaluation benchmarks"
	@echo "  make clone-repos    - Clone all required repositories"

# Setup
setup: clone-repos
	@echo "Setting up Meta Evolution Engine..."
	cp .env.example .env || echo "No .env.example found, please create .env manually"
	mkdir -p logs data models datasets
	@echo "Setup complete. Edit .env with your API keys."

# Clone repositories
clone-repos:
	@echo "Cloning repositories..."
	bash clone_iaaaaa_repos.sh

# Docker commands
build:
	docker-compose build --parallel

up:
	docker-compose up -d
	@echo "Services starting... Check status with 'make logs'"

down:
	docker-compose down

restart: down up

logs:
	docker-compose logs -f

logs-meta:
	docker-compose logs -f meta-engine

logs-vllm:
	docker-compose logs -f vllm

# Development
dev:
	docker-compose -f docker-compose.yml -f docker-compose.dev.yml up

# Testing
test:
	docker-compose exec meta-engine pytest tests/ -v

# Evaluation
eval:
	docker-compose exec meta-engine python -m lm_evaluation_harness \
		--model hf-causal \
		--model_args pretrained=mistralai/Mistral-7B-Instruct-v0.1 \
		--tasks hellaswag,mmlu \
		--device cuda:0 \
		--batch_size 8

# Data pipeline
data-process:
	docker-compose exec data-pipeline python -m dolma.process

# Auto-evolution
evolve:
	docker-compose exec meta-engine python meta_evolution_engine.py --evolve

# Backup
backup:
	@echo "Creating backup..."
	docker-compose exec meta-engine tar czf /backup/meta_backup_$(date +%Y%m%d_%H%M%S).tar.gz /app
	docker cp $$(docker-compose ps -q meta-engine):/backup ./

# Clean up
clean:
	docker-compose down -v
	docker system prune -f
	rm -rf logs/* data/* models/* datasets/*

# Status
status:
	@echo "=== Service Status ==="
	docker-compose ps
	@echo ""
	@echo "=== Resource Usage ==="
	docker stats --no-stream

# Health check
health:
	@echo "Checking service health..."
	@docker-compose ps | grep -q "Up" && echo "✅ Services are running" || echo "❌ Some services are down"
	@curl -s http://localhost:8000/health > /dev/null && echo "✅ vLLM is healthy" || echo "❌ vLLM is not responding"
	@curl -s http://localhost:5000 > /dev/null && echo "✅ MLflow is healthy" || echo "❌ MLflow is not responding"

# Interactive shell
shell:
	docker-compose exec meta-engine bash

shell-vllm:
	docker-compose exec vllm bash