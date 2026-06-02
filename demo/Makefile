COMPOSE := docker compose
DATABASE_URL := postgresql://developer:developer@postgres:5432/advanced_databases

.PHONY: up down reset seed psql

up:
	$(COMPOSE) up -d --build

down:
	$(COMPOSE) down

reset:
	$(COMPOSE) down -v
	$(COMPOSE) up -d --build

seed:
	$(COMPOSE) exec workspace psql "$(DATABASE_URL)" -f /workspace/session/demo/seed.sql

psql:
	$(COMPOSE) exec workspace psql "$(DATABASE_URL)"

