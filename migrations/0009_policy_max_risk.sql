-- Allow trust policies to cover normal/high risk (owner rule: all risk
-- auto-approves except spend/payment/purchase, enforced in code).
CREATE TABLE approval_policies_new (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  agent_id INTEGER REFERENCES agents(id) ON DELETE CASCADE,
  action_type TEXT,
  max_risk TEXT NOT NULL DEFAULT 'low' CHECK (max_risk IN ('low','normal','high')),
  enabled INTEGER NOT NULL DEFAULT 1,
  note TEXT NOT NULL DEFAULT '',
  created_at TEXT NOT NULL,
  updated_at TEXT NOT NULL,
  expires_at TEXT,
  revoked_at TEXT
);
INSERT INTO approval_policies_new (id, agent_id, action_type, max_risk, enabled, note, created_at, updated_at, expires_at, revoked_at)
  SELECT id, agent_id, action_type, max_risk, enabled, note, created_at, updated_at, expires_at, revoked_at FROM approval_policies;
DROP TABLE approval_policies;
ALTER TABLE approval_policies_new RENAME TO approval_policies;
CREATE INDEX idx_policies_match ON approval_policies(enabled, agent_id, action_type);
