# Forecasting, Validation and Risks

## Do not start with AI forecasting
Event intelligence is the data foundation. Start with deterministic, explainable scenarios. A model trained on sparse or unverified events will create false precision.

## Keep quantities distinct
Registrations are not attendance; attendance is not inbound visitors; visitors are not trips; day visitors are not overnight visitors; persons are not rooms; total traffic is not event-related uplift. Every metric needs a unit, time window, geography, source, observation/estimate flag and confidence.

## Traffic scenario
1. Identify campus access points and nearby candidate road corridors.
2. Define a comparable baseline by weekday, time band and season where observations exist.
3. Estimate event-related trips only from attendance, inbound share, mode share and arrival/departure assumptions.
4. Compare estimates with legitimate traffic observations or partner data.
5. Publish exposure/risk bands only when coverage and confidence meet defined thresholds.

Do not describe a campus as causing citywide congestion. Do not call an event-impact estimate live traffic.

## Mobility scenario
Potential inputs: organiser attendance estimate, registration count, participating institutions, attendee origin distribution, travel modes and arrival/departure windows. Treat each input according to evidence quality. Unknown inputs remain null or explicit scenario assumptions.

## Accommodation scenario
Expected attendees × estimated non-local share = inbound visitor persons. Inbound visitor persons × estimated overnight share = overnight visitor persons. Overnight visitor persons ÷ assumed persons per room = room demand per night. This is a scenario, not a booking forecast, until calibrated against partner occupancy/booking observations. Record every assumption, unit, source and range.

## Suggested output statuses
- insufficient_observations
- scenario_only
- partner_calibrated
- observed

Confidence should reflect source authority, field completeness, recency, corroboration, attendance evidence and partner data coverage. Retain the component factors rather than hiding them in one score.

## Validation plan
**Event data:** manually verify a gold-standard sample of title, category, date, venue and organiser. Report discovery precision/recall and field-level accuracy separately. Track stale/cancelled events and time-to-detect changes.

**Traffic/mobility:** compare event windows with matched non-event baselines. Use partner counts or official observations where possible. Evaluate by corridor/time band and record confounders such as weather, roadworks, holidays and other large events.

**Accommodation:** compare scenario ranges with aggregate occupancy, booking pickup or property-level demand shared under agreement. Do not attribute coincident demand to an event without evidence.

**Commercial:** interview at least five mobility and five accommodation prospects. Ask about planning workflow, event-driven demand frequency, cost of being wrong, existing data, budget owner and paid-pilot criteria. Seek two paid pilot commitments before treating willingness to pay as validated.

## Principal risks
| Risk | Why it matters | Mitigation |
|---|---|---|
| Fragile source pages/PDFs | Ingestion can silently fail | Fetch health, hashes, parser version, alerts and manual fallback |
| Unclear reuse rights | Legal/commercial exposure | Terms/licence review before automation or redistribution |
| Inaccurate event details | Bad downstream signals | Field-level provenance and human review |
| Attendance unknown | Demand estimates weak | Organiser/partner data; ranges; null when absent |
| Traffic confounding | Event impact overstated | Matched baseline and corridor/time comparisons |
| No accommodation partner data | Room estimates speculative | Partner feed before predictive claims |
| Low willingness to pay | Product may not be commercial | Discovery interviews and paid pilots early |
| Over-expansion | Maintenance burden | Bengaluru first; expand only after validation |

## Go/no-go gates
Proceed to a paid pilot when there is a reliable verified-event workflow, auditable source rights, evidence-backed critical fields, at least one usable observation/partner path for each demand product and credible customer commitments. Pause forecasting if ground truth is unavailable. Do not scale to another city until Bengaluru source operations, customer use and unit economics are demonstrated.
