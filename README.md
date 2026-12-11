# production-ready-api-learning-lab

A hands-on Python lab to learn how to design and build production-ready APIs.

## Learning Objectives

- Understand how to design API contracts with OpenAPI.
- Implement a simple API using FastAPI.
- Apply authentication and request validation patterns.
- Document architecture decisions using ADRs.
- Practice engineering trade-offs through guided exercises.

## Repository Structure

- `app/main.py`: API entrypoint and routes.
- `app/auth.py`: Bearer token authentication example.
- `app/models.py`: Validation models (Pydantic).
- `app/store.py`: In-memory data store for learning purposes.
- `openapi/openapi.yaml`: Sample OpenAPI specification.
- `docs/adr/`: Architecture Decision Records.
- `docs/exercises.md`: Practical exercises list.

## Quick Start

Prerequisite: Python 3.10+ (Python 3.13 recommended)

Fastest way (one command):

```bash
./run.sh
```

This command checks Python version, creates or recreates `.venv` when needed, installs dependencies using the same interpreter, creates `.env` from `.env.example` when missing, and starts the API.

Manual setup:

1. Create a virtual environment:

   ```bash
   python3 -m venv .venv
   source .venv/bin/activate
   python --version
   ```

2. Install dependencies:

   ```bash
   python -m pip install --upgrade pip
   python -m pip install -r requirements.txt
   ```

3. Configure environment variables:

   ```bash
   cp .env.example .env
   ```

4. Run the API:

   ```bash
   python -m uvicorn app.main:app --reload --port 8000
   ```

Using `python -m uvicorn` ensures the server always runs with your currently active interpreter (the virtual environment), not an older global Python install.

If you see dependency errors mentioning unsupported Python versions (for example, pip trying to resolve packages for Python 3.8), recreate the virtual environment with Python 3.13:

```bash
deactivate 2>/dev/null || true
rm -rf .venv
python3 -m venv .venv
source .venv/bin/activate
python -m pip install --upgrade pip
python -m pip install -r requirements.txt
```

5. Open docs:

   - Swagger UI: http://localhost:8000/docs
   - ReDoc: http://localhost:8000/redoc

Optional Make targets:

```bash
make dev      # full bootstrap + run
make setup    # bootstrap only
make run      # run only (expects .venv ready)
make clean    # remove .venv
```

## API Authentication Example

`POST /items` is protected with a Bearer token.

Disclaimer: This lab uses a static Bearer token only for exercise purposes. In production, use a robust authentication and authorization approach such as OAuth2/OIDC with short-lived tokens, key rotation, proper secret management, and role-based access control.

Example request:

```bash
curl -X POST http://localhost:8000/items \
  -H "Authorization: Bearer dev-token" \
  -H "Content-Type: application/json" \
  -d '{"name":"Design Patterns Book","price":29.9,"in_stock":true}'
```

If the token is missing or invalid, the API returns `401 Unauthorized`.

## Validation Example

`POST /items` validates the payload:

- `name`: required, 2-100 chars
- `price`: required, number > 0
- `description`: optional, max 500 chars
- `in_stock`: optional boolean

Invalid payloads return `422 Unprocessable Entity` from FastAPI/Pydantic.

## Suggested Mentoring Flow

1. Review the OpenAPI contract first.
2. Compare implementation against the contract.
3. Discuss architecture decisions in ADRs.
4. Select exercises based on learner goals (developer, PM, or BA).
