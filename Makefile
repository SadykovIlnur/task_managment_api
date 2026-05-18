.PHONY: help build up down logs test clean

help:
	@echo "Available commands:"
	@echo "  make build    - Build Docker images"
	@echo "  make up       - Start all services"
	@echo "  make down     - Stop all services"
	@echo "  make logs     - View logs"
	@echo "  make test     - Run tests"
	@echo "  make clean    - Clean up volumes"

build:
	docker-compose build

up:
	docker-compose up -d
	@echo "Services started. Access:"
	@echo "  API: http://localhost:8000"
	@echo "  Grafana: http://localhost:3000 (admin/$$GRAFANA_PASSWORD)"
	@echo "  Loki: http://localhost:3100"

down:
	docker-compose down

logs:
	docker-compose logs -f

test:
	pytest tests/ -v --asyncio-mode=auto

clean:
	docker-compose down -v
	docker system prune -f

shell:
	docker-compose exec app /bin/bash

psql:
	docker-compose exec db psql -U $$POSTGRES_USER -d $$POSTGRES_DB

redis:
	docker-compose exec redis redis-cli