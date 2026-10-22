% =========================================================================
% Problema 1. Convergencia del método de Newton-Raphson
% =========================================================================

% Definición de la función f(x) y su derivada f'(x)
f = @(x) x.^3 - 3*x + 2;
df = @(x) 3*x.^2 - 3;

% Parámetros indicados en el problema
raiz_exacta = -2; % Raíz a aproximar x0^* = -2
x0 = -3;          % Estimación inicial x0^0 = -3
tol = 1e-6;       % Tolerancia epsilon = 1x10^-6
max_iter = 10;    % Límite de iteraciones

% Inicialización de vectores para guardar el histórico de x_n y E_n
x_n = zeros(1, max_iter + 1);
E_n = zeros(1, max_iter + 1);

% Valores para la iteración n = 0
x_n(1) = x0;
E_n(1) = x_n(1) - raiz_exacta;

iter = 0;
error_aprox = tol + 1;

% Encabezado de la tabla
fprintf(' n |       x0^n      |       E_n       | |E_{n+1}|/|E_n|^1 | |E_{n+1}|/|E_n|^2 | |E_{n+1}|/|E_n|^3 \n');
fprintf('-----------------------------------------------------------------------------------------------------\n');

% Bucle de iteración modificado para guardar y comparar el histórico
while error_aprox > tol && iter < max_iter
    n = iter; % Iteración actual (empezando en 0)
    
    f_val = f(x_n(n+1));
    df_val = df(x_n(n+1));
    
    if df_val == 0
        error('Derivada cero. El método falla.');
    end
    
    % Cálculo de la iteración n+1
    x_nueva = x_n(n+1) - f_val / df_val;
    x_n(n+2) = x_nueva;
    E_n(n+2) = x_nueva - raiz_exacta; % Error E_{n+1}
    
    % Cálculo de las columnas de convergencia para k=1, 2, 3
    k1 = abs(E_n(n+2)) / (abs(E_n(n+1))^1);
    k2 = abs(E_n(n+2)) / (abs(E_n(n+1))^2);
    k3 = abs(E_n(n+2)) / (abs(E_n(n+1))^3);
    
    % Imprimir fila correspondiente a la iteración actual (n)
    fprintf('%2d | %15.10f | %15.10f | %17.10f | %17.10f | %17.10f \n', ...
            n, x_n(n+1), E_n(n+1), k1, k2, k3);
            
    % Actualizar criterio de parada e iterador
    error_aprox = abs(x_nueva - x_n(n+1));
    iter = iter + 1;
end

% Imprimir la última iteración calculada (donde ya no calculamos el n+1)
fprintf('%2d | %15.10f | %15.10f |                 - |                 - |                 - \n', ...
        iter, x_n(iter+1), E_n(iter+1));