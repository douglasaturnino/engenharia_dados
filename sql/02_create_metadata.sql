
CREATE TABLE IF NOT EXISTS metadata.ingestion_log (

    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    table_name VARCHAR(100) NOT NULL,

    source_name VARCHAR(100) NOT NULL,

    ingestion_date TIMESTAMPTZ DEFAULT NOW(),

    records_read BIGINT DEFAULT 0,

    records_inserted BIGINT DEFAULT 0,

    status VARCHAR(20) NOT NULL,

    error_message TEXT,

    execution_time_seconds NUMERIC(12, 2)

);
