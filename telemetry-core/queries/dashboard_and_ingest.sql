-- [READ Q1] Tenant 7-Day Error Spike Dashboard (Non-Sargable + Subquery)
SELECT e.event_type,
       COUNT(*) AS total_events,
       AVG(e.latency_ms) AS avg_latency,
       (SELECT MAX(e2.latency_ms)
        FROM telemetry_events e2
        WHERE e2.workspace_id = e.workspace_id
          AND e2.event_type = e.event_type) AS peak_latency
FROM telemetry_events e
WHERE e.workspace_id = '11111111-1111-1111-1111-111111111111'
  AND DATE(e.created_at) >= CURRENT_DATE - INTERVAL '7 days'
GROUP BY e.workspace_id, e.event_type;

-- [WRITE W1] High-Throughput SDK Telemetry Ingest
INSERT INTO telemetry_events (workspace_id, event_type, latency_ms, payload)
VALUES ('11111111-1111-1111-1111-111111111111', 'api.request', 42, '{"region":"sgp1"}');
