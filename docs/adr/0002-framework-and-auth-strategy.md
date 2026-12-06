# ADR 0002: FastAPI with Token-Based Auth for the Lab

## Status
Accepted

## Context
We need a compact implementation that demonstrates API contracts, request validation, and authentication with minimal setup overhead.

## Decision
- Use FastAPI for implementation and automatic API documentation.
- Use HTTP Bearer token authentication for protected write endpoints.
- Keep persistence in memory to keep focus on API fundamentals.

## Consequences
- Learners can focus on architecture and API quality before infrastructure complexity.
- The auth strategy is easy to understand and replace later with OAuth2/JWT.
- In-memory storage is not production-ready and must be replaced in advanced exercises.
