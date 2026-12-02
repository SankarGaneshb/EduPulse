-- EduPulse initial PostgreSQL/PostGIS schema (MVP foundation)
CREATE EXTENSION IF NOT EXISTS postgis;
CREATE EXTENSION IF NOT EXISTS pgcrypto;

CREATE TABLE source_registry (
  source_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  source_name TEXT NOT NULL,
  source_url TEXT NOT NULL,
  source_owner TEXT,
  source_type TEXT NOT NULL,
  data_category TEXT NOT NULL,
  authority_tier SMALLINT CHECK (authority_tier BETWEEN 1 AND 3),
  access_method TEXT,
  terms_status TEXT NOT NULL DEFAULT 'not_reviewed',
  licence_notes TEXT,
  archiving_allowed BOOLEAN,
  redistribution_allowed BOOLEAN,
  collection_frequency TEXT,
  last_successful_fetch TIMESTAMPTZ,
  last_verified_at TIMESTAMPTZ,
  health_status TEXT NOT NULL DEFAULT 'not_tested',
  parser_version TEXT,
  active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE source_fetch (
  fetch_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  source_id UUID NOT NULL REFERENCES source_registry(source_id),
  requested_url TEXT NOT NULL,
  fetched_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  http_status INTEGER,
  content_type TEXT,
  content_hash TEXT,
  storage_uri TEXT,
  parser_version TEXT,
  fetch_status TEXT NOT NULL,
  error_message TEXT,
  CHECK (fetch_status IN ('success','failed','blocked','skipped'))
);
CREATE INDEX source_fetch_source_time_idx ON source_fetch(source_id, fetched_at DESC);

CREATE TABLE evidence_document (
  evidence_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  source_id UUID NOT NULL REFERENCES source_registry(source_id),
  fetch_id UUID REFERENCES source_fetch(fetch_id),
  canonical_url TEXT NOT NULL,
  document_title TEXT,
  published_at TIMESTAMPTZ,
  retrieved_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  content_hash TEXT,
  storage_uri TEXT,
  retention_basis TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE institution (
  institution_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  official_name TEXT NOT NULL,
  common_name TEXT,
  institution_type TEXT NOT NULL,
  official_website TEXT,
  aishe_code TEXT,
  affiliation_or_parent TEXT,
  identity_status TEXT NOT NULL DEFAULT 'unverified',
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE UNIQUE INDEX institution_aishe_code_uq ON institution(aishe_code) WHERE aishe_code IS NOT NULL;

CREATE TABLE institution_alias (
  alias_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  institution_id UUID NOT NULL REFERENCES institution(institution_id) ON DELETE CASCADE,
  alias TEXT NOT NULL,
  source_evidence_id UUID REFERENCES evidence_document(evidence_id),
  UNIQUE(institution_id, alias)
);

CREATE TABLE campus (
  campus_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  institution_id UUID NOT NULL REFERENCES institution(institution_id),
  campus_name TEXT NOT NULL,
  address TEXT,
  locality TEXT,
  city TEXT NOT NULL DEFAULT 'Bengaluru',
  state TEXT NOT NULL DEFAULT 'Karnataka',
  country TEXT NOT NULL DEFAULT 'India',
  location GEOGRAPHY(POINT, 4326),
  boundary GEOMETRY(MULTIPOLYGON, 4326),
  location_status TEXT NOT NULL DEFAULT 'unverified',
  location_evidence_id UUID REFERENCES evidence_document(evidence_id),
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX campus_location_gix ON campus USING GIST(location);

CREATE TABLE event_venue (
  venue_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  campus_id UUID REFERENCES campus(campus_id),
  venue_name TEXT NOT NULL,
  venue_type TEXT,
  address TEXT,
  locality TEXT,
  location GEOGRAPHY(POINT, 4326),
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX event_venue_location_gix ON event_venue USING GIST(location);

CREATE TABLE event (
  event_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  canonical_title TEXT NOT NULL,
  event_category TEXT NOT NULL,
  event_subcategory TEXT,
  recurring_key TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE event_edition (
  edition_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  event_id UUID NOT NULL REFERENCES event(event_id),
  host_institution_id UUID REFERENCES institution(institution_id),
  campus_id UUID REFERENCES campus(campus_id),
  venue_id UUID REFERENCES event_venue(venue_id),
  title TEXT NOT NULL,
  organiser TEXT,
  starts_at TIMESTAMPTZ,
  ends_at TIMESTAMPTZ,
  local_start_date DATE,
  local_end_date DATE,
  timezone TEXT NOT NULL DEFAULT 'Asia/Kolkata',
  all_day BOOLEAN NOT NULL DEFAULT FALSE,
  status TEXT NOT NULL DEFAULT 'discovered',
  verification_status TEXT NOT NULL DEFAULT 'pending_review',
  attendance_expected INTEGER CHECK (attendance_expected IS NULL OR attendance_expected >= 0),
  attendance_basis TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  CHECK (ends_at IS NULL OR starts_at IS NULL OR ends_at >= starts_at),
  CHECK (status IN ('scheduled','changed','cancelled','completed','postponed','unknown')),
  CHECK (verification_status IN ('discovered','pending_review','verified','disputed'))
);
CREATE INDEX event_edition_dates_idx ON event_edition(local_start_date, local_end_date);
CREATE INDEX event_edition_campus_idx ON event_edition(campus_id);

CREATE TABLE event_source_link (
  event_source_link_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  edition_id UUID NOT NULL REFERENCES event_edition(edition_id) ON DELETE CASCADE,
  evidence_id UUID NOT NULL REFERENCES evidence_document(evidence_id),
  claim_type TEXT NOT NULL,
  field_name TEXT,
  claim_value TEXT,
  verification_status TEXT NOT NULL DEFAULT 'unreviewed',
  reviewer_note TEXT,
  verified_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE event_revision (
  revision_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  edition_id UUID NOT NULL REFERENCES event_edition(edition_id),
  revision_number INTEGER NOT NULL,
  changed_fields JSONB NOT NULL,
  evidence_id UUID REFERENCES evidence_document(evidence_id),
  change_reason TEXT,
  changed_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  changed_by TEXT,
  UNIQUE(edition_id, revision_number)
);

CREATE TABLE event_participation (
  participation_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  edition_id UUID NOT NULL REFERENCES event_edition(edition_id) ON DELETE CASCADE,
  institution_id UUID REFERENCES institution(institution_id),
  participant_type TEXT,
  notes TEXT
);

CREATE TABLE event_attendance_signal (
  attendance_signal_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  edition_id UUID NOT NULL REFERENCES event_edition(edition_id) ON DELETE CASCADE,
  measure_type TEXT NOT NULL,
  person_count INTEGER CHECK (person_count IS NULL OR person_count >= 0),
  basis TEXT NOT NULL,
  observed_at TIMESTAMPTZ,
  evidence_id UUID REFERENCES evidence_document(evidence_id),
  confidence TEXT,
  notes TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE road_corridor (
  corridor_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  corridor_name TEXT NOT NULL,
  locality TEXT,
  geometry GEOMETRY(MULTILINESTRING, 4326),
  source_evidence_id UUID REFERENCES evidence_document(evidence_id),
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX road_corridor_geom_gix ON road_corridor USING GIST(geometry);

CREATE TABLE transport_access_point (
  access_point_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  campus_id UUID REFERENCES campus(campus_id),
  access_type TEXT NOT NULL,
  access_name TEXT NOT NULL,
  location GEOGRAPHY(POINT, 4326),
  source_evidence_id UUID REFERENCES evidence_document(evidence_id)
);
CREATE INDEX transport_access_location_gix ON transport_access_point USING GIST(location);

CREATE TABLE traffic_observation (
  traffic_observation_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  corridor_id UUID REFERENCES road_corridor(corridor_id),
  observed_at TIMESTAMPTZ NOT NULL,
  metric_name TEXT NOT NULL,
  metric_value NUMERIC NOT NULL,
  unit TEXT NOT NULL,
  observation_source TEXT NOT NULL,
  evidence_id UUID REFERENCES evidence_document(evidence_id),
  is_baseline BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE event_traffic_impact (
  impact_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  edition_id UUID NOT NULL REFERENCES event_edition(edition_id),
  corridor_id UUID REFERENCES road_corridor(corridor_id),
  window_start TIMESTAMPTZ,
  window_end TIMESTAMPTZ,
  risk_level TEXT,
  estimated_uplift_low NUMERIC,
  estimated_uplift_central NUMERIC,
  estimated_uplift_high NUMERIC,
  unit TEXT,
  method TEXT NOT NULL,
  confidence TEXT,
  forecast_run_id UUID,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE mobility_observation (
  mobility_observation_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  edition_id UUID REFERENCES event_edition(edition_id),
  observed_at TIMESTAMPTZ NOT NULL,
  zone_name TEXT,
  transport_mode TEXT NOT NULL,
  measure_name TEXT NOT NULL,
  measure_value NUMERIC NOT NULL,
  unit TEXT NOT NULL,
  source_name TEXT NOT NULL,
  aggregation_level TEXT NOT NULL,
  evidence_id UUID REFERENCES evidence_document(evidence_id)
);

CREATE TABLE accommodation_partner (
  partner_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  partner_name TEXT NOT NULL,
  partner_type TEXT NOT NULL,
  agreement_status TEXT NOT NULL DEFAULT 'not_started',
  data_sharing_notes TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE accommodation_observation (
  accommodation_observation_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  partner_id UUID NOT NULL REFERENCES accommodation_partner(partner_id),
  observed_on DATE NOT NULL,
  locality TEXT,
  inventory_rooms INTEGER,
  occupied_rooms INTEGER,
  bookings INTEGER,
  measure_basis TEXT NOT NULL,
  evidence_id UUID REFERENCES evidence_document(evidence_id),
  CHECK (inventory_rooms IS NULL OR inventory_rooms >= 0),
  CHECK (occupied_rooms IS NULL OR occupied_rooms >= 0),
  CHECK (bookings IS NULL OR bookings >= 0)
);

CREATE TABLE forecast_run (
  forecast_run_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  run_type TEXT NOT NULL,
  model_name TEXT NOT NULL,
  model_version TEXT NOT NULL,
  input_snapshot JSONB NOT NULL,
  assumptions JSONB NOT NULL,
  status TEXT NOT NULL,
  generated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE forecast_metric (
  forecast_metric_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  forecast_run_id UUID NOT NULL REFERENCES forecast_run(forecast_run_id) ON DELETE CASCADE,
  edition_id UUID REFERENCES event_edition(edition_id),
  metric_name TEXT NOT NULL,
  geography TEXT,
  window_start TIMESTAMPTZ,
  window_end TIMESTAMPTZ,
  lower_value NUMERIC,
  central_value NUMERIC,
  upper_value NUMERIC,
  unit TEXT NOT NULL,
  confidence TEXT,
  status TEXT NOT NULL,
  CHECK (lower_value IS NULL OR central_value IS NULL OR lower_value <= central_value),
  CHECK (upper_value IS NULL OR central_value IS NULL OR upper_value >= central_value)
);

CREATE TABLE data_quality_issue (
  issue_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  entity_type TEXT NOT NULL,
  entity_id UUID,
  issue_type TEXT NOT NULL,
  severity TEXT NOT NULL,
  description TEXT NOT NULL,
  status TEXT NOT NULL DEFAULT 'open',
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  resolved_at TIMESTAMPTZ
);
