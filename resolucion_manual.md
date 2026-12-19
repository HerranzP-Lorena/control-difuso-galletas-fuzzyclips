# Resolución manual: galletas de la abuela María

Entrada: índice cromático de las galletas **x = 6**.

## 1. Funciones de pertenencia

![Índice cromático](pertenencia_indice.png)

![Temperatura del horno](pertenencia_temperatura.png)

## 2. Difusificación

Se traza una vertical en x = 6 sobre la gráfica del índice cromático y se lee el grado de pertenencia a cada conjunto.

| Conjunto | Cálculo | μ(6) |
|---|---|---|
| un poco crudas | punto dado 0.5/6 | **0,5** |
| medio hechas | tramo plano entre 5 y 6 | **1** |
| doraditas | recta de (5, 0) a (7, 1): (6 − 5) / (7 − 5) | **0,5** |


## 3. Inferencia

Cada regla se activa con el grado de su condición. El conjunto de salida se recorta a esa altura (método mínimo).

| Regla | Condición | μ | Conclusión | Conjunto recortado |
|---|---|---|---|---|
| a | un poco crudas | 0,5 | media | media recortada a 0,5 |
| b | medio hechas | 1 | alta | alta completa |
| c | doraditas | 0,5 | baja | baja recortada a 0,5 |

Puntos de corte con μ = 0,5:

- baja, subida 150 → 160: 150 + 0,5 · 10 = **155**
- baja, bajada 180 → 190: 180 + 0,5 · 10 = **185**
- media, subida 170 → 190: 170 + 0,5 · 20 = **180**
- media, bajada 210 → 230: 210 + 0,5 · 20 = **220**

![Inferencia](inferencia.png)



## 4. Agregación

Se unen los tres conjuntos recortados tomando en cada punto el valor máximo.

La subida de alta (210 → 220) supera el 0,5 de media en 210 + 0,5 · 10 = **215**.

Conjunto agregado:

| Tramo (°C) | μ |
|---|---|
| 150 → 155 | sube de 0 a 0,5 |
| 155 → 215 | 0,5 |
| 215 → 220 | sube de 0,5 a 1 |
| 220 → 240 | 1 |
| 240 → 250 | baja de 1 a 0 |


## 5. Desdifusificación

### 5.1 Media de los máximos

El valor máximo del conjunto agregado es μ = 1, que se alcanza entre 220 y 240 °C.

T = (220 + 240) / 2 = **230 °C**

### 5.2 Centro de gravedad

T = Σ (área · centroide) / Σ áreas

Se divide la figura en triángulos y rectángulos. El centroide de un rectángulo está en su punto medio; el de un triángulo rectángulo está a 2/3 de la base, contando desde el vértice de altura 0.

| Tramo (°C) | Figura | Área | Centroide | Área · centroide |
|---|---|---|---|---|
| 150 – 155 | triángulo (5 · 0,5 / 2) | 1,25 | 150 + 2/3 · 5 = 153,33 | 191,67 |
| 155 – 215 | rectángulo (60 · 0,5) | 30 | 185 | 5550 |
| 215 – 220 | rectángulo (5 · 0,5) | 2,5 | 217,5 | 543,75 |
| 215 – 220 | triángulo (5 · 0,5 / 2) | 1,25 | 215 + 2/3 · 5 = 218,33 | 272,92 |
| 220 – 240 | rectángulo (20 · 1) | 20 | 230 | 4600 |
| 240 – 250 | triángulo (10 · 1 / 2) | 5 | 250 − 2/3 · 10 = 243,33 | 1216,67 |
| **Total** | | **60** | | **12375** |

T = 12375 / 60 = **206,25 °C**

## 6. Resultados

![Agregación y desdifusificación](resultado.png)

| Método | Temperatura del horno |
|---|---|
| Media de los máximos | 230 °C |
| Centro de gravedad | 206,25 °C |
