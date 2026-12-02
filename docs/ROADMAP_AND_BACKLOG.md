# Roadmap and Engineering Backlog

## Planning assumption
Indicative 13-week plan for one experienced engineer, assuming timely source access and partner engagement. This is a planning estimate, not a delivery guarantee.

## Roadmap
| Phase | Weeks | Outcome |
|---|---:|---|
| Foundation and source feasibility | 1 | Repo, local stack, database, audit first sources |
| Institution registry | 2–3 | Institution, campus, venue master |
| Event discovery and evidence | 4–5 | Candidate extraction, evidence and review queue |
| Verification and exams | 6–7 | Revisions, priority exam coverage, verified calendar |
| Bengaluru geography | 8–9 | Campus mapping, transport access and corridors |
| Demand scenarios | 10–11 | Traffic exposure, mobility and accommodation scenarios |
| Pilot interface and validation | 12–13 | Dashboard/API, partner imports and evaluation |

## Epics
**EP-00 Engineering foundation (P0):** Python project, lint/type/test config, Docker Compose (API, PostGIS, Redis), .env.example, structured logging, health endpoints, Alembic and CI. Done when local setup is reproducible and CI runs on pull requests.

**EP-01 Institution registry (P0):** institution, aliases, campus and venue models; geospatial fields; source-backed verification; duplicate detection and merge. Done when multiple campuses per institution work and venue is not conflated with institution address.

**EP-02 Source registry and evidence (P0):** source audit status; manual import first; permitted fetch adapters after terms review; fetch history, hashes, parser versions, retry/failure queue. Done when each extracted record traces to source and retrieval attempt.

**EP-03 Event discovery (P0):** taxonomy; approved HTML/PDF extraction; title, organiser, host, dates, venue and attendance claims; timezone normalisation; deduplication; manual import/review. Done when ingestion is idempotent and uncertain fields remain unknown.

**EP-04 Verification/change detection (P0):** field-level evidence, status transitions, conflict resolution, immutable revisions and reviewer audit trail. Done when every verified critical field has evidence and changes are auditable.

**EP-05 Examination intelligence (P0):** public schedule/notice monitoring for JEE Main, NEET UG, COMEDK and KCET; represent exam phases separately where relevant. Do not ingest candidate-specific portal data.

**EP-06 Bengaluru geography (P0):** campus coordinates, locality references, road corridors, metro/bus access, parking/drop-off points and boundary/version provenance.

**EP-07 Traffic intelligence (P1):** baseline observations by comparable day/time; candidate exposed corridors; event uplift scenarios; uncertainty and data coverage. No live traffic claim without an approved feed.

**EP-08 Mobility intelligence (P1):** expected attendance, external participant share, origin zones, travel mode and time bands; partner aggregate imports; actual-vs-estimated comparisons.

**EP-09 Accommodation intelligence (P1):** local/non-local and overnight shares; group and room assumptions; locality estimates; hotel/PG aggregate observations and validation.

**EP-10 Forecasting (P1):** transparent rules/scenarios; persist assumptions and model version; calibration and error reporting. ML only after adequate historical labelled observations.

**EP-11 Dashboard/API (P1):** calendar, event detail/evidence, map, traffic/mobility/accommodation panels, filters and documented API.

**EP-12 Commercial/partner operations (P2):** tenant access, API keys, subscriptions, alert preferences, partner data agreements and usage metering.

## First 10 implementation tasks
1. Initialise project, CI and Docker Compose.
2. Create first PostGIS migration.
3. Define institution/campus/venue schema.
4. Create source registry and audit workflow.
5. Research 15–20 Bengaluru institution candidates.
6. Audit 10–15 official/organiser sources.
7. Import historical event notices as test fixtures.
8. Build event extraction and human review.
9. Add event revision and provenance workflow.
10. Publish a verified calendar before building forecasts.

## Definition of done
Tests pass; migrations are reproducible; source rights are documented; event records have evidence and status; revisions are immutable; missing values remain null; logs avoid personal data; docs and operational runbooks are updated.
