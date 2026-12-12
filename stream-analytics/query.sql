
-- Output 1: Store aggregated data in Cosmos DB

SELECT
    location,
    System.Timestamp() AS windowEnd,

    AVG(iceThicknessCm) AS avgIceThickness,
    MIN(iceThicknessCm) AS minIceThickness,
    MAX(iceThicknessCm) AS maxIceThickness,

    AVG(surfaceTemperatureC) AS avgSurfaceTemperature,
    MIN(surfaceTemperatureC) AS minSurfaceTemperature,
    MAX(surfaceTemperatureC) AS maxSurfaceTemperature,

    MAX(snowAccumulationCm) AS maxSnowAccumulation,
    AVG(externalTemperatureC) AS avgExternalTemperature,

    COUNT(*) AS readingCount,

    CASE
        WHEN AVG(iceThicknessCm) >= 30
         AND AVG(surfaceTemperatureC) <= -2
            THEN 'Safe'

        WHEN AVG(iceThicknessCm) >= 25
         AND AVG(surfaceTemperatureC) <= 0
            THEN 'Caution'

        ELSE 'Unsafe'
    END AS safetyStatus,

    CONCAT(
        location, '-',
        CAST(DATEDIFF(minute, '1970-01-01T00:00:00Z',
        System.Timestamp()) AS nvarchar(max))
    ) AS id

INTO CosmosOutput
FROM CanalInput
GROUP BY
    location,
    TumblingWindow(minute, 5);


-- Output 2: Archive the same aggregations in Blob Storage

SELECT
    location,
    System.Timestamp() AS windowEnd,

    AVG(iceThicknessCm) AS avgIceThickness,
    MIN(iceThicknessCm) AS minIceThickness,
    MAX(iceThicknessCm) AS maxIceThickness,

    AVG(surfaceTemperatureC) AS avgSurfaceTemperature,
    MIN(surfaceTemperatureC) AS minSurfaceTemperature,
    MAX(surfaceTemperatureC) AS maxSurfaceTemperature,

    MAX(snowAccumulationCm) AS maxSnowAccumulation,
    AVG(externalTemperatureC) AS avgExternalTemperature,

    COUNT(*) AS readingCount,

    CASE
        WHEN AVG(iceThicknessCm) >= 30
         AND AVG(surfaceTemperatureC) <= -2
            THEN 'Safe'

        WHEN AVG(iceThicknessCm) >= 25
         AND AVG(surfaceTemperatureC) <= 0
            THEN 'Caution'

        ELSE 'Unsafe'
    END AS safetyStatus

INTO BlobOutput
FROM CanalInput
GROUP BY
    location,
    TumblingWindow(minute, 5);
