# NPS transaccional en una fintech de compra de dólares

Caso de análisis de Customer Insights y Data Science con **datos ficticios** (reproducen la estructura de un caso real anonimizado).

**Pregunta:** ¿por qué los usuarios recomiendan o no la compra y venta de dólares en la app, y qué conviene arreglar primero?

## Qué hay en el repo

| Archivo | Qué es |
|---|---|
| `base_encuesta.sql` | Consulta que arma la base desde el data warehouse (una fila por respuesta, con la audiencia calculada) |
| `analisis_nps.ipynb` | Limpieza, NPS con intervalos por bootstrap, motivos, sentimiento con pysentimiento y su validación, regresión logística |
| `base_nps_ficticia.csv` | Base de 1.250 respuestas ficticias |

## Resultados principales (base ficticia)

- NPS 59,1. No convertido tiene el más bajo (42, IC 95%: 31 a 52) y es distinto de verdad frente a Activo y Churn.
- Precio es lo que más resta (−4,1 puntos); rendimientos en USD, lo que más podría sumar (+3,8).
- En la regresión logística, elegir rendimientos en USD o extracción multiplica por 5 a 7 las chances de ser detractor. AUC 0,72 con validación cruzada.

## Herramientas

SQL · Python (pandas, NumPy, scikit-learn, pysentimiento) · tablero interactivo en HTML

Agustina López Torres · Customer Insights & Data Science
