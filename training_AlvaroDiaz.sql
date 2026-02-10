-- Ejercicio 1
select nombre, fecha_inicio, fecha_fin, n.nombre_pais from competicion c
        JOIN nacionalidad n ON c.codpais = n.codpais 
        WHERE c.codpais LIKE 'USA';

-- Ejercicio 2
select e.id as evento, d.nombre as disciplina, c.nombre from eventos e
        JOIN competicion c ON e.id_competicion = c.id
        JOIN disciplinas d ON e.id_disciplina = d.id
        WHERE c.nombre LIKE 'Mundial de Atletismo 2023';

-- Ejercicio 3
select n.nombre_pais as Nombre, n.codpais as Código, COUNT(*) AS Cantidad_Atletas 
        from nacionalidad n
        JOIN atletas a ON n.codpais = a.pais
        GROUP BY a.pais HAVING COUNT(*) >= 2;

-- Ejercicio 4
select e.id, d.nombre, MIN(r.resultado) as mejor_tiempo, MAX(r.resultado) as peor_tiempo from eventos e
        JOIN resultados r ON e.id = r.id_evento
        JOIN disciplinas d ON e.id_disciplina = d.id
        WHERE e.fecha LIKE '%2023%'
        GROUP BY e.id;

-- Ejercicio 5
select DISTINCT CONCAT(a.nombre, ' ', a.apellido), e.id_competicion, r.puesto, r.resultado
        from resultados r
        JOIN atletas a ON r.id_atleta = a.id
        JOIN eventos e ON r.id_evento = e.id
        WHERE r.resultado IS NOT NULL AND e.id_competicion = 1;

-- Ejercicio 6
select nombre from disciplinas WHERE distancia < 600 AND NOT es_masculina;

-- Ejercicio 7