# EduPulse Bengaluru

**Educational Event, Traffic & Demand Intelligence**

EduPulse is a proposed platform focused on colleges, universities, examinations and educational-institution-hosted events. It aims to create a verified view of what is happening across Bengaluru, then translate those events into evidence-backed traffic exposure, mobility and accommodation signals.

> **MVP sequence:** Build the verified educational-event calendar first. Add traffic, mobility and accommodation intelligence as evidence and partner observations become available.

## Pilot decisions

- **Geography:** Bengaluru, Karnataka, India.
- **Scope:** Colleges, universities, examinations and events organised by or hosted at educational institutions.
- **Event types:** Annual days, cultural festivals, sports meets, technical fests, hackathons, inter-college competitions, academic conferences, convocations, open days and relevant entrance examinations.
- **Initial customers to validate:** Mobility/transport operators and accommodation providers.
- **Potential later customer/partner:** Colleges and universities.
- **Forecasting:** City-level first; locality/corridor indicators only when data supports them.
- **Institution cohort target:** 15–20 researched institutions.
- **Source audit target:** 10–15 usable sources, prioritising official sources.

## Product layers

1. **Event intelligence:** Discover, normalise, verify and version educational events.
2. **Traffic intelligence:** Separate normal traffic baseline from potential event-related uplift; identify exposed corridors and access points.
3. **Mobility intelligence:** Estimate visitor and trip scenarios by time window and mode where evidence supports it.
4. **Accommodation intelligence:** Estimate potential overnight visitors and room demand, with explicit assumptions and partner validation.

## Important boundaries

- No unrelated concerts, general commercial expos or standalone public events.
- No student-level tracking, admit-card collection, personal itineraries or unnecessary personal data.
- No bypassing logins, CAPTCHAs, access controls or source restrictions.
- No claims of live traffic, exact attendee movements, exact road capacity or guaranteed accommodation demand without suitable licensed/partner data.
- Candidate sources in this repository are research leads, not confirmed integrations or permissions.

## Documentation

- [Product scope and requirements](docs/PRODUCT_MVP.md)
- [Bengaluru source inventory and audit plan](docs/SOURCE_INVENTORY.md)
- [Architecture and data model](docs/ARCHITECTURE_AND_DATA_MODEL.md)
- [Roadmap and engineering backlog](docs/ROADMAP_AND_BACKLOG.md)
- [Forecasting, validation and risks](docs/FORECASTING_VALIDATION_AND_RISKS.md)
- [Initial database schema](database/001_initial_schema.sql)
- [Institution registry CSV template](data/templates/institution_registry.csv)
- [Source registry CSV template](data/templates/source_registry.csv)

## Proposed technical direction

Start with a modular monolith: Python/FastAPI, PostgreSQL/PostGIS, background ingestion jobs and a lightweight dashboard. Keep source ingestion, event verification, geospatial analysis and forecasting as separate modules. Avoid microservices and Kubernetes in the first pilot.

## Current status

This repository contains the initial product definition and implementation blueprint. No live source integration, partner data feed, forecast accuracy or commercial validation is claimed. Source access, terms/licences, reliability and completeness must be audited before automation.

## Working principles

- Every confirmed critical event field must have traceable evidence.
- Preserve source URL, retrieval time, publication time when known, content hash and parser version.
- Distinguish discovered, pending-review, verified, disputed, cancelled and completed events.
- Never silently overwrite event changes.
- Registrations, expected attendance, actual attendance, persons, trips, visitor groups and rooms are different measures.
- Keep baseline traffic separate from event-related uplift.
- Record forecast inputs, assumptions, model version, units, uncertainty and confidence.
- Use aggregated partner observations and minimise personal data.
