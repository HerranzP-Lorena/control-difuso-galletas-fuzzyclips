# Control difuso de un horno con FuzzyCLIPS

Galletas de la abuela María: sistema experto con lógica difusa que ajusta la temperatura del horno según el índice cromático de las galletas.

Máster de FP en Inteligencia Artificial y Big Data.

## Planteamiento

La abuela María observa las galletas mientras se hornean y ajusta la temperatura del horno con estas reglas:

- **a)** Si las galletas están **un poco crudas**, la temperatura del horno es **media**.
- **b)** Si las galletas están **medio hechas**, la temperatura del horno es **alta**.
- **c)** Si las galletas están **doraditas**, la temperatura del horno es **baja**.

Índice cromático (0 = galleta cruda, 10 = galleta chamuscada):

- un poco crudas: (1/0, 1/4, 0.5/6, 0/7)
- medio hechas: (0/3, 1/5, 1/6, 0/8)
- doraditas: (0/5, 1/7, 1/10)

Temperatura del horno (°C):

- baja: (0/150, 1/160, 1/180, 0/190)
- media: (0/170, 1/190, 1/210, 0/230)
- alta: (0/210, 1/220, 1/240, 0/250)

Caso resuelto: índice cromático de las galletas **x = 6**.

# Resolución manual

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

## 6. Resultados del cálculo manual

![Agregación y desdifusificación](resultado.png)

| Método | Temperatura del horno |
|---|---|
| Media de los máximos | 230 °C |
| Centro de gravedad | 206,25 °C |

# Implementación en FuzzyCLIPS

## Base de conocimientos: `bc.clp`

```clips
; Variable de entrada: índice cromático de las galletas (0 = cruda, 10 = chamuscada)
(deftemplate indice
  0 10
  (
    (un_poco_crudas (0 1) (4 1) (6 0.5) (7 0))
    (medio_hechas (3 0) (5 1) (6 1) (8 0))
    (doraditas (5 0) (7 1) (10 1))
  )
)

; Variable de salida: temperatura del horno en grados centígrados
(deftemplate temperatura
  150 250
  (
    (baja (150 0) (160 1) (180 1) (190 0))
    (media (170 0) (190 1) (210 1) (230 0))
    (alta (210 0) (220 1) (240 1) (250 0))
  )
)

; Regla a: si las galletas están un poco crudas, la temperatura es media
(defrule regla_a
  (indice un_poco_crudas)
=>
  (assert (temperatura media))
)

; Regla b: si las galletas están medio hechas, la temperatura es alta
(defrule regla_b
  (indice medio_hechas)
=>
  (assert (temperatura alta))
)

; Regla c: si las galletas están doraditas, la temperatura es baja
(defrule regla_c
  (indice doraditas)
=>
  (assert (temperatura baja))
)
```

## Base de hechos: `bh.clp`

```clips
; Índice cromático medido: 6
(deffacts hechos
  (indice (6 0) (6 1) (6 0))
)
```

## Ejecución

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

### Hechos tras la inferencia

El hecho f-4 contiene el conjunto agregado de temperatura, con los mismos puntos que el cálculo manual: (150, 0), (155, 0,5), (215, 0,5), (220, 1), (240, 1), (250, 0).

![Hechos en FuzzyCLIPS](captura_1_hechos.png.png)

### Desdifusificación

![Resultados en FuzzyCLIPS](captura_2_resultados.png.png)

### Gráfica del conjunto agregado

![Gráfica en FuzzyCLIPS](captura_3_grafica.png.png)

# Conclusión

| Método | Cálculo manual | FuzzyCLIPS |
|---|---|---|
| Media de los máximos | 230 °C | 230.0 |
| Centro de gravedad | 206,25 °C | 206.25 |

Los resultados obtenidos con FuzzyCLIPS coinciden con los calculados manualmente.
