# Tutorial en Live Scripts: planificación de un manipulador planar 3R
> Tutorial elaborado por Marina Poveda.

## Objetivo del tutorial

Este tutorial busca que se entiendan los distintos espacios en los que puede planificarse el movimiento de un robot manipulador: el espacio cartesiano, el espacio de configuraciones y el espacio de estados. Un plan de movimiento tiene que cumplir, a la vez, exigencias de distinta naturaleza: que la herramienta recorra el camino que pide la tarea, que ningún punto del brazo choque con el entorno y que el movimiento sea ejecutable por los motores. Cada una de ellas se expresa de forma natural en un espacio distinto, y por eso la elección del espacio condiciona qué puede garantizar el planificador.

Los tres espacios no son alternativas que compiten entre sí, sino niveles que se apoyan unos en otros: cada uno incorpora algo que el anterior no puede representar. En el espacio cartesiano se planifica directamente en coordenadas $(x, y)$ del plano de trabajo, sobre el recorrido de la herramienta, que es la forma en que se describe la tarea; las posturas del robot se obtienen después mediante la cinemática inversa. En el espacio de configuraciones articulares se planifica directamente sobre los ángulos de las articulaciones, $q = (q_1, q_2, q_3)$: cada punto de este espacio es una postura completa del brazo, de modo que la ausencia de colisiones pasa a garantizarse para todo el robot y no solo para su punta. El espacio de estados añade a cada postura su velocidad, $x = (q, \dot{q})$, e incorpora el modelo dinámico, con lo que el resultado deja de ser una secuencia de posturas y se convierte en un movimiento que los motores pueden ejecutar. Para que la comparación sea directa, las tres partes resuelven el mismo problema con el mismo robot, la misma tarea y el mismo obstáculo, de modo que lo único que cambia es el espacio en el que se planifica.
Al terminar, el alumno debería saber qué garantiza cada espacio y a qué coste, interpretar los resultados de cada planificador y elegir el más adecuado según la aplicación. Cada parte combina la explicación con el código que la pone en práctica, y T0 termina con ejercicios opcionales para modificar parámetros y observar su efecto.

## Problema común

Todas las partes usan el mismo problema: robot 3R (L = 0.55, 0.45, 0.30 m), camino P1→P2→P3→P4→P5→P1, obstáculo en (0.6, 0.32) con Rsafe = 0.07 m.

<img src="camino_referencia.png" alt="Camino de referencia" width="450">

| Vértice | x (m) | y (m) | Tramo siguiente |
|---|---|---|---|
| P1 | 0.20 | 0.20 | recta a P2 |
| P2 | 0.40 | 0.40 | recta a P3 |
| P3 | 0.80 | 0.40 | recta a P4 |
| P4 | 0.90 | 0.30 | Bézier cuadrática a P5 |
| P5 | 0.50 | 0.60 | Bézier cuadrática a P1 |

En las Bézier, el punto de control se desplaza 0.10 m desde el punto medio del tramo, alejándose del obstáculo. Cada tramo tiene 100 puntos (496 en total).
El efector pasa a 0.08 m del centro del obstáculo en el tramo P2–P3; lo que puede chocar es el resto del brazo.

## Orden de ejecución
Siguiendo el orden del artículo, el tutorial pasa de un espacio al siguiente de forma que cada parte se apoya en lo construido en la anterior e incorpora lo que esta no podía representar. Primero se presenta el problema común y las herramientas que comparten todos los planificadores. Después se planifica en el espacio cartesiano, en el de configuraciones y en el de estados, y por último se comparan los resultados. Además, T1, T2 y T3 guardan sus resultados en ficheros .mat que T4 utiliza para la comparación final, por lo que la ejecución debe seguir este orden:

1. `T0_problema_comun.m`: vocabulario, cinemática directa e inversa (toolbox), camino de referencia, colisiones.
2. `T1_cartesiano.m`: planificador cartesiano (IK punto a punto con orientación libre; el efector evita el obstáculo y el resto del brazo solo se mide).
3. `T2_cspace.m`: puntos de paso + IK + RRT + CHOMP.
4. `T3_estados.m`: RRT kinodinámico con atenuación de velocidad (tarda 1-2 min).
5. `T4_comparacion.m`: tabla comparativa con los `.mat` que guardan T1, T2 y T3.

La carpeta `funciones/` contiene lo que comparten todas las partes (modelo del robot, FK, colisiones,
camino de referencia, IK con reintentos, dibujo y animación). Hay que ejecutar desde la carpeta del tutorial.

## Requisitos
- MATLAB R2025a o posterior: los `.m` están en el formato de texto de Live Script y se abren con formato
  (texto, ecuaciones y figuras en línea). En versiones anteriores se ejecutan igual, pero el texto aparece como comentarios.
  Para alumnos con versiones antiguas: abrir en R2025a+ y guardar como `.mlx`.
- Robotics System Toolbox (`rigidBodyTree`, `inverseKinematics`).
