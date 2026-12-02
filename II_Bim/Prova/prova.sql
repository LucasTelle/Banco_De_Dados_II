USE education_analytics;

-- ---------------------------------------------------------------------
-- KPI 1 | Taxa de aprovação (%)
-- Mede a eficácia do ensino.
-- ---------------------------------------------------------------------
SELECT
    'KPI 1 - Taxa de aprovação' AS kpi,
    COUNT(
        CASE
            WHEN status = 'Aprovado' THEN 1
        END
    ) AS aprovados,
    COUNT(
        CASE
            WHEN status IN ('Aprovado', 'Reprovado') THEN 1
        END
    ) AS concluidos,
    ROUND(
        100.0 * COUNT(
            CASE
                WHEN status = 'Aprovado' THEN 1
            END
        ) / COUNT(
            CASE
                WHEN status IN ('Aprovado', 'Reprovado') THEN 1
            END
        ),
        2
    ) AS taxa_aprovacao_pct
FROM matriculas;

-- ---------------------------------------------------------------------
-- KPI 2 | Taxa de evasão (%)
-- Merde a perda de alunos (risco de receita e retenção).
-- ---------------------------------------------------------------------
SELECT
    'KPI 2 - Taxa de evasão' AS kpi,
    COUNT(
        CASE
            WHEN status = 'Evadido' THEN 1
        END
    ) AS evadidos,
    COUNT(*) AS total_matriculas,
    ROUND(
        100.0 * COUNT(
            CASE
                WHEN status = 'Evadido' THEN 1
            END
        ) / COUNT(*),
        2
    ) AS taxa_evasao_pct
FROM matriculas;

-- ---------------------------------------------------------------------
-- KPI 3 | Média de notas finais
-- Avalia o nível de desempenho acadêmico.
-- ---------------------------------------------------------------------
SELECT
    'KPI 3 - Média de notas finais' AS kpi,
    COUNT(nota_final) AS matriculas_com_nota,
    ROUND(AVG(nota_final), 2) AS media_nota_final
FROM matriculas;

-- ---------------------------------------------------------------------
-- KPI 4 | Frequência média (%)
-- Indicador antecipado de risco de reprovação e evasão.
-- ---------------------------------------------------------------------
SELECT
    'KPI 4 - Frequência média' AS kpi,
    COUNT(frequencia_percentual) AS matriculas_com_frequencia,
    ROUND(AVG(frequencia_percentual), 2) AS frequencia_media_pct
FROM matriculas;

-- ---------------------------------------------------------------------
-- KPI 5 | Impacto financeiro das bolsas (%)
-- Mede quanto da receita bruta potencial é concedido em descontos (bolsas).
-- ---------------------------------------------------------------------
SELECT
    'KPI 5 - Impacto financeiro das bolsas' AS kpi,
    ROUND(SUM(c.mensalidade), 2) AS receita_bruta,
    ROUND(
        SUM(
            c.mensalidade * m.bolsa_percentual / 100
        ),
        2
    ) AS valor_bolsas,
    ROUND(
        100.0 * SUM(
            c.mensalidade * m.bolsa_percentual / 100
        ) / SUM(c.mensalidade),
        2
    ) AS impacto_bolsas_pct
FROM matriculas m
    INNER JOIN cursos c ON c.id = m.curso_id;