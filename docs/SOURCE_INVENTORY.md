# Bengaluru Source Inventory and Audit Plan

## Status and caveat
This is a candidate inventory, not an integration audit. URLs, current availability, source terms, automated access permissions, completeness and update reliability must be checked before production use. Listing a source does not imply permission to scrape or redistribute its content.

## Source tiers
- Tier 1 — Primary/official: exam authorities, colleges, universities, government and transport agencies.
- Tier 2 — Organiser-controlled: official event pages, institution-controlled club pages, organiser-owned registration pages and verified official social accounts.
- Tier 3 — Discovery only: event aggregators and community listings. Corroborate with the organiser or institution before verification.

## Examination sources
| Source | Candidate URL | Intended data | Priority |
|---|---|---|---|
| National Testing Agency | https://www.nta.gov.in/ | Public notices and schedules | P0 |
| JEE Main | https://jeemain.nta.nic.in/ | Exam schedule and public notices | P0 |
| NEET UG | https://neet.nta.nic.in/ | Schedule and public notices | P0 |
| COMEDK | https://www.comedk.org/ | UGET schedule, brochure and notices | P0 |
| JEE Advanced | https://jeeadv.ac.in/ | Public schedule and notices | P1 |
| Karnataka Examinations Authority | https://cetonline.karnataka.gov.in/kea/ | KCET schedule and notices | P1 |

Do not collect candidate-specific portal data. A city list is not an individual centre allocation.

## Bengaluru institution candidates
These are research candidates, not confirmed partners or validated recurring feeds. Confirm exact campus and event activity before adding records.
| Institution | Official site | Event types to investigate | Priority |
|---|---|---|---|
| UVCE | https://www.uvce.ac.in/ | Cultural, technical, sports | P0 |
| IISc Bengaluru | https://www.iisc.ac.in/ | Open days, academic events, exhibitions | P0 |
| RV College of Engineering | https://rvce.edu.in/ | Technical, cultural, sports | P0 |
| PES University | https://www.pes.edu/ | Fests, hackathons, academic events | P0 |
| Christ University | https://christuniversity.in/ | Cultural, technical, management | P0 |
| REVA University | https://www.reva.edu.in/ | Cultural, literary, technical | P0 |
| Ramaiah Institute of Technology | https://msrit.edu/ | Technical symposiums and campus events | P1 |
| BMS College of Engineering | https://bmsce.ac.in/ | Technical and cultural events | P1 |
| JAIN University | https://www.jainuniversity.ac.in/ | Management, cultural, sports | P1 |
| IIM Bangalore | https://www.iimb.ac.in/ | Management fests and conferences | P1 |
| IIIT Bangalore | https://www.iiitb.ac.in/ | Technical fests and conferences | P1 |
| Amrita Bengaluru | https://www.amrita.edu/campus/bengaluru/ | Cultural and technical events | P1 |

## Campus-event discovery
| Source | URL | Use | Trust treatment |
|---|---|---|---|
| Institution websites/calendars | Institution-specific | Calendars, notices, event pages | Primary if institution-controlled |
| Organiser registration pages | Event-specific | Details and registration signals | Verify ownership; registrations are not attendance |
| Official institutional social accounts | Institution-specific | Early announcements and changes | Discovery; corroborate critical fields |
| Campass | https://campass.in/fests | Cross-campus fest discovery | Secondary only; verify with organiser |

## Traffic, geography and transit
| Source | Candidate URL | Intended data | Priority | Limitation |
|---|---|---|---|---|
| Bengaluru Traffic Police | https://btp.karnataka.gov.in/ | Advisories, diversions, closures and event notices | P0 | Public site/app does not imply reusable API rights |
| BMRCL | https://english.bmrc.co.in/ | Metro stations, network and service notices | P0 | Validate format and reuse terms |
| OpenCity Bengaluru | https://data.opencity.in/ | Candidate BMTC stops/routes and city datasets | P0 | Check publisher, freshness, licence and completeness |
| Open Government Data | https://data.gov.in/ | Relevant government datasets | P1 | Check dataset-specific licence and update date |
| OpenStreetMap | https://www.openstreetmap.org/ | Road network, junctions and campus access | P1 | Comply with ODbL and attribution obligations |
| Bengaluru airport | https://www.bengaluruairport.com/ | Aggregate passenger context | P2 | Not event-specific demand |

ASTraM has been described as providing traffic and event alerts; this is a research lead only. Do not assume a public API or permission to extract/re-distribute app data. Community/unofficial transit feeds are exploratory, not authoritative timetables without validation.

## Commercial partner feeds (permission required)
| Partner | Requested data | Aggregation |
|---|---|---|
| Hotels | Rooms available/occupied, bookings by date and zone | Daily totals; no guest identity |
| PG/co-living | Bed inventory, occupancy, short-stay demand | Property/day or locality/day |
| Bus operators | Passenger counts, routes and time bands | Route/time-band totals |
| Cab/mobility operators | Pickup/drop-off counts and trip time bands | Zone/time-band aggregates |
| Colleges/organisers | Expected attendance, registrations, external participants, schedule | Event totals; no student lists |

Do not scrape booking or mobility platforms. Obtain explicit data-sharing permission and document purpose, aggregation, retention and onward use.

## Source audit fields
Record owner, official status, canonical URL, data category, authority tier, corroborating source, access method, authentication requirements, publication cadence, terms/licence, redistribution and archiving rights, last fetch, last verification, parser version, health, limitations and manual fallback. See data/templates/source_registry.csv.

## Week-one feasibility test
For each P0 source: find up to five historical examples; record canonical URLs and publication dates; inspect format and access; manually create a gold-standard extraction; test URL stability and in-place changes; review terms; test deduplication/change detection; estimate manual effort; decide automate, monitor manually, partner or exclude.

Do not automate a source until permitted use is reviewed, authority matches the claims, extraction is tested against manually checked examples, failures can be detected and a human fallback exists.
