

SELECT 'stops' AS table_name, COUNT(*) AS records FROM stops
UNION ALL
SELECT 'routes', COUNT(*) FROM routes
UNION ALL
SELECT 'trips', COUNT(*) FROM trips
UNION ALL
SELECT 'stop_times', COUNT(*) FROM stop_times
UNION ALL
SELECT 'calendar_dates', COUNT(*) FROM calendar_dates
UNION ALL
SELECT 'tracts', COUNT(*) FROM tracts
UNION ALL
SELECT 'tract_centroids', COUNT(*) FROM tract_centroids
UNION ALL
SELECT 'demographics', COUNT(*) FROM demographics
UNION ALL
SELECT 'accessibility_features', COUNT(*) FROM accessibility_features
UNION ALL
SELECT 'cluster_results', COUNT(*) FROM cluster_results;



SELECT COUNT(*) AS unmatched_stop_times
FROM stop_times st
LEFT JOIN stops s
    ON st.stop_id = s.stop_id
    AND st.feed = s.feed
WHERE s.stop_id IS NULL;


SELECT
    COUNT(*) - COUNT(DISTINCT (stop_id, feed))
        AS duplicate_stops
FROM stops;


SELECT
    t."GEOID",
    t.geometry,
    d.total_pop,
    d.pct_65plus,
    d.pct_disability,
    d.pct_no_vehicle,
    d.low_pop
FROM tracts t
JOIN demographics d
    ON t."GEOID" = d."GEOID";


SELECT
    c."GEOID",

    MIN(ST_Distance(
        c.geometry::geography,
        s.geom::geography
    )) FILTER (
        WHERE s.feed = 'bus'
    ) AS nearest_bus_m,

    MIN(ST_Distance(
        c.geometry::geography,
        s.geom::geography
    )) FILTER (
        WHERE s.feed = 'rail'
    ) AS nearest_rail_m

FROM tract_centroids c
CROSS JOIN stops s
GROUP BY c."GEOID"
ORDER BY c."GEOID";


SELECT
    c."GEOID",

    COUNT(s.stop_id) FILTER (
        WHERE ST_DWithin(
            c.geometry::geography,
            s.geom::geography,
            400
        )
    ) AS total_stops_400m,

    COUNT(s.stop_id) AS total_stops_800m

FROM tract_centroids c
LEFT JOIN stops s
    ON ST_DWithin(
        c.geometry::geography,
        s.geom::geography,
        800
    )
GROUP BY c."GEOID"
ORDER BY c."GEOID";

SELECT
    t.feed,
    COUNT(DISTINCT t.trip_id) AS active_trips
FROM trips t
JOIN calendar_dates c
    ON t.service_id = c.service_id
    AND t.feed = c.feed
WHERE c.date::text = '20261209'
    AND c.exception_type::text = '1'
GROUP BY t.feed
ORDER BY t.feed;

WITH active AS (
    SELECT DISTINCT t.trip_id, t.feed
    FROM trips t
    JOIN calendar_dates cd
        ON t.service_id = cd.service_id
        AND t.feed = cd.feed
    WHERE cd.date::text = '20261209'
        AND cd.exception_type::text = '1'
),

nearby AS (
    SELECT
        c."GEOID",
        s.stop_id,
        s.feed,
        ST_Distance(
            c.geometry::geography,
            s.geom::geography
        ) AS distance_m
    FROM tract_centroids c
    JOIN stops s
        ON ST_DWithin(
            c.geometry::geography,
            s.geom::geography,
            800
        )
),

departures AS (
    SELECT
        n."GEOID",
        n.distance_m,
        st.trip_id,
        st.feed,
        EXTRACT(EPOCH FROM
            st.departure_time::text::interval
        ) AS departure_seconds
    FROM nearby n
    JOIN stop_times st
        ON n.stop_id = st.stop_id
        AND n.feed = st.feed
    JOIN active a
        ON st.trip_id = a.trip_id
        AND st.feed = a.feed
    WHERE st.departure_time IS NOT NULL
        AND TRIM(st.departure_time::text) <> ''
)

SELECT
    c."GEOID",

    COUNT(DISTINCT (d.trip_id, d.feed)) FILTER (
        WHERE d.distance_m <= 400
        AND d.departure_seconds >= 21600
        AND d.departure_seconds < 32400
    ) / 3.0 AS peak_freq_400m,

    COUNT(DISTINCT (d.trip_id, d.feed)) FILTER (
        WHERE d.distance_m <= 400
        AND d.departure_seconds >= 32400
        AND d.departure_seconds < 54000
    ) / 6.0 AS midday_freq_400m,

    COUNT(DISTINCT (d.trip_id, d.feed)) FILTER (
        WHERE d.departure_seconds >= 21600
        AND d.departure_seconds < 32400
    ) / 3.0 AS peak_freq_800m,

    COUNT(DISTINCT (d.trip_id, d.feed)) FILTER (
        WHERE d.departure_seconds >= 32400
        AND d.departure_seconds < 54000
    ) / 6.0 AS midday_freq_800m

FROM tract_centroids c
LEFT JOIN departures d
    ON c."GEOID" = d."GEOID"
GROUP BY c."GEOID"
ORDER BY c."GEOID";

SELECT
    "GEOID",
    total_pop,
    pct_65plus,
    pct_disability,
    nearest_transit_m,
    need_score,
    availability_score,
    gap_score
FROM accessibility_features
WHERE low_pop = FALSE
ORDER BY gap_score DESC
LIMIT 10;

SELECT
    cluster,
    cluster_name,
    COUNT(*) AS tract_count,
    AVG(pct_65plus) AS avg_older_adult_share,
    AVG(pct_disability) AS avg_disability_share,
    AVG(nearest_transit_m) AS avg_transit_distance,
    AVG(need_score) AS avg_need_score,
    AVG(availability_score) AS avg_availability_score,
    AVG(gap_score) AS avg_gap_score
FROM cluster_results
GROUP BY cluster, cluster_name
ORDER BY cluster;