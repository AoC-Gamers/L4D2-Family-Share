CREATE TABLE IF NOT EXISTS l4d2_familyshare (
	id INTEGER PRIMARY KEY AUTOINCREMENT,
	borrower_name VARCHAR(128) NOT NULL,
	borrower_accountid BIGINT NOT NULL,
	borrower_steamid64 VARCHAR(32) NULL,
	owner_name VARCHAR(128) NOT NULL DEFAULT 'Unknown Owner',
	owner_accountid BIGINT NOT NULL DEFAULT 0,
	owner_steamid64 VARCHAR(32) NULL,
	allowed SMALLINT NOT NULL DEFAULT 0,
	enforced SMALLINT NOT NULL DEFAULT 0,
	created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX IF NOT EXISTS idx_l4d2_familyshare_borrower_accountid ON l4d2_familyshare (borrower_accountid);
CREATE INDEX IF NOT EXISTS idx_l4d2_familyshare_owner_accountid ON l4d2_familyshare (owner_accountid);
CREATE INDEX IF NOT EXISTS idx_l4d2_familyshare_owner_steamid64 ON l4d2_familyshare (owner_steamid64);
