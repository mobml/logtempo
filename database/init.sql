CREATE EXTENSION IF NOT EXISTS "pgcrypto";
CREATE TYPE api_status AS ENUM ('up', 'down', 'slow');

CREATE TABLE monitored_services (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name TEXT NOT NULL,
    url TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS logs (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    service_id UUID REFERENCES monitored_services(id) ON DELETE CASCADE,
    status api_status NOT NULL,
    response_time_ms INTEGER,
    checked_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
