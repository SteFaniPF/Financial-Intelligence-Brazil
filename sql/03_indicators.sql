-- MOUNTH VALIDATION
SELECT
    indicador,
    data_referencia,
    valor,

    LAG(valor) OVER (
        PARTITION BY indicador
        ORDER BY data_referencia
    ) AS valor_anterior

FROM indicadores_financeiros;

-- % VARIATION

WITH historico AS (
    SELECT
        indicador,
        data_referencia,
        valor,

        LAG(valor) OVER (
            PARTITION BY indicador
            ORDER BY data_referencia
        ) AS anterior

    FROM indicadores_financeiros
)

SELECT
    indicador,
    data_referencia,
    valor,

    ROUND(
        (valor - anterior)
        / NULLIF(anterior, 0) * 100,
        2
    ) AS variacao_percentual

FROM historico;