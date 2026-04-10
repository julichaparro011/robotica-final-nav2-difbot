%Método de la Posición Falsa
%Juliana Chaparro Álvarez
clear; clc;

f = @(x) x.*exp(-x) - 0.1;
a = 0;
b = 2;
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

% Resultados
raiz_aprox = c;
error_final = error;
fprintf("Raíz aproximada: %.10f\n", raiz_aprox);
fprintf("Iteraciones: %d\n", cont);
fprintf("Error final: %.10e\n", error_final);
fprintf("f(raíz): %.10e\n", f(raiz_aprox));

