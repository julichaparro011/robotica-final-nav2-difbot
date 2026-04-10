%Método de la Posición Falsa
%Juliana Chaparro y Camilo Cárdenas
clear; clc;
A = csvread("senal_irregular_compleja_10_ciclos.csv");
X = A(:,1);
Y = A(:,2);
[X, idx] = sort(X);
Y = Y(idx);
f = @(x) interp1(X, Y, x, "linear");
k0 = find(Y == 0, 1, "first");
if ~isempty(k0)
  raiz_aprox = X(k0);
  fprintf("Raíz aproximada: %.10f\n", raiz_aprox);
  fprintf("Iteraciones: %d\n", 0);
  fprintf("Error final: %.10e\n", 0);
  fprintf("f(raíz): %.10e\n", f(raiz_aprox));
  return;
end
tolerancia = 1e-6;
maxit = 100;
c_anterior = a;
c = a;
cont = 0;
error = Inf;
while (cont < maxit) && (error > tolerancia)
  cont = cont + 1;
  fa = f(a);
  fb = f(b);
  if abs(fb - fa) < eps
    break;
  end
  c  = ((a*fb) - (b*fa)) / (fb - fa);
  fc = f(c);
  if cont == 1
    error = abs(c - c_anterior);
  else
    error = abs((c - c_anterior) / c);
  end
  c_anterior = c;
  if fc == 0
    error = 0;
    break;
  end
  if fa * fc < 0
    b = c;
  else
    a = c;
  end
end




