-- Arma la base de la encuesta NPS: una fila por respuesta, con la audiencia del usuario.
-- Esquema de data warehouse ficticio, con fines de demostración.

WITH ops_mes AS (
  SELECT usuario_id,
    SUM(CASE WHEN estado = 'completada' THEN 1 ELSE 0 END) AS completadas,
    SUM(CASE WHEN estado = 'abandonada' THEN 1 ELSE 0 END) AS abandonadas
  FROM fact_operaciones_usd
  WHERE fecha >= :inicio_mes AND fecha < :fin_mes
  GROUP BY usuario_id
),
ops_mes_anterior AS (
  SELECT DISTINCT usuario_id
  FROM fact_operaciones_usd
  WHERE estado = 'completada'
    AND fecha >= :inicio_mes_anterior AND fecha < :inicio_mes
)
SELECT r.respuesta_id, r.fecha_respuesta, u.provincia,
       r.puntaje, r.motivo, r.comentario, r.encuesta_completa,
       CASE WHEN o.completadas > 0 THEN 'Activo'
            WHEN o.abandonadas > 0 THEN 'No convertido'
            WHEN a.usuario_id IS NOT NULL THEN 'Churn'
       END AS audiencia
FROM fact_respuestas_nps r
JOIN dim_usuarios u ON u.usuario_id = r.usuario_id
LEFT JOIN ops_mes o ON o.usuario_id = r.usuario_id
LEFT JOIN ops_mes_anterior a ON a.usuario_id = r.usuario_id
WHERE r.fecha_respuesta >= :inicio_mes
  AND r.fecha_respuesta < :fin_mes;
