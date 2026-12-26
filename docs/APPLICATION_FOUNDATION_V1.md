# OpsPulse — Application Foundation v1

## Scope
This is the first multi-platform application foundation, not a production release. The user-provided desktop and Android UI references remain the visual source of truth. Preserve the OpsPulse P mark, name, dark charcoal surfaces, lime-green accents, dashboard hierarchy and mobile navigation.

## Repository areas
- `frontend/`: React 19 + TypeScript + Vite web interface.
- `android/`: Flutter mobile application shell and owner dashboard starter.
- `backend/`: Spring Boot 3.4 / Java 21 API shell.
- `infrastructure/`: local PostgreSQL and Redis services.
- `docs/`: product and architecture decisions.

## Start local dependencies
From the repository root:
```bash
docker compose -f infrastructure/docker-compose.yml up -d
```
Set the matching database environment variables, then start the API:
```bash
cd backend
mvn spring-boot:run
```
API health endpoint: `GET http://localhost:8080/api/v1/health`.

Start web:
```bash
cd frontend
npm install
npm run dev
```
Start Android:
```bash
cd android
flutter pub get
flutter run
```

## Data foundations
PostgreSQL is the system of record for tenants, users, memberships, custom module metadata, custom records and audit events. Custom records use JSONB with tenant/module indexes. Do not create a physical table for every customer-defined module.

## Security and tenancy requirements for next milestones
- Enforce organisation scoping server-side on every tenant-owned query.
- Add authentication, session rotation, RBAC and resource-level authorization before exposing business data.
- Validate custom module schemas and keep published schema versions.
- Add optimistic concurrency for offline edits and explicit conflict handling.
- Encrypt local mobile data and require online authorization for sensitive approvals.
- Never commit secrets; use environment variables and managed secret storage.
- GPS/location access must be opt-in, purpose-limited and visible to the user.

## Explicitly not production-ready yet
Authentication, authorization enforcement, CRUD modules, API contracts, real GPS/maps, AI generation, workflow execution, Android offline database/sync engine, file storage, audit event writing, automated tests and deployment are not complete. Current dashboard values and map graphics are demonstration content only.
