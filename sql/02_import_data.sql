-- CREATING TABLE
/*
CREATE TABLE indicadores_financeiros (
    id INT AUTO_INCREMENT PRIMARY KEY,
    data_referencia DATE NOT NULL,
    indicador VARCHAR(30) NOT NULL,
    valor DECIMAL(18,6) NOT NULL,

    UNIQUE KEY uk_indicador_data (
        indicador,
        data_referencia
    )
);
*/

-- VALIDATE IMPORTED DATA
SELECT
    indicador,
    COUNT(*) AS quantidade_registros,
    MIN(data_referencia) AS primeira_data,
    MAX(data_referencia) AS ultima_data
FROM indicadores_financeiros
GROUP BY indicador;

-- LAST VALUE AVAILABLE
WITH ultimos AS (
    SELECT
        indicador,
        data_referencia,
        valor,
        ROW_NUMBER() OVER (
            PARTITION BY indicador
            ORDER BY data_referencia DESC
        ) AS rn
    FROM indicadores_financeiros
)

SELECT
    indicador,
    data_referencia,
    valor
FROM ultimos
WHERE rn = 1;
