%[text] # Parte 4. Comparación de los tres espacios
%[text] \> Tutorial elaborado por **Marina Poveda.**
%[text] Las tres partes anteriores han resuelto **la misma tarea**, con el mismo robot, el mismo obstáculo y la misma cinemática inversa. Lo único que ha cambiado es el espacio en el que se planifica, de modo que las diferencias entre los resultados pueden atribuirse a esa elección. Este Live Script reúne los resultados guardados por T1, T2 y T3.
%%
clear; clc;
load('resultados_T1_cartesiano.mat','resCart');
load('resultados_T2_cspace.mat','resRRT','resCHOMP');
load('resultados_T3_estados.mat','resEstados');
%%
%[text] ## 1. Tabla comparativa
R = [resCart, resRRT, resCHOMP, resEstados];
nombres = {'Cartesiano','RRT','RRT + CHOMP','Estados'};
siNo = {'no','si'};

Tipo            = string({R.tipo})';
L_EE_m          = round([R.L_EE]',3);
L_C_rad         = round([R.L_C]',2);
Desviacion_m    = round([R.desviacionMax]',3);
Holgura_mm      = round(1000*[R.holgura]',1);
LimitesDinamicos = string(siNo(1+[R.respetaDinamica]))';
Tiempo_s        = round([R.tiempo]',3);

T = table(Tipo,L_EE_m,L_C_rad,Desviacion_m,Holgura_mm,LimitesDinamicos,Tiempo_s, ... %[output:group:0a948aeb] %[output:9e2f34d0]
    'RowNames',nombres) %[output:group:0a948aeb] %[output:9e2f34d0]
%[text] La longitud del camino de referencia es 1.85 m. En el planificador cartesiano la desviación es nula porque el efector recorre exactamente la referencia.
%%
%[text] ## 2. Qué garantiza cada espacio
%[text] Cada espacio garantiza una exigencia distinta de las tres planteadas al principio: el **cartesiano**, el recorrido exacto de la herramienta; el de **configuraciones**, la separación de todo el brazo respecto al obstáculo; y el de **estados**, la viabilidad dinámica del movimiento.
%[text] El planificador cartesiano es el único que reproduce exactamente el camino de referencia, con el menor coste de cálculo, pero deja el brazo prácticamente en contacto con $R\_{safe}$, porque el obstáculo solo interviene al elegir la postura en cada punto. El espacio de configuraciones invierte la situación: el RRT obtiene holgura para todo el brazo a cambio de que el efector se aparte de la referencia, y CHOMP muestra que ambas exigencias no son incompatibles, porque recupera la forma del camino sin reducir la holgura. El espacio de estados mantiene la separación del brazo y añade el tiempo: el movimiento es continuo en velocidad y compatible con los límites de par y de velocidad, a cambio de un problema de mayor dimensión y de un seguimiento aproximado de la referencia.
%%
%[text] ## 3. Tres niveles que se apoyan unos en otros
%[text] Los tres espacios no son alternativas independientes. El camino de referencia y la cinemática inversa de la Parte 1 proporcionan los puntos de paso de la Parte 2 y la guía de la Parte 3. La comprobación de colisiones de todo el brazo, que define $\\mathcal{C}\_{free}$ en la Parte 2, es una de las dos condiciones de validez de cada nodo en la Parte 3. Cada nivel incorpora lo que el anterior no representa, sin prescindir de lo que este ya garantiza.
%%
%[text] ## 4. Cómo elegir
%[text] - Si lo determinante es el recorrido exacto de la herramienta y el entorno no interfiere con el resto del brazo, la planificación **cartesiana** es la opción más directa.
%[text] - Si el entorno restringe el movimiento de todo el manipulador y basta con que el efector pase por un conjunto de puntos, el **espacio de configuraciones**, con una etapa de optimización, ofrece caminos seguros y suaves con poco cálculo.
%[text] - Si además el movimiento debe ser ejecutable por los actuadores y su velocidad debe adaptarse al entorno, hay que planificar en el **espacio de estados**. \
%[text] ## 

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"inline"}
%---
%[output:9e2f34d0]
%   data: {"dataType":"tabular","outputData":{"columnNames":["Tipo","L_EE_m","L_C_rad","Desviacion_m","Holgura_mm","LimitesDinamicos","Tiempo_s"],"columns":7,"dataTypes":["string","double","double","double","double","string","double"],"header":"4×7 table","name":"T","rowNames":["Cartesiano","RRT","RRT + CHOMP","Estados"],"rows":4,"type":"table","value":[["\"camino\"","1.8490","4.2800","0","-42.3000","\"no\"","0.0170"],["\"camino\"","2.4410","5.8300","0.0870","4.7000","\"no\"","0.0520"],["\"camino\"","1.8580","5.2400","0.0100","6.7000","\"no\"","0.1660"],["\"trayectoria\"","2.1870","4.7100","0.0560","14","\"si\"","0.8050"]]}}
%---
