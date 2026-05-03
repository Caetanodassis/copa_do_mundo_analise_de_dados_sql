SELECT * FROM world_cup_matches;

-- quantas partidas
SELECT COUNT(*) AS quantidade_partidas
FROM world_cup_matches
;

-- partidas por ano
SELECT 
	Year,
	COUNT(*) AS quantidade_partidas_por_ano
FROM 
	world_cup_matches	
GROUP BY
	Year
;
	
-- paises distintos
SELECT DISTINCT time
FROM(
	SELECT "Home Team" AS time FROM world_cup_matches
	UNION
	SELECT "Home Away" AS time FROM world_cup_matches
)
;

-- contagem de paises distintos que participaram na copa
SELECT COUNT(DISTINCT time) AS Total_Paises
FROM(
	SELECT "Home Team" AS time FROM world_cup_matches
	UNION
	SELECT "Home Away" AS time FROM world_cup_matches
)
;

-- contagem de paises distintos que participaram na copa por ano
SELECT Year, COUNT(DISTINCT time) AS Total_Paises
FROM(
	SELECT Year, "Home Team" AS time FROM world_cup_matches
	UNION
	SELECT Year, "Home Away" AS time FROM world_cup_matches
)
GROUP BY 
	Year
;

-- contagem de jogos que foram para prorrogação sem terminar em penalti
SELECT 
	"Year",
	COUNT(*) AS quantidade_de_prorrogacao_por_ano
FROM
	world_cup_matches
WHERE 
	"Win Conditions" = "Extra time"
GROUP BY 
	"Year" 
;

-- contagem de jogos que terminaram em penaltis
SELECT
	"Year",
	COUNT(*) AS quantidade_de_jogos_terminaram_penaltis
FROM
	world_cup_matches
WHERE 
	"Win Conditions" LIKE "%penalties%"
GROUP BY 
	"Year" 
;

-- ano e pais sede
SELECT 
	Year,
	"Home Team"
FROM 
	world_cup_matches
WHERE 
	"Host Team" = 'TRUE'
GROUP BY
	"Year"
;