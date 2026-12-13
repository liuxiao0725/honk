# Hope UI

Hope is an independent, mobile-first dashboard for Honk.

## Current status

This is the first frontend prototype. It is intentionally isolated under `hope-ui/`; it does not modify Honk routing, node selection, DNS, or datapath behavior.

The page connects to Honk's Native API and currently attempts to read:

- `GET /api/v1/runtime?detail=summary`
- `GET /api/v1/groups`
- `GET /api/v1/nodes`
- `GET /api/v1/connections?type=all&limit=8&detail=summary`

The API contract is still being wired and verified against the exact response schemas. Until that verification and build integration are complete, treat this as a development preview, not a production replacement for Doona.

## Local preview

Serve this directory with any static HTTP server. Configure the Native API base URL and bearer token in the connection dialog.

Use only a trusted LAN connection. Do not expose the Native API to the public internet. The token is held in browser session storage for this prototype.

## Design direction

- Mobile-first, compact card layout
- Four simple destinations: Home, Proxy, Connections, Settings
- Clear runtime status and traffic overview
- Keep frontend independent from the Honk core where practical
