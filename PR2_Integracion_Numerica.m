% --- SCRIPT PRINCIPAL ---

% Definimos la función a integrar y el intervalo
f = @(x) x.^9 - 2*x.^5 + 3;
a = 0;
b = 2;

% Cálculo del valor "exacto" usando trapz con muchos puntos para aproximar bien
x_val = linspace(a, b, 10000); % Aumentamos los puntos para mejorar trapz
I_exacta = trapz(x_val, f(x_val));

% --- 1. Llamada a Newton-Cotes abierta (4 puntos) ---
I_aprox_abierta = newton_cotes_abierta(f, a, b);

% --- 2. Llamada a la Regla de Weddle ---
I_aprox_weddle = weddle(f, a, b);

% --- Mostrar resultados ---
fprintf('\n--- RESULTADOS DE INTEGRACIÓN NUMÉRICA ---\n');
fprintf('Valor "exacto" (con trapz de alta resolución): %.8f\n\n', I_exacta);

fprintf('1) Newton-Cotes abierta (4 puntos):\n');
fprintf('   Aproximación : %.8f\n', I_aprox_abierta);
fprintf('   Error abs    : %.4e\n\n', abs(I_exacta - I_aprox_abierta));

fprintf('2) Regla de Weddle (Cerrada, 7 puntos / 6 subintervalos):\n');
fprintf('   Aproximación : %.8f\n', I_aprox_weddle);
fprintf('   Error abs    : %.4e\n', abs(I_exacta - I_aprox_weddle));
fprintf('    Diferencia entre ambas formulas:%.8f\n', abs(I_aprox_weddle-I_aprox_abierta));

% =========================================================================
% DEFINICIÓN DE FUNCIONES LOCALES
% (En MATLAB, las funciones deben ir al final del archivo de script)
% =========================================================================

function I = newton_cotes_abierta(f, a, b)
    % Fórmula de Newton-Cotes Abierta (4 nodos internos)
    % El intervalo [a,b] se divide en 5 subintervalos
    h = (b - a) / 5;
    
    % Puntos de soporte (no tocan los extremos a y b)
    x0 = a + h;
    x1 = a + 2*h;
    x2 = a + 3*h;
    x3 = a + 4*h;
    
    % Evaluación y cálculo de la cuadratura
    I = (5 * h / 24) * (11*f(x0) + f(x1) + f(x2) + 11*f(x3));
end

function I = weddle(f, a, b)
    % Regla de Weddle (Newton-Cotes Cerrada, N=6)
    % Requiere dividir el intervalo en 6 subintervalos (7 puntos)
    h = (b - a) / 6;
    
    % Puntos de soporte (incluyen los extremos a y b)
    x0 = a;
    x1 = a + h;
    x2 = a + 2*h;
    x3 = a + 3*h;
    x4 = a + 4*h;
    x5 = a + 5*h;
    x6 = b;
    
    % Evaluación y cálculo de la cuadratura según la fórmula de Weddle
    I = (3 * h / 10) * (f(x0) + 5*f(x1) + f(x2) + 6*f(x3) + f(x4) + 5*f(x5) + f(x6));
end

function I = integral_Milne_Compuesta(f, inf, sup, N)
    x_sub = linspace(inf, sup, N + 1);
    h = (sup - inf) / N; 
    I = 0;
    for j = 1:N
        a = x_sub(j);
        b = x_sub(j + 1);
        pts = linspace(a, b, 5);
        I = I + (h / 90) * (7*f(pts(1)) + 32*f(pts(2)) + ...
            12*f(pts(3)) + 32*f(pts(4)) + 7*f(pts(5)));
    end
end
%%%Problema 2
f_2 = @(x) cos(x) - x.*sin(x);
inf_val = 1;
sup_val = 3;

% --- 2. Llamada a la Regla de Weddle ---
I_aprox_weddle2 = weddle(f_2, inf_val, sup_val);
integral_Milne = integral_Milne_Compuesta(f_2, inf_val,sup_val, 8);

% --- Mostrar resultados ---


fprintf('2) Regla de Weddle problema 2 (Cerrada, 7 puntos / 6 subintervalos):\n');
fprintf('   Aproximación weddle: %.8f\n', I_aprox_weddle2);
fprintf('   Aproximación milne: %.8f\n', integral_Milne);
