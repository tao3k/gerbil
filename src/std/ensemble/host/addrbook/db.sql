-- Address book schema version 1. Dynamic is 0, static is 1.
CREATE TABLE book_policy (
  singleton INTEGER PRIMARY KEY CHECK (singleton = 1),
  maximum_lifetime INTEGER NOT NULL CHECK (typeof(maximum_lifetime) = 'integer' AND maximum_lifetime > 0),
  reclamation_floor INTEGER NOT NULL CHECK (typeof(reclamation_floor) = 'integer' AND reclamation_floor >= 0)
);
CREATE TABLE registrations (
  host TEXT NOT NULL CHECK (typeof(host) = 'text'),
  kind INTEGER NOT NULL CHECK (kind IN (0, 1)),
  issued_at INTEGER,
  expire INTEGER,
  retain_until INTEGER,
  PRIMARY KEY (host, kind),
  CHECK ((kind = 1 AND issued_at IS NULL AND expire IS NULL AND retain_until IS NULL)
      OR (kind = 0 AND issued_at IS NOT NULL AND expire IS NOT NULL AND retain_until IS NOT NULL
          AND typeof(issued_at) = 'integer' AND typeof(expire) = 'integer'
          AND typeof(retain_until) = 'integer' AND issued_at >= 0
          AND issued_at < expire AND expire <= retain_until))
);
CREATE TABLE registration_addresses (
  host TEXT NOT NULL,
  kind INTEGER NOT NULL,
  position INTEGER NOT NULL CHECK (typeof(position) = 'integer' AND position >= 0),
  address BLOB NOT NULL CHECK (typeof(address) = 'blob'),
  PRIMARY KEY (host, kind, position),
  FOREIGN KEY (host, kind) REFERENCES registrations(host, kind) ON DELETE CASCADE
);
CREATE TABLE registration_aliases (
  host TEXT NOT NULL,
  kind INTEGER NOT NULL,
  alias TEXT NOT NULL CHECK (typeof(alias) = 'text'),
  PRIMARY KEY (host, kind, alias),
  FOREIGN KEY (host, kind) REFERENCES registrations(host, kind) ON DELETE CASCADE
);
CREATE INDEX registration_alias_lookup ON registration_aliases(alias, host, kind);
CREATE INDEX registration_retention ON registrations(kind, retain_until);
