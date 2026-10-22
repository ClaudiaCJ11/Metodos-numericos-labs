clc; clear;

% =========================================================================
% APARTADO 1
% =========================================================================
f1 = @(x) sin(x) - 0.3*exp(x);
df1 = @(x) cos(x) - 0.3*exp(x);

[raizBiseccion, iterBiseccion] = biseccion(f1, 1, 4, 1e-2, 100);
[raizNewton, iterNewton] = newton_raphson(f1, df1, 1, 1e-2, 100);

fprintf('APARTADO 1:\n');
fprintf('Bisección: raíz = %.8f, iteraciones = %d\n', raizBiseccion, iterBiseccion);
fprintf('Newton-Raphson: raíz = %.8f, iteraciones = %d\n\n', raizNewton, iterNewton);

% =========================================================================
% APARTADO 2
% =========================================================================
f2 = @(x) sqrt(x) - cos(x);
df2 = @(x) 1./(2*sqrt(x)) + sin(x);
tol2 = 1/1000;
max_iter = 100;

fprintf('======================================================\n');
fprintf('APARTADO 2: f(x) = sqrt(x) - cos(x) \n');
fprintf('Tolerancia = 1/1000 \n');
fprintf('======================================================\n');

% 2.a)
[r2_bis_a, n2_bis_a] = biseccion(f2, 0, 4, tol2, max_iter);
[r2_new_a, n2_new_a] = newton_raphson(f2, df2, 1, tol2, max_iter);
fprintf('a) Bisección [0, 4] : %.4f (n=%d)\n', r2_bis_a, n2_bis_a);
fprintf('a) Newton (x0=1)    : %.4f (n=%d)\n\n', r2_new_a, n2_new_a);

% 2.b)
[r2_bis_b, n2_bis_b] = biseccion(f2, 0.5, 1, tol2, max_iter);
[r2_new_b, n2_new_b] = newton_raphson(f2, df2, 0.5, tol2, max_iter);
fprintf('b) Bisección [0.5, 1] : %.4f (n=%d)\n', r2_bis_b, n2_bis_b);
fprintf('b) Newton (x0=0.5)    : %.4f (n=%d)\n\n', r2_new_b, n2_new_b);

% =========================================================================
% APARTADO 3
% =========================================================================
f3 = @(x) 2*x.^3 - 11.7*x.^2 + 17.7*x - 5;
df3 = @(x) 6*x.^2 - 23.4*x + 17.7;

fprintf('======================================================\n');
fprintf('APARTADO 3: f(x) = 2x^3 - 11.7x^2 + 17.7x - 5 \n');
fprintf('======================================================\n');

tol3_bis = 1e-3;
[r3_bis1, n3_bis1] = biseccion(f3, 0, 1, tol3_bis, max_iter);
[r3_bis2, n3_bis2] = biseccion(f3, 1, 3, tol3_bis, max_iter);
[r3_bis3, n3_bis3] = biseccion(f3, 3, 5, tol3_bis, max_iter);
fprintf('a) Bisección (tol = 1e-3):\n');
fprintf('   [0, 1] -> %.4f (n=%d)\n', r3_bis1, n3_bis1);
fprintf('   [1, 3] -> %.4f (n=%d)\n', r3_bis2, n3_bis2);
fprintf('   [3, 5] -> %.4f (n=%d)\n\n', r3_bis3, n3_bis3);

tol3_new = 1e-10;
[r3_new1, n3_new1] = newton_raphson(f3, df3, 0.5, tol3_new, max_iter);
[r3_new2, n3_new2] = newton_raphson(f3, df3, 1.5, tol3_new, max_iter);
[r3_new3, n3_new3] = newton_raphson(f3, df3, 4, tol3_new, max_iter);
fprintf('b) Newton-Raphson (tol = 1e-10):\n');
fprintf('   x0 = 0.5 -> %.4f (n=%d)\n', r3_new1, n3_new1);
fprintf('   x0 = 1.5 -> %.4f (n=%d)\n', r3_new2, n3_new2);
fprintf('   x0 = 4   -> %.4f (n=%d)\n\n', r3_new3, n3_new3);

% =========================================================================
% APARTADO 4
% =========================================================================
f4 = @(x) exp(x/2) + 5*x - 5;
df4 = @(x) 0.5*exp(x/2) + 5;
tol4 = 1e-3;

fprintf('======================================================\n');
fprintf('APARTADO 4: f(x) = e^(x/2) + 5x - 5 \n');
fprintf('Tolerancia = 1e-3 \n');
fprintf('======================================================\n');

[r4_bis, n4_bis] = biseccion(f4, 0, 4, tol4, max_iter);
fprintf('a) Bisección [0, 4] : %.4f (n=%d)\n', r4_bis, n4_bis);

[r4_new, n4_new] = newton_raphson(f4, df4, 1, tol4, max_iter);
fprintf('b) Newton (x0=1)    : %.4f (n=%d)\n\n', r4_new, n4_new);

% =========================================================================
% APARTADO 5
% =========================================================================
f = @(x) x.^2 + x + 3;
df = @(x) 2*x + 1;      
d2f = @(x) 2;           
tol = 1e-5;

fprintf('======================================================\n');
fprintf('APARTADO 5: Mínimo de f(x) = x^2 + x + 3\n');
fprintf('======================================================\n\n');

[x_bis, iter_bis] = biseccion(df, -2, 2, tol, max_iter);
fprintf('a) Método de Bisección:\n');
fprintf('   Punto mínimo (x) : %.4f\n', x_bis);
fprintf('   Valor mínimo f(x): %.4f\n', f(x_bis));
fprintf('   Iteraciones      : %d\n\n', iter_bis);

[x_newton, iter_newton] = newton_raphson(df, d2f, 1, tol, max_iter);
fprintf('b) Método de Newton-Raphson:\n');
fprintf('   Punto mínimo (x) : %.4f\n', x_newton);
fprintf('   Valor mínimo f(x): %.4f\n', f(x_newton));
fprintf('   Iteraciones      : %d\n\n', iter_newton);

% Corrección: Llamar a secante en lugar de newton_raphson
[x_sec, iter_sec] = secante(df, 1, 2, tol, max_iter);
fprintf('c) Método de la Secante:\n');
fprintf('   Punto mínimo (x) : %.4f\n', x_sec);
fprintf('   Valor mínimo f(x): %.4f\n', f(x_sec));
fprintf('   Iteraciones      : %d\n\n', iter_sec);

% Gráfica
x_vals = linspace(-2, 2, 200);
y_vals = f(x_vals);
figure;
plot(x_vals, y_vals, 'b-', 'LineWidth', 1.5); hold on;
plot(x_sec, f(x_sec), 'ro', 'MarkerSize', 8, 'MarkerFaceColor', 'r');
title('Búsqueda del mínimo de f(x) = x^2 + x + 3');
xlabel('x'); 
ylabel('f(x)');
grid on;
legend('f(x)', sprintf('Mínimo en (%.2f, %.2f)', x_sec, f(x_sec)), 'Location', 'Best');
hold off;


% =========================================================================
% DEFINICIÓN DE FUNCIONES LOCALES (Deben ir siempre al final)
% =========================================================================

function [raiz, iter] = biseccion(f, a, b, tol, max_iter)
    % Manejo de caso infinito o NaN para no quebrar la función en x=0
    if isinf(f(a)) || isnan(f(a))
        a = a + 1e-10; 
    end

    if f(a) * f(b) > 0
        error('La función debe tener signos opuestos en los extremos a y b.');
    end
    
    iter = 0;
    while abs(b - a) >= tol && iter < max_iter
        iter = iter + 1;
        raiz = (a + b) / 2;
        
        if f(raiz) == 0
            break; 
        elseif f(a) * f(raiz) < 0
            b = raiz;
        else
            a = raiz;
        end
    end
    raiz = (a + b) / 2;
end

function [raiz, iter] = newton_raphson(f, df, x0, tol, max_iter)
    iter = 0;
    raiz = x0;
    error_aprox = tol + 1;
    
    while error_aprox >= tol && iter < max_iter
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

function [raiz, iter] = secante(func, x0, x1, tol, max_iter)
    iter = 0;
    error_aprox = tol + 1;
    
    while error_aprox >= tol && iter < max_iter
        iter = iter + 1;
        f_x0 = func(x0);
        f_x1 = func(x1);
        
        if (f_x1 - f_x0) == 0
            error('División por cero. El método de la secante falla.');
        end
        
        x_nueva = x1 - f_x1 * (x1 - x0) / (f_x1 - f_x0);
        error_aprox = abs(x_nueva - x1);
        x0 = x1;
        x1 = x_nueva;
    end
    raiz = x1;
end