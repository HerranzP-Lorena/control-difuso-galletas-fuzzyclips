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
