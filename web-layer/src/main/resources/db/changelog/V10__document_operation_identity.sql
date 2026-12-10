-- rzd_id identifies the source document, not a unique operation.
-- Keep the existing non-unique idx_event_rzd_id and all saved events.
ALTER TABLE dislocation_event DROP CONSTRAINT IF EXISTS dislocation_event_rzd_id_key;

DROP INDEX IF EXISTS ux_event_wagon_op_time;

CREATE UNIQUE INDEX ux_event_wagon_op_time_station
    ON dislocation_event (wagon_number, operation_code, operation_datetime, station_code)
    WHERE operation_code IS NOT NULL AND operation_datetime IS NOT NULL
      AND station_code IS NOT NULL;

-- PostgreSQL treats NULLs as distinct in ordinary unique indexes.
CREATE UNIQUE INDEX ux_event_wagon_op_time_no_station
    ON dislocation_event (wagon_number, operation_code, operation_datetime)
    WHERE operation_code IS NOT NULL AND operation_datetime IS NOT NULL
      AND station_code IS NULL;
