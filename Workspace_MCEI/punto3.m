clc; clear; close all;

%% 3. Condicionamiento numerico y estabilidad

n = 10;

% Matriz mal condicionada: Hilbert
A = hilb(n);

% Solucion exacta elegida
x_real = ones(n,1);

% Vector del sistema
b = A * x_real;

% Numero de condicion
cond_A = cond(A);

disp('Matriz A (Hilbert):');
disp(A);

fprintf('Numero de condicion de A: %e\n\n', cond_A);

%% Solucion con la matriz original
x_original = A \ b;
error_original = norm(x_original - x_real);
residuo_original = norm(A*x_original - b);

disp('Solucion con sistema original:');
disp(x_original);
fprintf('Error respecto a la solucion exacta: %e\n', error_original);
fprintf('Residuo original: %e\n\n', residuo_original);

%% Perturbacion pequena en b
delta = 1e-7 * randn(n,1);
b_perturbado = b + delta;

x_perturbado = A \ b_perturbado;
error_perturbado = norm(x_perturbado - x_real);
residuo_perturbado = norm(A*x_perturbado - b_perturbado);

disp('Solucion con perturbacion en b:');
disp(x_perturbado);
fprintf('Error con perturbacion: %e\n', error_perturbado);
fprintf('Residuo perturbado: %e\n\n', residuo_perturbado);

%% Cambio relativo
cambio_b = norm(delta) / norm(b);
cambio_x = norm(x_perturbado - x_original) / norm(x_original);

fprintf('Cambio relativo en b: %e\n', cambio_b);
fprintf('Cambio relativo en x: %e\n\n', cambio_x);

%% Analisis de estabilidad
fprintf('=== ANALISIS ===\n');
fprintf('La matriz de Hilbert es mal condicionada, por lo que pequenas perturbaciones\n');
fprintf('en el vector b pueden producir cambios grandes en la solucion x.\n');
fprintf('Un numero de condicion alto indica alta sensibilidad numerica.\n');
fprintf('Aunque el operador \\\\ es estable, la solucion sigue siendo sensible\n');
fprintf('debido al mal condicionamiento de la matriz.\n');
