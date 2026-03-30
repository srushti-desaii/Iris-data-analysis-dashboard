-- Create iris table
CREATE TABLE iris (
    sepal_length FLOAT,
    sepal_width FLOAT,
    petal_length FLOAT,
    petal_width FLOAT,
    species TEXT
);

-- View first 5 rows 
SELECT * FROM iris LIMIT 5;

-- count rows
SELECT COUNT(*) FROM iris;

-- see unique species
SELECT DISTINCT species FROM iris;

-- only setosa flowers
SELECT * FROM iris
WHERE species = 'setosa';

-- flowers with large petal length
SELECT * FROM iris
WHERE petal_length > 5;

-- get the range for data 
SELECT 
    MIN(sepal_length) AS min_sepal_length,
    MAX(sepal_length) AS max_sepal_length,
    MIN(sepal_width) AS min_sepal_width,
    MAX(sepal_width) AS max_sepal_width,
    MIN(petal_length) AS min_petal_length,
    MAX(petal_length) AS max_petal_length,
    MIN(petal_width) AS min_petal_width,
    MAX(petal_width) AS max_petal_width
FROM iris;

-- get average 
SELECT 
    AVG(sepal_length) AS avg_sepal_length,
    AVG(sepal_width) AS avg_sepal_width,
    AVG(petal_length) AS avg_petal_length,
    AVG(petal_width) AS avg_petal_width
FROM iris;

-- get average by category 
SELECT 
    species,
    AVG(sepal_length) AS avg_sepal_length,
    AVG(sepal_width) AS avg_sepal_width,
    AVG(petal_length) AS avg_petal_length,
    AVG(petal_width) AS avg_petal_width
FROM iris
GROUP BY species;


-- Creating a transformed dataset 
-- that categorizes petal length into 
-- discrete groups (Small, Medium, Large)
CREATE TABLE iris_analysis_table AS
SELECT *,
CASE 
    WHEN petal_length < 2 THEN 'Small'
    WHEN petal_length < 5 THEN 'Medium'
    ELSE 'Large'
END AS petal_size
FROM iris;

-- Creating final summary table 
CREATE TABLE iris_results AS
SELECT 
    species,
    COUNT(*) AS total_count,

    -- Averages
    AVG(sepal_length) AS avg_sepal_length,
    AVG(sepal_width) AS avg_sepal_width,
    AVG(petal_length) AS avg_petal_length,
    AVG(petal_width) AS avg_petal_width,

    -- Min values
    MIN(sepal_length) AS min_sepal_length,
    MIN(sepal_width) AS min_sepal_width,
    MIN(petal_length) AS min_petal_length,
    MIN(petal_width) AS min_petal_width,

    -- Max values
    MAX(sepal_length) AS max_sepal_length,
    MAX(sepal_width) AS max_sepal_width,
    MAX(petal_length) AS max_petal_length,
    MAX(petal_width) AS max_petal_width

FROM iris
GROUP BY species;

-- View the result 
SELECT * FROM iris_results;