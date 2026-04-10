clc; clear; close all;

%% 2. Sistemas de ecuaciones lineales: Resolver un sistema de 10x10 mediante:
% - Eliminación de Gauss
% - Factorización LU
% - Factorización QR

n = 10;

% Matriz del sistema y vector independiente
A = rand(n);
b = rand(n,1);

% Para evitar problemas de singularidad
A = A' * A + n * eye(n);

disp('Matriz A:');
disp(A);

disp('Vector b:');
disp(b);

%% 1. Eliminación de Gauss
tic;
x_gauss = eliminacion_gauss(A, b);
tiempo_gauss = toc;
residuo_gauss = norm(A * x_gauss - b);

disp('Solución por Eliminación de Gauss:');
disp(x_gauss);
fprintf('Tiempo Gauss: %e s\n', tiempo_gauss);
fprintf('Residuo Gauss: %e\n\n', residuo_gauss);

%% 2. Factorización LU
tic;
[L, U, P] = lu(A);
y_lu = L \ (P * b);
x_lu = U \ y_lu;
tiempo_lu = toc;
residuo_lu = norm(A * x_lu - b);

disp('Solución por LU:');
disp(x_lu);
fprintf('Tiempo LU: %e s\n', tiempo_lu);
fprintf('Residuo LU: %e\n\n', residuo_lu);

%% 3. Factorización QR
tic;
[Q, R] = qr(A);
x_qr = R \ (Q' * b);
tiempo_qr = toc;
residuo_qr = norm(A * x_qr - b);

disp('Solución por QR:');
disp(x_qr);
fprintf('Tiempo QR: %e s\n', tiempo_qr);
fprintf('Residuo QR: %e\n\n', residuo_qr);

%% Comparación
fprintf('================ COMPARACIÓN ================\n');
fprintf('Método\t\tTiempo (s)\t\tResiduo\n');
fprintf('Gauss\t\t%e\t%e\n', tiempo_gauss, residuo_gauss);
fprintf('LU\t\t%e\t%e\n', tiempo_lu, residuo_lu);
fprintf('QR\t\t%e\t%e\n', tiempo_qr, residuo_qr);
