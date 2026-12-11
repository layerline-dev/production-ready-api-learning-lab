SHELL := /bin/bash

.PHONY: dev setup bootstrap run clean

dev:
	./scripts/dev.sh

setup:
	./scripts/dev.sh --setup-only

bootstrap:
	./scripts/dev.sh --setup-only

run:
	. .venv/bin/activate && python -m uvicorn app.main:app --reload --port $${PORT:-8000}

clean:
	rm -rf .venv
