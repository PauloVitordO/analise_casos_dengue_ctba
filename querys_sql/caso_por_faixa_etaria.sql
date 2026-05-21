/* nessa consulta opto por criar algumas metricas interessantes para analise,
 dividi o total de casos em faixas etaria:
-infancia: 0 a 11 anos
-adolecentes: 12 a 17 anos
-jovens: 17 a 30 anos 
- adultos: 31 a 59 anos
-idosos: 60 ou mais
*/

SELECT 
    case /* utilisei uma corrente de para percorrer os dados de cada linha da coluna "idade" separando por faixas etarias*/
		when idade <=11 then "Criança"
        when idade between 12 and 17 then "Adolecentes"
        when idade between 18 and 30 then "Jovens"
        when idade between 31 and 59 then "Adultos"
        else "Idoso"
        end as Faixa_etaria,
        count(*) as Total,-- aqui faço com que o total seja contado
        round(count(*) * 100.0/(select count(*) from dengue.caso_dengue),2) as Porcentagem -- nessa linha faço um calculo simples para a porcentagem do total separados por faixa etaria
        
	from dengue.caso_dengue
    group by Faixa_etaria -- agrupo por faixa etaria que foram instaciadas em case
    order by Total DESC; -- ordeno do maior para o menor