# OpsPulse Web Frontend

React 19 + TypeScript + Vite frontend for the OpsPulse universal business operations platform.

## Run locally
```bash
cd frontend
npm install
npm run dev
```

Production build:
```bash
npm run build
npm run preview
```

## UI direction
The supplied OpsPulse desktop and mobile references are the fixed design source: dark charcoal surfaces, lime-green accent, OpsPulse P mark, left navigation, top search bar, KPI cards, fleet tracking workspace, operations analytics, driver performance, recent deliveries and alerts. Do not redesign the brand or visual system.

## Current scope
- Responsive desktop/tablet/mobile web layout.
- Dashboard, fleet, vehicle, driver and delivery views.
- AI Module Builder UI draft, settings, reports and business navigation.
- Demo-only map and sample operational data.

## Integration status
This frontend currently uses demonstration data. The following require backend services before production: authentication, tenant-scoped CRUD, real map/GPS provider, persistent records, AI schema generation, workflows, imports, permissions and audit history. Never treat sample metrics or the map preview as live data.

## Frontend UI milestone

The frontend includes the dashboard, fleet overview, vehicle and driver registers, delivery register, trips and routes, inventory, expenses, finance, customers, suppliers, AI module builder, visual form builder, workflow canvas, Excel/CSV import preview, reports, user management and settings entry points.

Displayed records and KPIs are demo data. Create actions, search, local filters, record preview and builder interactions are frontend-only and are not persisted to an API. The map is illustrative, not live GPS.

## Build check
```bash
npm run build
```
