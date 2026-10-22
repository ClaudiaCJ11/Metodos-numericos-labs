% =========================================================================
% PROBLEMA 1: Bisección y Newton-Raphson
% =========================================================================

% Definición de la función f(x) y su derivada f'(x)
f = @(x) x .* sin(0.5 * x.^2) + exp(-x);
df = @(x) sin(0.5 * x.^2) + (x.^2) .* cos(0.5 * x.^2) - exp(-x);

% Parámetros de parada para los métodos numéricos
tol = 1e-5;       % Tolerancia para el error
max_iter = 100;   % Número máximo de iteraciones permitidas

% --- 1. MÉTODOS DE RESOLUCIÓN ---

% Método de Bisección
% Elegimos el intervalo [2, 3] porque f(2) > 0 y f(3) < 0
a = 2; 
b = 3;
[raiz_bisec, iter_bisec] = biseccion(f, a, b, tol, max_iter);

% Método de Newton-Raphson
% Elegimos un punto inicial x0 cercano a la raíz, por ejemplo x0 = 2.5
x0 = 2.5;
[raiz_newton, iter_newton] = newton_raphson(f, df, x0, tol, max_iter);

% Comando de referencia fzero
% Usamos el mismo punto inicial x0
raiz_ref = fzero(f, x0);


% --- 2. COMPARACIÓN DE RESULTADOS ---

fprintf('--- RESULTADOS DE EVALUACIÓN DE LA RAÍZ POSITIVA ---\n\n');

fprintf('1) Método de Bisección:\n');
fprintf('   Raíz aproximada : %.10f\n', raiz_bisec);
fprintf('   Iteraciones     : %d\n', iter_bisec);
fprintf('   Error vs fzero  : %.4e\n\n', abs(raiz_ref - raiz_bisec));

fprintf('2) Método de Newton-Raphson:\n');
fprintf('   Raíz aproximada : %.10f\n', raiz_newton);
fprintf('   Iteraciones     : %d\n', iter_newton);
fprintf('   Error vs fzero  : %.4e\n\n', abs(raiz_ref - raiz_newton));

fprintf('3) Resultado de referencia (fzero):\n');
fprintf('   Raíz (Rr)       : %.10f\n', raiz_ref);


% =========================================================================
% DEFINICIÓN DE FUNCIONES LOCALES
% (Colocar obligatoriamente al final del archivo de script en MATLAB)
% =========================================================================

function [raiz, iter] = biseccion(f, a, b, tol, max_iter)
    % Implementación del método de bisección
    if f(a) * f(b) > 0
        error('La función debe tener signos opuestos en los extremos a y b.');
    end
    
    iter = 0;
    raiz = (a + b) / 2;
    
    while (b - a) / 2 > tol && iter < max_iter
        iter = iter + 1;
        raiz = (a + b) / 2;
        
        if f(raiz) == 0
            break; % Se encontró la raíz exacta
        elseif f(a) * f(raiz) < 0
            b = raiz;
        else
            a = raiz;
        end
    end
end

function [raiz, iter] = newton_raphson(f, df, x0, tol, max_iter)
    % Implementación del método de Newton-Raphson
    iter = 0;
    raiz = x0;
    error_aprox = tol + 1;
    
    while error_aprox > tol && iter < max_iter
        iter = iter + 1;
        f_val = f(raiz);
        df_val = df(raiz);
        
        if df_val == 0
            error('Derivada cero. El método falla.');
        end
        
        x_nueva = raiz - f_val / df_val;
        error_aprox = abs(x_nueva - raiz);
        raiz = x_nueva;
    end
end