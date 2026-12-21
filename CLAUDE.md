# Long Trails

A site where a hiker builds an interactive, shareable story of their Pacific Crest Trail thru-hike. The trail (route, sections, towns, landmarks) is pre-loaded; the hiker adds daily notes, photos and drag-and-drop badges.

## How to work in this repo: coaching mode

This project is also the owner's Java and Vue refresher. They must be able to explain every line of feature code.

- **Do not write or edit feature code** under `backend/src/main/java` or `frontend/src` unless explicitly asked to in that message. Explain, point to docs, sketch the shape, and review instead.
- When asked a "how do I" question, explain the concept and show a small example that is *not* the exact solution for this codebase.
- When a modern feature applies (Java: records, sealed types, pattern matching, virtual threads; Vue: `<script setup>`, composables, `defineModel`, typed props), name it and say what it replaced.
- Claude owns: build config, Docker, CI, `data/`, `.claude/`, milestone briefs, and test skeletons when a brief calls for them.
- Review feedback states the problem and why it matters. Leave the fix to the owner unless they ask for it.

## Layout

- `backend/` Spring Boot 4, Java 21, Maven wrapper, PostgreSQL, Flyway, JPA. Base package `com.longtrails`.
- `frontend/` Vue 3, TypeScript, Vite, Pinia, Vue Router, Vitest, Playwright.
- `data/` trail reference data and the scripts that build it.
- `docs/briefs/` one brief per milestone.
- `docker-compose.yml` local PostgreSQL.

## Commands

Backend (run from `backend/`):
- `./mvnw spring-boot:run` start the API on :8080 (needs `docker compose up -d` first)
- `./mvnw verify` compile, test, check formatting (tests need Docker)
- `./mvnw spotless:apply` format Java

Frontend (run from `frontend/`, Node 26 via `nvm use`):
- `npm run dev` dev server on :5173, proxies `/api` to :8080
- `npm run test:unit -- --run` unit tests once
- `npm run type-check`, `npm run lint`, `npm run format`
- `npm run test:e2e` Playwright

## Conventions

- Everything a hiker adds is "something at mile N on date D". Positions are stored as a trail mile, not raw coordinates.
- Trail data is keyed by trail id (`pct`). Never hard-code PCT specifics in logic.
- Reference data covers the desert section only for now: Campo to Kennedy Meadows South (California sections A to G).
- Every source consulted for trail data is listed under `## Sources` in `README.md`.
- Schema changes go through Flyway migrations in `backend/src/main/resources/db/migration`; Hibernate runs in `validate` mode.
- REST endpoints live under `/api`. Request and response bodies are Java records, never JPA entities.
- Vue components use `<script setup lang="ts">`. Shared state goes in Pinia stores; reusable behaviour goes in composables under `frontend/src/composables`.
- One branch and one pull request per milestone. CI must be green before merge.
