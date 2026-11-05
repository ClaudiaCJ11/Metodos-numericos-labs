% =========================================================================
% PROBLEMA 1: Euler Explícito e Implícito
% =========================================================================
clc; clear; close all;

% Datos iniciales del problema
f = @(t, y) y - t.^2 + 1;
y_exacta = @(t) (t + 1).^2 - 0.5 * exp(t);
t0 = 0; tf = 1;
y0 = 0.5;

% Pasos de discretización a estudiar (0.2 para el apartado a y b, y menores para convergencia)
pasos = [0.2, 0.1, 0.05, 0.01];

fprintf('=== ESTUDIO DEL PROBLEMA 1 ===\n\n');

colores_ex = {'b--o', 'g--x', 'm--s', 'c--d'}; % Estilos para diferenciar cada paso

% Preparar la nueva figura para comparar los diferentes pasos
figure('Name', 'Comparación de pasos (Euler Explícito)');
t_exact = linspace(t0, tf, 100);
plot(t_exact, y_exacta(t_exact), 'k-', 'LineWidth', 2, 'DisplayName', 'Solución Exacta');
hold on;
for k = 1:length(pasos)
    h = pasos(k);
    t = t0:h:tf;
    N = length(t);
    
    % Inicialización de vectores
    y_ex = zeros(1, N);
    y_im = zeros(1, N);
    
    y_ex(1) = y0;
    y_im(1) = y0;
    
    % Bucle de resolución (Euler Explícito e Implícito)
    for i = 1:(N-1)
        % a) Euler explícito
        y_ex(i+1) = y_ex(i) + h * f(t(i), y_ex(i));
        
        % b) Euler implícito (Despejado analíticamente)
        % y(i+1) = y(i) + h*[y(i+1) - t(i+1)^2 + 1]
        y_im(i+1) = (y_im(i) + h * (1 - t(i+1)^2)) / (1 - h);
    end
    
    % Solución exacta
    y_real = y_exacta(t);
    % Añadir la aproximación actual a la gráfica conjunta
plot(t, y_ex, colores_ex{k}, 'LineWidth', 1.5, ...
    'DisplayName', sprintf('Explícito h = %.2f', h));
    % Cálculo de errores relativos
    err_rel_ex = abs((y_real - y_ex) ./ y_real);
    err_rel_im = abs((y_real - y_im) ./ y_real);
    
    % Mostrar tabla SOLO para h = 0.2
    if h == 0.2
        fprintf('Tabla de datos para h = 0.2:\n');
        fprintf('   t    | Y_exacta | Y_explicito | Err_Rel_Exp | Y_implicito | Err_Rel_Imp\n');
        fprintf('--------------------------------------------------------------------------\n');
        for i = 1:N
            fprintf('%.4f  |  %.4f  |   %.4f    |  %.4e |   %.4f    |  %.4e\n', ...
                t(i), y_real(i), y_ex(i), err_rel_ex(i), y_im(i), err_rel_im(i));
        end
        fprintf('\n');
        
        % Gráfica comparativa para h = 0.2
        figure('Name', 'Comparación Euler h=0.2');
        plot(t, y_real, 'k-', 'LineWidth', 2); hold on;
        plot(t, y_ex, 'bo--', 'LineWidth', 1.5);
        plot(t, y_im, 'rs--', 'LineWidth', 1.5);
        title('Problema 1: Soluciones aproximadas vs Exacta (h=0.2)');
        xlabel('t'); ylabel('y(t)');
        legend('Exacta', 'Euler Explícito', 'Euler Implícito', 'Location', 'Best');
        grid on;
    end
    
    % Almacenar datos para el estudio de convergencia
    errores_max_ex(k) = max(err_rel_ex);
    errores_max_im(k) = max(err_rel_im);
end

% c) Gráficas de convergencia (Error máximo vs tamaño de paso)
% Configurar la gráfica conjunta
title('Aproximación de Euler Explícito con diferentes tamaños de paso (h)');
xlabel('t'); ylabel('y(t)');
legend('Location', 'Northwest');
grid on;
hold off;
figure('Name', 'Convergencia Problema 1');
loglog(pasos, errores_max_ex, 'bo-', 'LineWidth', 2); hold on;
loglog(pasos, errores_max_im, 'rs-', 'LineWidth', 2);
title('Estudio de Convergencia: Error Relativo Máximo');
xlabel('Tamaño de paso (h)'); ylabel('Error Relativo');
legend('Euler Explícito', 'Euler Implícito', 'Location', 'Best');
grid on;

% Explicación de las diferencias (Apartado c)
fprintf('c) Diferencias observables entre los dos métodos:\n');
fprintf('   - El método explícito subestima la curva, lo vemos en la grafica, \n');
fprintf('     mientras que el implícito tiene un comportamiento opuesto.\n');
fprintf('   - Ambos son métodos de primer orden (el error decrece linealmente al reducir h),\n');
fprintf('     pero el método implícito suele ofrecer mayor estabilidad numérica en pasos grandes.\n');



% =========================================================================
% PROBLEMA 2: Euler Explícito y perturbación de datos
% =========================================================================
clc; clear; close all;

% a) Datos del problema principal
f = @(t) -2*t.^3 + 12*t.^2 - 20*t + 8.5;
y_exacta = @(t) -0.5*t.^4 + 4*t.^3 - 10*t.^2 + 8.5*t + 1;
t0 = 0; tf = 1;
y0 = 1;

pasos = [0.01, 0.005, 0.001]; % Variación del paso para la convergencia

fprintf('=== ESTUDIO DEL PROBLEMA 2 ===\n\n');

for k = 1:length(pasos)
    h = pasos(k);
    t = t0:h:tf;
    N = length(t);
    y_ex = zeros(1, N);
    y_ex(1) = y0;
    
    % Resolución por Euler explícito
    for i = 1:(N-1)
        y_ex(i+1) = y_ex(i) + h * f(t(i));
    end
    
    y_real = y_exacta(t);
    err_rel = abs((y_real - y_ex) ./ y_real);
    
    % Tabla y gráfica para h = 0.01
    if h == 0.01
        fprintf('Generando gráfica para h = 0.01...\n');
        % Nota: No se imprime la tabla completa en consola por tener 101 puntos, 
        % pero aquí se muestran los primeros y últimos valores.
        fprintf('Muestra de la tabla de datos (h = 0.01):\n');
        fprintf('   t    | Y_exacta | Y_explicito | Error_Relativo \n');
        fprintf('--------------------------------------------------\n');
        idx_mostrar = [1, 2, 50, 100, 101];
        for j = 1:length(idx_mostrar)
            i = idx_mostrar(j);
            fprintf('%.4f  |  %.4f  |   %.4f    |   %.4e \n', ...
                t(i), y_real(i), y_ex(i), err_rel(i));
        end
        fprintf('\n');
        
        figure('Name', 'Problema 2 - Euler Explícito h=0.01');
        plot(t, y_real, 'k-', 'LineWidth', 2); hold on;
        plot(t, y_ex, 'b--', 'LineWidth', 1.5);
        title('Problema 2a: Aproximación vs Exacta (h=0.01)');
        xlabel('t'); ylabel('y(t)');
        legend('Exacta', 'Euler Explícito (h=0.01)', 'Location', 'Best');
        grid on;
    end
    
    errores_max(k) = max(err_rel);
end

% Gráfica de convergencia
figure('Name', 'Convergencia Problema 2');
loglog(pasos, errores_max, 'bo-', 'LineWidth', 2);
title('Problema 2: Convergencia de Euler Explícito');
xlabel('Tamaño de paso (h)'); ylabel('Error Relativo Máximo');
grid on;

% b) Modificación del dato inicial
fprintf('b) Resolución con diferentes condiciones iniciales (h=0.01)\n');
y0_modificados = [0, 2, -1];
h = 0.01;
t = t0:h:tf;

figure('Name', 'Problema 2b - Diferentes CI');
hold on;
colores = ['r', 'g', 'm'];

for j = 1:length(y0_modificados)
    y_mod = zeros(1, length(t));
    y_mod(1) = y0_modificados(j);
    
    for i = 1:(length(t)-1)
        y_mod(i+1) = y_mod(i) + h * f(t(i));
    end
    
    plot(t, y_mod, colores(j), 'LineWidth', 1.5, ...
        'DisplayName', sprintf('y(0) = %.1f', y0_modificados(j)));
end

title('Problema 2b: Variación del dato inicial');
xlabel('t'); ylabel('y(t)');
legend('Location', 'Best');
grid on;
hold off;