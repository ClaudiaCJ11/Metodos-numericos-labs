% =========================================================================
% PROBLEMA 1: Cuadratura de Gauss de 5 puntos
% =========================================================================

% 1. Definimos la función a integrar y el intervalo de integración original
f = @(x) x.^9 - 2*x.^5 + 3;
a = 0;
b = 2;

% 2. Nodos y pesos tabulados de Gauss-Legendre para n=5 (en el intervalo [-1, 1])
% Para n=5 puntos, los valores son conocidos analíticamente:
t = [0, ...
     1/3 * sqrt(5 - 2*sqrt(10/7)), ...
    -1/3 * sqrt(5 - 2*sqrt(10/7)), ...
     1/3 * sqrt(5 + 2*sqrt(10/7)), ...
    -1/3 * sqrt(5 + 2*sqrt(10/7))];

w = [128/225, ...
     (322 + 13*sqrt(70))/900, ...
     (322 + 13*sqrt(70))/900, ...
     (322 - 13*sqrt(70))/900, ...
     (322 - 13*sqrt(70))/900];

% 3. Cambio de variable para mapear el intervalo [-1, 1] al intervalo [a, b]
% x(t) = ((b-a)*t + (b+a)) / 2
% dx = ((b-a) / 2) * dt
x_gauss = ((b - a) * t + (b + a)) / 2;

% 4. Cálculo de la integral usando la fórmula de Gauss de 5 puntos
% I ≈ ((b-a)/2) * Sum( w_i * f(x_i) )
I_gauss_5p = ((b - a) / 2) * sum(w .* f(x_gauss));


% =========================================================================
% CÁLCULOS DE REFERENCIA (Para comparar)
% =========================================================================

% A. Valor exacto (usando integración simbólica o comando integral de Matlab)
% Para polinomios, el comando 'integral' de Matlab es muy preciso
I_ref_integral = integral(f, a, b);

% B. Valor usando trapz (con alta resolución para que sea una buena referencia)
x_trapz = linspace(a, b, 10000); 
I_ref_trapz = trapz(x_trapz, f(x_trapz));


% =========================================================================
% IMPRESIÓN DE RESULTADOS Y COMPARACIÓN
% =========================================================================
fprintf('--- RESULTADOS PROBLEMA 1 (Gauss 5 puntos) ---\n');
fprintf('Aproximación por Gauss (5 puntos): %.8f\n\n', I_gauss_5p);

fprintf('--- RESULTADOS DE REFERENCIA ---\n');
fprintf('Resultado con comando integral(@): %.8f\n', I_ref_integral);
fprintf('Resultado con comando trapz:       %.8f\n\n', I_ref_trapz);

fprintf('--- COMPARACIÓN DE ERRORES ABSOLUTOS ---\n');
fprintf('Error Gauss vs comando integral: %.4e\n', abs(I_ref_integral - I_gauss_5p));
fprintf('Error Gauss vs trapz:            %.4e\n', abs(I_ref_trapz - I_gauss_5p));

% NOTA SOBRE LA COMPARACIÓN CON LA PRÁCTICA 2:
% La cuadratura de Gauss con 5 puntos integra de forma EXACTA polinomios 
% de grado hasta 2n-1 = 2(5)-1 = 9. 
% Como nuestra función f(x) = x^9 - 2x^5 + 3 es un polinomio de grado 9,
% la fórmula de Gauss de 5 puntos da el resultado EXACTO (salvo error de 
% redondeo de máquina), siendo superior a los métodos de Newton-Cotes de 
% la Práctica 2 con un número similar de puntos.