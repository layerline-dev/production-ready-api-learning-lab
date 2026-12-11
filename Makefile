SHELL := /bin/bash

.PHONY: dev bootstrap run clean

dev:
	./scripts/dev.sh

bootstrap:
	./scripts/dev.sh

run:
	. .venv/bin/activate && python -m uvicorn app.main:app --reload --port $${PORT:-8000}

clean:
	rm -rf .venv
