#include <iostream>
#include <cmath>
#include <iomanip>
#include <limits>

double f(double x) {
    return x * std::exp(-x) - 0.1;
}

int main() {
    double a = 0.0;
    double b = 2.0;

    double tolerancia = 1e-6;
    int maxit = 100;

    double c_anterior = a;
    double c = a;
    int cont = 0;
    double error = std::numeric_limits<double>::infinity();

    while ((cont < maxit) && (error > tolerancia)) {
        cont = cont + 1;

        double fa = f(a);
        double fb = f(b);

        c = ((a * fb) - (b * fa)) / (fb - fa);
        double fc = f(c);

        if (cont == 1) {
            error = std::fabs(c - c_anterior);
        } else {
            error = std::fabs((c - c_anterior) / c);
        }
        c_anterior = c;

        if (fc == 0.0) {
            error = 0.0;
            break;
        }

        if (fa * fc < 0.0) {
            b = c;
        } else {
            a = c;
        }
    }

    double raiz_aprox = c;
    double error_final = error;

    std::cout << std::fixed << std::setprecision(10);
    std::cout << "Raíz aproximada: " << raiz_aprox << "\n";
    std::cout << "Iteraciones: " << cont << "\n";
    std::cout << std::scientific << std::setprecision(10);
    std::cout << "Error final: " << error_final << "\n";
    std::cout << "f(raíz): " << f(raiz_aprox) << "\n";

    return 0;
}

