%Hola guapetonassssssss 

%PR1 INTEGRACION NUMERICA 
%Problema 1 
% Formulas del rectángulo
% Reciben la función f y los extremos a y b:
rect_izq   = @(f, a, b) (b - a) * f(a);
rect_der   = @(f, a, b) (b - a) * f(b);
rect_medio = @(f, a, b) (b - a) * f((a + b) / 2);
%Formula del trapecio
trapecio   = @(f, a, b) ((b - a) / 2) * (f(a) + f(b));
%Formula simpson 1/3
simpson13  = @(f, a, b) ((b - a) / 6) * (f(a) + 4 * f((a + b) / 2) + f(b));

%1A
f_A = @(x) x.^3-2.*x.^2+1; 
a_val_A = 0;
b_val_A = 2;

fprintf('\n--- Valores numéricos en [%d, %d] para x^3-2x^2+1 ---\n', a_val_A, b_val_A);
fprintf('Rectángulo izquierda : %.6f\n', rect_izq(f_A, a_val_A, b_val_A));
fprintf('Rectángulo derecha   : %.6f\n', rect_der(f_A, a_val_A, b_val_A));
fprintf('Rectángulo medio     : %.6f\n', rect_medio(f_A, a_val_A, b_val_A));
fprintf('Trapecio             : %.6f\n', trapecio(f_A, a_val_A, b_val_A));
fprintf('Simpson 1/3          : %.6f\n', simpson13(f_A, a_val_A, b_val_A));


%1B
f_B = @(x) exp(x); % Ejemplo: f(x) = e^x
a_val_B = 0;
b_val_B = 1;

fprintf('\n--- Valores numéricos en [%d, %d] para e^x ---\n', a_val_B, b_val_B);
fprintf('Rectángulo izquierda : %.6f\n', rect_izq(f_B, a_val_B, b_val_B));
fprintf('Rectángulo derecha   : %.6f\n', rect_der(f_B, a_val_B, b_val_B));
fprintf('Rectángulo medio     : %.6f\n', rect_medio(f_B, a_val_B, b_val_B));
fprintf('Trapecio             : %.6f\n', trapecio(f_B, a_val_B, b_val_B));
fprintf('Simpson 1/3          : %.6f\n', simpson13(f_B, a_val_B, b_val_B));


%1C
f_C = @(x) cos(x.^2-1); % Ejemplo: f(x) = e^x
a_val_C = 0;
b_val_C = 2*pi;

fprintf('\n--- Valores numéricos en [%d, %d] para cos(x^2-1) ---\n', a_val_C, b_val_C);
fprintf('Rectángulo izquierda : %.6f\n', rect_izq(f_C, a_val_C, b_val_C));
fprintf('Rectángulo derecha   : %.6f\n', rect_der(f_C, a_val_C, b_val_C));
fprintf('Rectángulo medio     : %.6f\n', rect_medio(f_C, a_val_C, b_val_C));
fprintf('Trapecio             : %.6f\n', trapecio(f_C, a_val_C, b_val_C));
fprintf('Simpson 1/3          : %.6f\n', simpson13(f_C, a_val_C, b_val_C));


%% Comparación con valor de referencia Ir mediante trapz(x, f)
% Para obtener una referencia precisa (Ir) con trapz discretizamos el intervalo finamente:
N_puntos = 100000;

% Función anónima para calcular el error absoluto
error_abs = @(aprox, ref) abs(aprox - ref);

%% --- Comparación Caso 1A ---
x_grid_A = linspace(a_val_A, b_val_A, N_puntos);
Ir_A = trapz(x_grid_A, f_A(x_grid_A));

aprox_A = [rect_izq(f_A, a_val_A, b_val_A);
           rect_der(f_A, a_val_A, b_val_A);
           rect_medio(f_A, a_val_A, b_val_A);
           trapecio(f_A, a_val_A, b_val_A);
           simpson13(f_A, a_val_A, b_val_A)];

fprintf('\n=== COMPARACIÓN 1A: x^3 - 2x^2 + 1 ===\n');
fprintf('Valor de referencia (Ir con trapz): %.6f\n', Ir_A);
fprintf('Metodo               | Aproximacion | Error Absoluto\n');
fprintf('----------------------------------------------------\n');
metodos = {'Rectangulo Izq', 'Rectangulo Der', 'Rectangulo Med', 'Trapecio', 'Simpson 1/3'};
for i = 1:5
    fprintf('%-20s | %12.6f | %12.6e\n', metodos{i}, aprox_A(i), error_abs(aprox_A(i), Ir_A));
end

%% --- Comparación Caso 1B ---
x_grid_B = linspace(a_val_B, b_val_B, N_puntos);
Ir_B = trapz(x_grid_B, f_B(x_grid_B));

aprox_B = [rect_izq(f_B, a_val_B, b_val_B);
           rect_der(f_B, a_val_B, b_val_B);
           rect_medio(f_B, a_val_B, b_val_B);
           trapecio(f_B, a_val_B, b_val_B);
           simpson13(f_B, a_val_B, b_val_B)];

fprintf('\n=== COMPARACIÓN 1B: exp(x) ===\n');
fprintf('Valor de referencia (Ir con trapz): %.6f\n', Ir_B);
fprintf('Metodo               | Aproximacion | Error Absoluto\n');
fprintf('----------------------------------------------------\n');
for i = 1:5
    fprintf('%-20s | %12.6f | %12.6e\n', metodos{i}, aprox_B(i), error_abs(aprox_B(i), Ir_B));
end

%% --- Comparación Caso 1C ---
x_grid_C = linspace(a_val_C, b_val_C, N_puntos);
Ir_C = trapz(x_grid_C, f_C(x_grid_C));

aprox_C = [rect_izq(f_C, a_val_C, b_val_C);
           rect_der(f_C, a_val_C, b_val_C);
           rect_medio(f_C, a_val_C, b_val_C);
           trapecio(f_C, a_val_C, b_val_C);
           simpson13(f_C, a_val_C, b_val_C)];

fprintf('\n=== COMPARACIÓN 1C: cos(x^2 - 1) ===\n');
fprintf('Valor de referencia (Ir con trapz): %.6f\n', Ir_C);
fprintf('Metodo               | Aproximacion | Error Absoluto\n');
fprintf('----------------------------------------------------\n');
for i = 1:5
    fprintf('%-20s | %12.6f | %12.6e\n', metodos{i}, aprox_C(i), error_abs(aprox_C(i), Ir_C));
end



%%PROBLEMA 2
% Función a integrar e intervalo
f_2 = @(x) cos(x) - x.*sin(x);
inf_val = 1;
sup_val = 3;

% Valor exacto analítico: integral de d/dx (x*cos(x)) = cos(x) - x*sin(x)
I_exacto = sup_val * cos(sup_val) - inf_val * cos(inf_val);

% Valores de N a evaluar
valores_N = [2, 4, 8, 16, 32];

% Configurar formato largo para mostrar 15 decimales
format long

fprintf('Valor exacto analitico: %.15f\n\n', I_exacto);
fprintf('%-6s | %-20s | %-18s\n', 'N', 'Aproximacion', 'Error Absoluto');
fprintf('------------------------------------------------------------\n');

for N = valores_N
    I_aprox = integral_Milne_Compuesta(f_2, inf_val, sup_val, N);
    error_abs = abs(I_aprox - I_exacto);
    fprintf('%-6d | %-20.15f | %-18.6e\n', N, I_aprox, error_abs);
end

%% Fórmula Milne Compuesta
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
