#include <iostream>
#include <cmath>
#include <iomanip>
#include <limits>

#include <gsl/gsl_errno.h>
#include <gsl/gsl_roots.h>

double f(double x, void* params) {
    (void)params;
    return x * std::exp(-x) - 0.1;
}

int main() {
    gsl_function F;
    F.function = &f;
    F.params = nullptr;

    double a = 0.0;
    double b = 2.0;

    double tolerancia = 1e-6;
    int maxit = 100;

    double c_anterior = a;
    double c = a;
    int cont = 0;
    double error = std::numeric_limits<double>::infinity();

    const gsl_root_fsolver_type* T = gsl_root_fsolver_falsepos; // falsa posición
    gsl_root_fsolver* s = gsl_root_fsolver_alloc(T);

    gsl_root_fsolver_set(s, &F, a, b);

    while ((cont < maxit) && (error > tolerancia)) {
        cont = cont + 1;

        gsl_root_fsolver_iterate(s);

        c = gsl_root_fsolver_root(s);
        a = gsl_root_fsolver_x_lower(s);
        b = gsl_root_fsolver_x_upper(s);

        if (cont == 1) {
            error = std::fabs(c - c_anterior);
        } else {
            error = std::fabs((c - c_anterior) / c);
        }
        c_anterior = c;

        double fc = f(c, nullptr);
        if (fc == 0.0) {
            error = 0.0;
            break;
        }
    }

    gsl_root_fsolver_free(s);

    double raiz_aprox = c;
    double error_final = error;

    std::cout << std::fixed << std::setprecision(10);
    std::cout << "Raíz aproximada: " << raiz_aprox << "\n";
    std::cout << "Iteraciones: " << cont << "\n";
    std::cout << std::scientific << std::setprecision(10);
    std::cout << "Error final: " << error_final << "\n";
    std::cout << "f(raíz): " << (raiz_aprox * std::exp(-raiz_aprox) - 0.1) << "\n";

    return 0;
}

