# Architecture and Data Model

## Architecture choice
Use a modular monolith for the pilot: Python/FastAPI, PostgreSQL + PostGIS, background workers/scheduler, object storage for documents retained with permission, and a lightweight dashboard. Avoid microservices and Kubernetes until measured scale requires them.

## Logical flow
Official/organiser/partner sources -> source registry -> scheduled/manual ingestion -> evidence metadata and hashes -> parsing/extraction -> candidate event records -> human verification -> verified event registry -> institution/campus/venue -> traffic, mobility and accommodation intelligence -> scenario engine -> API/dashboard.

## Suggested project layout
- apps/api and apps/dashboard
- services/source_ingestion
- services/institution_registry
- services/event_intelligence
- services/traffic_intelligence
- services/mobility_intelligence
- services/accommodation_intelligence
- services/forecasting
- packages/database, evidence, geospatial and common
- migrations, tests/unit, tests/integration, tests/fixtures, infra/docker, docs

## Entity hierarchy
Institution -> Campus -> Venue -> Event edition. An institution is the organisation; a campus is a physical site; a venue is a hall, ground or exam venue; an event is a recurring concept; an edition is one occurrence with dates, venue and evidence. Never assume the institution's registered address is the event venue.

## Core entities
- source_registry: owner, authority, access and terms status.
- source_fetch: retrieval attempt, response metadata, hash and parser version.
- evidence_document: retained source/document metadata and publication/retrieval timestamps.
- institution: official identity, aliases, type and available identifiers.
- campus: physical site, address and PostGIS geometry.
- event_venue: auditorium, ground, hall or exam venue.
- event: recurring identity and category.
- event_edition: dated occurrence, organiser, venue and status.
- event_source_link: evidence linked to a specific event claim.
- event_revision: immutable history of material changes.
- event_participation: participating institutions/teams.
- event_attendance_signal: expected, registered or actual counts with basis and evidence.
- road_corridor and transport_access_point: road geometry and metro/bus/parking/drop-off locations.
- traffic_observation and event_traffic_impact: observed traffic and separately modelled event exposure.
- mobility_observation: aggregate passenger/trip counts by mode, zone and time.
- accommodation_partner and accommodation_observation: partner and aggregate inventory/occupancy.
- forecast_run and forecast_metric: model version, input snapshot, assumptions, unit, range and confidence.
- tenant, subscription, api_key, alert_subscription and data_quality_issue.

## Metric semantics
Registrations are not attendance. Attendees are persons, not trips. Inbound visitors are persons arriving from outside a defined local area. Trips are journeys; one person may make multiple trips. Rooms are rooms per night, not people. Occupancy is occupied rooms divided by available rooms for a specified period. Traffic volume must include a defined unit and time interval. Use Asia/Kolkata for Bengaluru local time; preserve all-day/unknown-time semantics.

## Provenance and revisions
Every confirmed critical field must link to evidence. Keep published_at, retrieved_at and verified_at distinct. Preserve content hash, parser version, extracted claim and reviewer decision. A material change creates a revision; never silently overwrite. One source may verify date but not attendance.

## Scenario logic
Accommodation: expected attendance × estimated non-local share × estimated overnight share = overnight visitor persons. Convert persons to rooms only with explicit group-size/room-sharing assumptions.

Mobility: estimate inbound persons by origin zone, mode share and arrival/departure time distribution; derive trips only with explicit trip assumptions.

Traffic: compare observed traffic with a comparable day/time/season baseline. Keep event uplift separate from baseline. Do not assert road capacity or congestion severity without suitable data.

Persist inputs, assumptions, model version, units, uncertainty and status. Return insufficient_observations if required inputs are missing.

## API outline
Base path /api/v1: GET /institutions; GET /institutions/{id}; GET /campuses; GET /events; GET /events/{id}; GET /events/{id}/revisions; GET /cities/bengaluru/events; GET /cities/bengaluru/traffic-signals; GET /cities/bengaluru/mobility-signals; GET /cities/bengaluru/accommodation-signals; GET /forecasts/{id}. Expose status, as-of timestamp, evidence references, units, confidence and assumptions.

## Security and privacy
No student-level data is required. Do not collect admit cards, personal contact details or individual itineraries. Partner feeds must be aggregated and contractually scoped. Use tenant isolation, least privilege, hashed API keys, external secrets, access logs, retention/deletion rules and incident procedures. Obtain qualified advice on DPDP Act applicability; do not claim categorical compliance merely because the MVP avoids student PII.
