#include <iostream>
#include <fstream>
#include <sstream>
#include <string>
#include <vector>
#include <cmath>
#include <tuple>
#include <iomanip>
#include <limits>

using namespace std;

double beta0 = 47.4503;
double beta1 = 5.1016;
double beta2 = 12.5219;
double beta3 = -0.8359;

double I0 = 0.0;
double T0 = 0.0;

double P(double V) {
    return beta0 + beta1 * V + beta2 * I0 + beta3 * T0;
}

tuple<double, double, int> golden_section(double a, double b, bool maximize, double tol = 1e-6, int maxIter = 200) {
    auto f = [&](double x) {
        return maximize ? -P(x) : P(x);
    };

    double gr = (sqrt(5.0) - 1.0) / 2.0;
    double c = b - gr * (b - a);
    double d = a + gr * (b - a);
    double fc = f(c);
    double fd = f(d);

    int iter = 0;
    while (fabs(b - a) > tol && iter < maxIter) {
        if (fc < fd) {
            b = d;
            d = c;
            fd = fc;
            c = b - gr * (b - a);
            fc = f(c);
        } else {
            a = c;
            c = d;
            fc = fd;
            d = a + gr * (b - a);
            fd = f(d);
        }
        iter++;
    }

    double xopt = (a + b) / 2.0;
    return {xopt, f(xopt), iter};
}

tuple<double, double, int> brent_method(double a, double b, bool maximize, double tol = 1e-6, int maxIter = 200) {
    auto f = [&](double x) {
        return maximize ? -P(x) : P(x);
    };

    double x = (a + b) / 2.0;
    double w = x, v = x;
    double fx = f(x), fw = fx, fv = fx;
    double d = 0.0, e = 0.0;

    for (int iter = 1; iter <= maxIter; iter++) {
        double xm = 0.5 * (a + b);
        double tol1 = tol * fabs(x) + 1e-12;
        double tol2 = 2.0 * tol1;

        if (fabs(x - xm) <= (tol2 - 0.5 * (b - a))) {
            return {x, fx, iter};
        }

        bool accepted = false;

        if (fabs(e) > tol1) {
            double r = (x - w) * (fx - fv);
            double q = (x - v) * (fx - fw);
            double p = (x - v) * q - (x - w) * r;
            q = 2.0 * (q - r);

            if (q > 0.0) p = -p;
            q = fabs(q);

            double etemp = e;
            e = d;

            if (fabs(p) < fabs(0.5 * q * etemp) && p > q * (a - x) && p < q * (b - x)) {
                d = p / q;
                double u = x + d;
                if ((u - a < tol2) || (b - u < tol2)) {
                    d = copysign(tol1, xm - x);
                }
                accepted = true;
            }
        }

        if (!accepted) {
            if (x >= xm) e = a - x;
            else e = b - x;
            d = 0.3819660 * e;
        }

        double u;
        if (fabs(d) >= tol1) u = x + d;
        else u = x + copysign(tol1, (d != 0.0 ? d : 1.0));

        double fu = f(u);

        if (fu <= fx) {
            if (u >= x) a = x;
            else b = x;

            v = w; fv = fw;
            w = x; fw = fx;
            x = u; fx = fu;
        } else {
            if (u < x) a = u;
            else b = u;

            if (fu <= fw || w == x) {
                v = w; fv = fw;
                w = u; fw = fu;
            } else if (fu <= fv || v == x || v == w) {
                v = u; fv = fu;
            }
        }
    }

    return {x, fx, maxIter};
}

int main() {
    ifstream file("multivariable_1000.csv");
    if (!file.is_open()) {
        cerr << "No se pudo abrir multivariable_1000.csv\n";
        return 1;
    }

    string line;
    getline(file, line);

    double vmin = numeric_limits<double>::max();
    double vmax = numeric_limits<double>::lowest();
    double sumI = 0.0, sumT = 0.0;
    int n = 0;

    while (getline(file, line)) {
        stringstream ss(line);
        string item;
        vector<double> values;

        while (getline(ss, item, ',')) {
            values.push_back(stod(item));
        }

        if (values.size() >= 4) {
            double V = values[0];
            double I = values[1];
            double T = values[2];

            if (V < vmin) vmin = V;
            if (V > vmax) vmax = V;

            sumI += I;
            sumT += T;
            n++;
        }
    }

    file.close();

    I0 = sumI / n;
    T0 = sumT / n;

    auto [xg_max, fg_max, itg_max] = golden_section(vmin, vmax, true);
    auto [xb_max, fb_max, itb_max] = brent_method(vmin, vmax, true);

    auto [xg_min, fg_min, itg_min] = golden_section(vmin, vmax, false);
    auto [xb_min, fb_min, itb_min] = brent_method(vmin, vmax, false);

    cout << fixed << setprecision(10);

    cout << "\n========== RESULTADOS ==========\n";
    cout << "I promedio = " << I0 << " A\n";
    cout << "T promedio = " << T0 << " C\n";
    cout << "Intervalo de V = [" << vmin << ", " << vmax << "]\n\n";

    cout << "--- SEGMENTO AUREO ---\n";
    cout << "Voltaje de maxima potencia = " << xg_max << " V\n";
    cout << "Potencia maxima = " << P(xg_max) << " W\n";
    cout << "Iteraciones max = " << itg_max << "\n\n";

    cout << "Voltaje de minima potencia = " << xg_min << " V\n";
    cout << "Potencia minima = " << P(xg_min) << " W\n";
    cout << "Iteraciones min = " << itg_min << "\n\n";

    cout << "--- BRENT ---\n";
    cout << "Voltaje de maxima potencia = " << xb_max << " V\n";
    cout << "Potencia maxima = " << P(xb_max) << " W\n";
    cout << "Iteraciones max = " << itb_max << "\n\n";

    cout << "Voltaje de minima potencia = " << xb_min << " V\n";
    cout << "Potencia minima = " << P(xb_min) << " W\n";
    cout << "Iteraciones min = " << itb_min << "\n\n";

    cout << "--- SOLUCION TEORICA ---\n";
    cout << "Como beta1 = " << beta1 << " > 0, la funcion es creciente en V.\n";
    cout << "Maximo teorico en V = " << vmax << "\n";
    cout << "Minimo teorico en V = " << vmin << "\n";
    cout << "Pmax teorica = " << P(vmax) << " W\n";
    cout << "Pmin teorica = " << P(vmin) << " W\n";

    return 0;
}
