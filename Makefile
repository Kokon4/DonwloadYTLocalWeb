# Comandos del proyecto con nombres fáciles de recordar.
# Escribe `make` (sin nada más) para ver la lista.
#
# Cada orden está escrita completa debajo de su nombre: si algún día no tienes `make`
# (p. ej. en Windows), puedes copiarla y ejecutarla a mano.

.DEFAULT_GOAL := help
.PHONY: help install dev backend frontend dev-lan frontend-lan test up up-lan update-yt-dlp

help: ## Muestra esta ayuda
	@echo "Uso: make <orden>"
	@echo
	@grep -E '^[a-z-]+:.*## ' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*## "} {printf "  make %-15s %s\n", $$1, $$2}'

# --- Desarrollo (sin Docker) ---

install: ## Primera vez: crea el entorno de Python e instala todo
	cd backend && python3.12 -m venv .venv && .venv/bin/pip install -r requirements-dev.txt
	cd frontend && npm ci

dev: ## Arranca backend y frontend a la vez → http://localhost:5173 (Ctrl+C para todo)
	@$(MAKE) --no-print-directory -j2 backend frontend

backend: ## Arranca solo el backend → http://127.0.0.1:8000
	cd backend && .venv/bin/uvicorn app.server:app --reload

frontend: ## Arranca solo el frontend → http://localhost:5173
	cd frontend && npm run dev

dev-lan: ## Como `dev`, pero accesible desde tu red (ver ADR 0004)
	@$(MAKE) --no-print-directory -j2 backend frontend-lan

frontend-lan:
	cd frontend && npm run dev -- --host

test: ## Tests y comprobación de tipos (backend y frontend)
	cd backend && .venv/bin/pytest -q && .venv/bin/mypy
	cd frontend && npx vue-tsc -b

# --- Uso (con Docker) ---

up: ## Usa la app con Docker → http://localhost:8000
	docker compose up --build

up-lan: ## Como `up`, pero accesible desde tu red (ver ADR 0004)
	DOWNLOADYT_HOST=0.0.0.0 docker compose up --build

update-yt-dlp: ## Actualiza yt-dlp a la última versión y reconstruye (ver ADR 0003)
	docker compose run --rm update-yt-dlp && docker compose up --build
