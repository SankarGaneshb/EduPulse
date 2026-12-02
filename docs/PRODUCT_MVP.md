# EduPulse Bengaluru — Product MVP

## Vision
Create a trusted, evidence-backed calendar of examinations and events organised by or hosted at colleges and universities in Bengaluru. Translate those events into useful signals for traffic exposure, mobility planning and accommodation demand.

The motivating observation is that Bengaluru congestion is a real daily problem and education-related events may add concentrated demand at particular places and times. This is a hypothesis to measure, not a claim that college events explain citywide traffic.

## Decisions
| Dimension | MVP decision |
|---|---|
| Pilot geography | Bengaluru, Karnataka |
| Institutions | Colleges and universities |
| Events | Exams plus institution-organised/hosted events |
| Priority customer discovery | Mobility and accommodation operators |
| Forecast granularity | City-level; locality/corridor only with supporting data |
| Institution target | 15–20 researched institutions |
| Source target | 10–15 audited, usable sources |
| Build sequence | Verified event calendar, then demand intelligence |

## Event taxonomy
**Examinations:** JEE Main, JEE Advanced, NEET UG, COMEDK UGET, KCET and other relevant public entrance examinations where official source coverage is feasible.

**Institution events:** annual days; cultural festivals and inter-college cultural competitions; college sports days, tournaments and university sports meets; technical fests, hackathons, robotics events and project expos; academic conferences, seminars, paper presentations, quizzes and symposiums; management fests and business competitions hosted by institutions; convocations, orientations, open days and alumni reunions.

Each event receives a controlled category/subcategory, host institution, organiser, campus/venue, date/time, status and evidence links. Support multiple participating institutions and venues where needed.

## Exclusions
- Standalone concerts, unrelated commercial expos, unrelated job fairs and other non-education public events.
- Student-level tracking, personal travel itineraries, phone numbers, admit-card collection or candidate portal scraping.
- Circumventing logins, CAPTCHAs, access controls or source terms.
- Claims of live traffic, exact road capacity, exact centre allocation or guaranteed room demand without legitimate supporting data.

## Personas
**Mobility/transport operator:** anticipate event-related demand windows and locations; plan capacity; compare event periods with normal conditions.

**Hotel/PG/co-living operator:** identify events that may bring out-of-city visitors; understand possible overnight demand; compare scenarios with aggregate occupancy/bookings.

**College/university:** publish schedules and changes; share expected attendance and visitor composition; coordinate transport and accommodation.

## MVP workflow
1. Register an institution, campus and venue.
2. Discover an event from an official or discovery source.
3. Extract event details and preserve source evidence.
4. Verify critical fields; route uncertain/conflicting fields to human review.
5. Publish an event with field-level verification status.
6. Map campus, venue, nearby corridors and transit access.
7. Create traffic/mobility/accommodation scenarios only when inputs exist.
8. Compare estimates with aggregated partner observations.
9. Record forecast error and update assumptions.

## Event statuses
- discovered: found but not reviewed.
- pending_review: extracted; important fields need checking.
- verified: evidence is sufficient for fields explicitly marked verified.
- changed: material update detected and awaiting review.
- disputed: sources conflict or evidence is inadequate.
- cancelled: cancellation supported by evidence.
- completed: event date has passed; attendance may remain unknown.

Verification is field-specific: a verified date does not make attendance verified.

## Functional requirements
**Institution registry:** institution, campus and venue kept separate; aliases and identifiers; address and coordinates; source-backed identity/location verification; duplicate review and merge.

**Source/evidence:** source owner, URL, authority, access method, terms review, retrieval time, publication time where known, content hash and parser version. Archive material only where permitted.

**Event discovery:** collect approved HTML/PDF/public notices or partner imports. Extract title, category, organiser, host, date/time, venue and attendance claims. Normalise dates/time zones, deduplicate, detect changes and preserve revisions.

**Traffic/mobility:** map campus and venue access, roads, metro/bus/parking points. Separate normal baseline from event-related uplift. Do not present event exposure as live navigation.

**Accommodation:** separate local attendees, inbound day visitors and overnight visitors. Estimate rooms only with explicit visitor-share, overnight-share, group-size and room-sharing assumptions. Validate against aggregate partner data.

**Dashboard/API:** calendar and filters; event evidence/revisions; campus and corridor map; traffic exposure, mobility and accommodation panels; APIs expose provenance, units, uncertainty and data status.

## Non-functional requirements
Idempotent ingestion; bounded retries; audit trail; role-based reviewer access; tenant isolation; secrets outside source control; observability; retention/deletion policy; licence register; tests for dates, duplicates, revisions and units.

## Proposed acceptance targets (not achieved)
- 15–20 researched and location-checked institution/campus records.
- 10–15 sources audited for authority, access, terms, completeness and reliability.
- Priority exams and cultural, sports, technical and academic events represented.
- Every confirmed critical field has provenance.
- Material event changes create revisions; no silent overwrite.
- Ambiguous/conflicting records enter manual review.
- No student-level PII needed for core workflows.
- Missing evidence returns insufficient_observations, not invented forecasts.
- Five mobility and five accommodation discovery interviews; at least two paid pilot commitments before claiming commercial validation.

## Principles
Evidence before inference. The calendar is the foundation, not the final value proposition. Forecast ranges and confidence beat false precision. Event-related uplift is not total traffic. Registrations, attendees, people, trips, visitor groups and rooms are different measures. Prove Bengaluru before expanding to other cities.
