# long-trails-project

Helping people create a souvenir of their thru-hike that reflects the thru-hike experience.

The first version is an interactive story of a Pacific Crest Trail hike: the trail comes pre-loaded with its sections, towns and landmarks, and the hiker adds daily notes, photos and badges along it.

## Run it locally

Needs a Java 21+ JDK, Node 26 (`nvm use`), and Docker.

```sh
docker compose up -d              # PostgreSQL
cd backend && ./mvnw spring-boot:run   # API on http://localhost:8080
cd frontend && npm install && npm run dev   # site on http://localhost:5173
```

## Test

```sh
cd backend && ./mvnw verify
cd frontend && npm run test:unit -- --run
```

## Sources

Sources consulted for trail reference data, added as each is first used.

_None yet._

## Layout

- `backend/` Spring Boot API (Java 21, PostgreSQL, Flyway)
- `frontend/` Vue 3 + TypeScript site
- `data/` trail reference data
- `docs/briefs/` milestone briefs
