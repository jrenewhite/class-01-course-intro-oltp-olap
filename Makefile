SESSION_DB_URL := postgresql://developer:developer@postgres:5432/advanced_databases

.PHONY: up down reset seed psql test

up:
	$(MAKE) -C demo up

down:
	$(MAKE) -C demo down

reset:
	$(MAKE) -C demo reset

seed:
	$(MAKE) -C demo seed

psql:
	$(MAKE) -C demo psql

test:
	DATABASE_URL=$(SESSION_DB_URL) ./scripts/run-all.sh

