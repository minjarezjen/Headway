DROP TABLE IF EXISTS pg_temp.test_stops;
DROP TABLE IF EXISTS pg_temp.test_routes;
DROP TABLE IF EXISTS pg_temp.test_agencies;

CREATE TEMP TABLE test_agencies (
    agency_id INTEGER PRIMARY KEY,
    agency_name VARCHAR(100) NOT NULL
);

CREATE TEMP TABLE test_routes (
    route_id INTEGER PRIMARY KEY,
    agency_id INTEGER NOT NULL,
    route_name VARCHAR(100) NOT NULL,
    FOREIGN KEY (agency_id)
        REFERENCES test_agencies(agency_id)
);

CREATE TEMP TABLE test_stops (
    stop_id INTEGER PRIMARY KEY,
    route_id INTEGER NOT NULL,
    stop_name VARCHAR(100) NOT NULL,
    FOREIGN KEY (route_id)
        REFERENCES test_routes(route_id)
);