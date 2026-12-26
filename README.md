# OpsPulse

OpsPulse is a universal business operations platform. Logistics and fleet management is the first complete industry solution. The long-term product includes configurable business modules, AI-assisted and visual no-code building, operational workflows, reports and an Android app with offline-first data capture.

## Repository layout
- `frontend/` — React 19 + TypeScript + Vite web application.
- Future application areas: `android/`, `backend/`, `services/`, `infrastructure/`, and `docs/`.

## Start the frontend
```bash
cd frontend
npm install
npm run dev
```

Build:
```bash
npm run build
```

## Design requirement
The user-provided OpsPulse UI reference images are the fixed visual source of truth. Preserve the exact brand direction, P mark, dark charcoal/black surfaces, lime-green accents, typography hierarchy, sidebar structure, dashboard composition, spacing and mobile/desktop consistency. No unrequested redesigns.

## Status
The frontend is the first implementation milestone. Current metrics and fleet map are demonstration UI only; no live GPS, production API, authentication, database persistence or sync is connected yet.
