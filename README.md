# Control difuso de un horno con FuzzyCLIPS

Galletas de la abuela María: sistema experto con lógica difusa que ajusta la temperatura del horno según el índice cromático de las galletas.

Máster de FP en Inteligencia Artificial y Big Data.

## Planteamiento

Reglas de la abuela María:

- Si las galletas están **un poco crudas**, la temperatura del horno es **media**.
- Si las galletas están **medio hechas**, la temperatura del horno es **alta**.
- Si las galletas están **doraditas**, la temperatura del horno es **baja**.

Caso resuelto: índice cromático de las galletas = **6**.

## Contenido del repositorio

| Archivo | Contenido |
|---|---|
| [resolucion_manual.md](resolucion_manual.md) | Resolución manual con los cálculos intermedios: difusificación, inferencia y agregación, desdifusificación |
| `pertenencia_indice.png` | Funciones de pertenencia de la variable de entrada (índice cromático) |
| `pertenencia_temperatura.png` | Funciones de pertenencia de la variable de salida (temperatura del horno) |
| `inferencia.png` | Conjuntos de salida recortados por cada regla |
| `resultado.png` | Conjunto agregado y resultados de la desdifusificación |
| `bc.clp` | Base de conocimientos: variables difusas y reglas |
| `bh.clp` | Base de hechos: índice cromático = 6 |
| `captura_1_hechos.png` | Ejecución en FuzzyCLIPS: hechos tras la inferencia |
| `captura_2_resultados.png` | Ejecución en FuzzyCLIPS: desdifusificación |
| `captura_3_grafica.png` | Ejecución en FuzzyCLIPS: gráfica del conjunto agregado |

## Funciones de pertenencia

![Índice cromático](pertenencia_indice.png)

![Temperatura del horno](pertenencia_temperatura.png)

## Ejecución en FuzzyCLIPS

```
(load "bc.clp")
(load "bh.clp")
(reset)
(run)
(facts)
(maximum-defuzzify 4)
(moment-defuzzify 4)
(plot-fuzzy-value t * 150 250 4)
```

## Resultados

| Método | Cálculo manual | FuzzyCLIPS |
|---|---|---|
| Media de los máximos | 230 °C | 230.0 |
| Centro de gravedad | 206,25 °C | 206.25 |

Los resultados obtenidos con FuzzyCLIPS coinciden con los calculados manualmente.

![Resultados en FuzzyCLIPS](captura_2_resultados.png)
