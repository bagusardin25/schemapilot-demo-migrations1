-- 0002: indexes for the tenant dashboard
CREATE INDEX idx_ev_ws ON telemetry_events (workspace_id);
CREATE INDEX idx_ev_type ON telemetry_events (event_type);
CREATE INDEX idx_ev_created ON telemetry_events (created_at);
CREATE INDEX idx_ev_payload ON telemetry_events USING GIN (payload);
