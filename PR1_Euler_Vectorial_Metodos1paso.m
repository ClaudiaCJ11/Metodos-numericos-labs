% =========================================================================
% PRÁCTICA 2 - MÉTODOS DE 1 PASO (EULER VECTORIAL)
% Problema 1: Sistema masa-muelle-amortiguador[cite: 1]
% =========================================================================
clc; clear; close all;

% --- Parámetros físicos iniciales del sistema[cite: 1] ---
M = 10;         % Masa [kg]
B = 50;         % Coeficiente de amortiguamiento [Ns^2/m^2]
k = 200;        % Constante del muelle [N/m]
u0 = 0;         % Posición inicial u(0) [m]
up0 = 1;        % Velocidad inicial u'(0) [m/s]

% Reducción de orden del sistema: u'' = -(B/M)u' - (k/M)u
% Vector de estado Y = [u; u']
% Y' = F(t, Y) = [Y(2); -(k/M)*Y(1) - (B/M)*Y(2)]
F = @(t, Y, M, B, k) [Y(2); -(k/M)*Y(1) - (B/M)*Y(2)];

% Condiciones iniciales vectoriales[cite: 1]
Y0 = [u0; up0];

% =========================================================================
% a) Resolución con paso h = 0.05 y T = 0.1[cite: 1]
% =========================================================================
h_a = 0.05;
T_a = 0.1;
t_a = 0:h_a:T_a;
N_a = length(t_a);

Y_a = zeros(2, N_a);
Y_a(:, 1) = Y0;

% Método de Euler explícito vectorial[cite: 1]
for i = 1:(N_a-1)
    Y_a(:, i+1) = Y_a(:, i) + h_a * F(t_a(i), Y_a(:, i), M, B, k);
end

figure('Name', 'Apartado a: h=0.05, T=0.1');
plot(t_a, Y_a(1,:), 'b-o', 'LineWidth', 1.5); hold on;
plot(t_a, Y_a(2,:), 'r-x', 'LineWidth', 1.5);
title('Apartado a: Posición y Velocidad (T=0.1, h=0.05)');
xlabel('Tiempo (s)'); ylabel('Amplitud');
legend('Posición u(t)', 'Velocidad u''(t)', 'Location', 'Best');
grid on;

% =========================================================================
% b) Aumento del valor de T para observar oscilaciones[cite: 1]
% =========================================================================
h_b = 0.01; % Reducimos un poco el paso h para garantizar la estabilidad al aumentar T
T_b = 5;    % Aumentamos T a 5 segundos
t_b = 0:h_b:T_b;
N_b = length(t_b);

Y_b = zeros(2, N_b);
Y_b(:, 1) = Y0;

for i = 1:(N_b-1)
    Y_b(:, i+1) = Y_b(:, i) + h_b * F(t_b(i), Y_b(:, i), M, B, k);
end

figure('Name', 'Apartado b: Oscilaciones a mayor T');
plot(t_b, Y_b(1,:), 'b-', 'LineWidth', 1.5); hold on;
plot(t_b, Y_b(2,:), 'r-', 'LineWidth', 1.5);
title('Apartado b: Oscilaciones del sistema a T mayor (T=5s)');
xlabel('Tiempo (s)'); ylabel('Amplitud');
legend('Posición u(t)', 'Velocidad u''(t)', 'Location', 'Best');
grid on;

% =========================================================================
% c) Estudio de convergencia[cite: 1]
% =========================================================================
pasos_c = [0.1, 0.05, 0.02, 0.01, 0.005, 0.001];
errores_max = zeros(1, length(pasos_c));

% Obtenemos una solución casi exacta (alta resolución con ode45) como referencia
T_c = 2; 
[t_ref, Y_ref] = ode45(@(t,y) F(t, y, M, B, k), [0, T_c], Y0);

for j = 1:length(pasos_c)
    h_c = pasos_c(j);
    t_c = 0:h_c:T_c;
    Y_c = zeros(2, length(t_c));
    Y_c(:, 1) = Y0;
    
    for i = 1:(length(t_c)-1)
        Y_c(:, i+1) = Y_c(:, i) + h_c * F(t_c(i), Y_c(:, i), M, B, k);
    end
    
    % Interpolamos la solución exacta a los puntos temporales t_c para comparar
    u_exacta_interp = interp1(t_ref, Y_ref(:,1), t_c);
    
    % Calculamos el error máximo global para este paso h
    errores_max(j) = max(abs(Y_c(1, :) - u_exacta_interp));
end

figure('Name', 'Apartado c: Estudio de Convergencia');
loglog(pasos_c, errores_max, 'k-o', 'LineWidth', 2);
title('Apartado c: Convergencia de Euler Explícito Vectorial');
xlabel('Tamaño de paso (h)'); ylabel('Error máximo de u(t)');
grid on;

% =========================================================================
% d) Análisis modificando parámetros físicos[cite: 1]
% =========================================================================
% Vamos a variar el coeficiente de amortiguamiento (B) para observar
% los sistemas subamortiguado, críticamente amortiguado y sobreamortiguado.
B_critico = 2 * sqrt(k * M); % Amortiguamiento crítico B = sqrt(4*k*M) = 89.44
B_modificados = [10, B_critico, 150]; % [Subamortiguado, Crítico, Sobreamortiguado]
leyendas_d = cell(1, length(B_modificados));

figure('Name', 'Apartado d: Modificación de parámetros físicos');
hold on;
colores = {'b', 'g', 'm'};

for j = 1:length(B_modificados)
    B_mod = B_modificados(j);
    t_d = 0:h_b:T_b;
    Y_d = zeros(2, length(t_d));
    Y_d(:, 1) = Y0;
    
    for i = 1:(length(t_d)-1)
        % Se sustituye B original por el B modificado en cada iteración
        Y_d(:, i+1) = Y_d(:, i) + h_b * F(t_d(i), Y_d(:, i), M, B_mod, k);
    end
    
    plot(t_d, Y_d(1,:), colores{j}, 'LineWidth', 1.5);
    leyendas_d{j} = sprintf('B = %.1f Ns^2/m^2', B_mod);
end

title('Apartado d: Influencia del amortiguamiento (B) en la posición u(t)');
xlabel('Tiempo (s)'); ylabel('Posición u(t)');
legend(leyendas_d, 'Location', 'Best');
grid on;
hold off;