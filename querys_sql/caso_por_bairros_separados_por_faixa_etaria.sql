-- nessa query, fiz uma filtragem simples, separando os casos por faixa etaria por bairros
SELECT 
    bairro_de_residência,
    CASE
        WHEN idade <= 11 THEN 'Criança'
        WHEN idade BETWEEN 12 AND 17 THEN 'Adolecentes'
        WHEN idade BETWEEN 18 AND 30 THEN 'Jovens'
        WHEN idade BETWEEN 31 AND 59 THEN 'Adultos'
        ELSE 'Idoso'
    END AS Faixa_etaria,
    COUNT(*) AS Total,
    ROUND(COUNT(*) * 100.0 / (SELECT 
                    COUNT(*)
                FROM
                    dengue.caso_dengue),
            2) AS Porcentagem
FROM
    dengue.caso_dengue
GROUP BY bairro_de_residência , Faixa_etaria
ORDER BY Total DESC , bairro_de_residência; 