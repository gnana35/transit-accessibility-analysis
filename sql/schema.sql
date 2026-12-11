CREATE EXTENSION IF NOT EXISTS postgis;


\restrict Z1dp3QwPof7VVxh7Sa8jdrvOL2xCsmGoCmYjcOjprKZaeJfNO56NSdVsdc1l0KL



SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

\

CREATE SCHEMA IF NOT EXISTS public;


COMMENT ON SCHEMA public IS 'standard public schema';


SET default_tablespace = '';

SET default_table_access_method = heap;

CREATE TABLE public.accessibility_features (
    "GEOID" text,
    total_pop double precision,
    pct_65plus double precision,
    pct_disability double precision,
    pct_no_vehicle double precision,
    low_pop boolean,
    nearest_bus_m double precision,
    nearest_rail_m double precision,
    nearest_transit_m double precision,
    bus_stops_400m bigint,
    rail_stops_400m bigint,
    bus_stops_800m bigint,
    rail_stops_800m bigint,
    total_stops_400m bigint,
    total_stops_800m bigint,
    peak_trips_400m bigint,
    midday_trips_400m bigint,
    peak_trips_800m bigint,
    midday_trips_800m bigint,
    peak_freq_400m double precision,
    midday_freq_400m double precision,
    peak_freq_800m double precision,
    midday_freq_800m double precision,
    pct_65plus_z double precision,
    pct_disability_z double precision,
    pct_no_vehicle_z double precision,
    nearest_transit_m_z double precision,
    total_stops_400m_z double precision,
    peak_freq_400m_z double precision,
    midday_freq_400m_z double precision,
    need_score double precision,
    availability_score double precision,
    gap_score double precision,
    baseline_gap_score double precision,
    availability_score_800m double precision,
    gap_score_800m double precision
);


CREATE TABLE public.calendar_dates (
    service_id text,
    date text,
    exception_type text,
    feed text
);



CREATE TABLE public.cluster_results (
    "GEOID" text,
    total_pop double precision,
    pct_65plus double precision,
    pct_disability double precision,
    pct_no_vehicle double precision,
    low_pop boolean,
    nearest_bus_m double precision,
    nearest_rail_m double precision,
    nearest_transit_m double precision,
    bus_stops_400m bigint,
    rail_stops_400m bigint,
    bus_stops_800m bigint,
    rail_stops_800m bigint,
    total_stops_400m bigint,
    total_stops_800m bigint,
    peak_trips_400m bigint,
    midday_trips_400m bigint,
    peak_trips_800m bigint,
    midday_trips_800m bigint,
    peak_freq_400m double precision,
    midday_freq_400m double precision,
    peak_freq_800m double precision,
    midday_freq_800m double precision,
    pct_65plus_z double precision,
    pct_disability_z double precision,
    pct_no_vehicle_z double precision,
    nearest_transit_m_z double precision,
    total_stops_400m_z double precision,
    peak_freq_400m_z double precision,
    midday_freq_400m_z double precision,
    need_score double precision,
    availability_score double precision,
    gap_score double precision,
    baseline_gap_score double precision,
    availability_score_800m double precision,
    gap_score_800m double precision,
    cluster integer,
    cluster_name text,
    silhouette double precision,
    reduced_cluster integer
);


CREATE TABLE public.demographics (
    "GEOID" text,
    total_pop double precision,
    pct_65plus double precision,
    pct_no_vehicle double precision,
    pct_disability double precision,
    low_pop boolean
);


CREATE TABLE public.routes (
    route_id text,
    agency_id text,
    route_short_name text,
    route_long_name text,
    route_type text,
    route_url text,
    route_color text,
    feed text
);


CREATE TABLE public.stop_times (
    trip_id text,
    arrival_time text,
    departure_time text,
    stop_id text,
    stop_sequence text,
    pickup_type text,
    drop_off_type text,
    shape_dist_traveled text,
    feed text
);

CREATE TABLE public.stops (
    stop_id text,
    stop_code text,
    stop_name text,
    stop_desc text,
    stop_lat text,
    stop_lon text,
    zone_id text,
    feed text,
    geom public.geometry(Point,4326)
);

CREATE TABLE public.tract_centroids (
    "GEOID" text,
    "POPULATION" text,
    geometry public.geometry(Point,4326)
);


CREATE TABLE public.tracts (
    "GEOID" text,
    geometry public.geometry(Polygon,4326)
);


CREATE TABLE public.trips (
    route_id text,
    service_id text,
    trip_id text,
    trip_headsign text,
    direction_id text,
    block_id text,
    shape_id text,
    feed text
);


CREATE INDEX idx_tract_centroids_geometry ON public.tract_centroids USING gist (geometry);


CREATE INDEX idx_tracts_geometry ON public.tracts USING gist (geometry);



CREATE INDEX stop_times_stop_id_feed_idx ON public.stop_times USING btree (stop_id, feed);


CREATE INDEX stop_times_trip_id_feed_idx ON public.stop_times USING btree (trip_id, feed);


CREATE INDEX stops_geom_idx ON public.stops USING gist (geom);


CREATE INDEX trips_trip_id_feed_idx ON public.trips USING btree (trip_id, feed);



\unrestrict Z1dp3QwPof7VVxh7Sa8jdrvOL2xCsmGoCmYjcOjprKZaeJfNO56NSdVsdc1l0KL

