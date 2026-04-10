clc; clear; close all;

%% 4. Inversa de matrices con metodo directo, QR y SVD

n = 6;

% Matriz de prueba (mal condicionada)
A = hilb(n);

disp('Matriz A:');
disp(A);

%% 1. Inversa directa
tic;
A_inv_directa = inv(A);
tiempo_directa = toc;

error_directa = norm(eye(n) - A * A_inv_directa);
fprintf('Tiempo inversa directa: %e s\n', tiempo_directa);
fprintf('Error ||I - A*A_inv|| (directa): %e\n\n', error_directa);

%% 2. Inversa por QR
tic;
[Q, R] = qr(A);
A_inv_qr = R \ Q';
tiempo_qr = toc;

error_qr = norm(eye(n) - A * A_inv_qr);
fprintf('Tiempo inversa QR: %e s\n', tiempo_qr);
fprintf('Error ||I - A*A_inv|| (QR): %e\n\n', error_qr);

%% 3. Inversa por SVD
tic;
[U, S, V] = svd(A);
S_inv = zeros(n);

for i = 1:n
    if S(i,i) > 1e-12
        S_inv(i,i) = 1 / S(i,i);
    end
end

A_inv_svd = V * S_inv * U';
tiempo_svd = toc;

error_svd = norm(eye(n) - A * A_inv_svd);
fprintf('Tiempo inversa SVD: %e s\n', tiempo_svd);
fprintf('Error ||I - A*A_inv|| (SVD): %e\n\n', error_svd);

%% Mostrar inversas
disp('Inversa por metodo directo:');
disp(A_inv_directa);

disp('Inversa por QR:');
disp(A_inv_qr);

disp('Inversa por SVD:');
disp(A_inv_svd);

%% Comparacion final
fprintf('=============== COMPARACION ===============\n');
fprintf('Metodo\t\tTiempo (s)\t\tError\n');
fprintf('Directo\t\t%e\t%e\n', tiempo_directa, error_directa);
fprintf('QR\t\t%e\t%e\n', tiempo_qr, error_qr);
fprintf('SVD\t\t%e\t%e\n', tiempo_svd, error_svd);

%% Analisis
fprintf('\n=== ANALISIS ===\n');
fprintf('El metodo directo suele ser rapido, pero puede ser sensible al mal condicionamiento.\n');
fprintf('QR ofrece mayor estabilidad al trabajar con matrices ortogonales.\n');
fprintf('SVD suele ser el metodo mas estable numericamente, especialmente en matrices mal condicionadas.\n');
