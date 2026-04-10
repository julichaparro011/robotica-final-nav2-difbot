#include <iostream>
#include <vector>
#include <cmath>
#include <iomanip>
#include <random>

using namespace std;

typedef vector<double> Vec;
typedef vector<Vec> Mat;

const double EPS = 1e-12;

// --------- UTILIDADES ----------
Mat identidad(int n) {
    Mat I(n, Vec(n, 0.0));
    for (int i = 0; i < n; i++) I[i][i] = 1.0;
    return I;
}

void imprimirMatriz(const Mat& A, const string& nombre) {
    cout << nombre << ":\n";
    for (const auto& fila : A) {
        for (double x : fila) {
            cout << setw(12) << fixed << setprecision(6) << x << " ";
        }
        cout << "\n";
    }
    cout << "\n";
}

void imprimirVector(const Vec& v, const string& nombre) {
    cout << nombre << ":\n";
    for (double x : v) {
        cout << fixed << setprecision(10) << x << "\n";
    }
    cout << "\n";
}

double norma(const Vec& v) {
    double suma = 0.0;
    for (double x : v) suma += x * x;
    return sqrt(suma);
}

Vec resta(const Vec& a, const Vec& b) {
    int n = a.size();
    Vec r(n);
    for (int i = 0; i < n; i++) r[i] = a[i] - b[i];
    return r;
}

Vec multiplicar(const Mat& A, const Vec& x) {
    int n = A.size();
    Vec y(n, 0.0);
    for (int i = 0; i < n; i++)
        for (int j = 0; j < n; j++)
            y[i] += A[i][j] * x[j];
    return y;
}

double normaMatrizInfinito(const Mat& A) {
    double maxsuma = 0.0;
    for (const auto& fila : A) {
        double suma = 0.0;
        for (double x : fila) suma += fabs(x);
        if (suma > maxsuma) maxsuma = suma;
    }
    return maxsuma;
}

// --------- GAUSS-JORDAN PARA INVERSA ----------
Mat inversa(Mat A) {
    int n = A.size();
    Mat I = identidad(n);

    for (int i = 0; i < n; i++) {
        int pivote = i;
        for (int j = i + 1; j < n; j++) {
            if (fabs(A[j][i]) > fabs(A[pivote][i])) pivote = j;
        }

        if (fabs(A[pivote][i]) < EPS) {
            throw runtime_error("La matriz no es invertible.");
        }

        swap(A[i], A[pivote]);
        swap(I[i], I[pivote]);

        double diag = A[i][i];
        for (int j = 0; j < n; j++) {
            A[i][j] /= diag;
            I[i][j] /= diag;
        }

        for (int k = 0; k < n; k++) {
            if (k != i) {
                double factor = A[k][i];
                for (int j = 0; j < n; j++) {
                    A[k][j] -= factor * A[i][j];
                    I[k][j] -= factor * I[i][j];
                }
            }
        }
    }

    return I;
}

double numeroCondicion(const Mat& A) {
    Mat Ainv = inversa(A);
    return normaMatrizInfinito(A) * normaMatrizInfinito(Ainv);
}

// --------- ELIMINACION DE GAUSS ----------
Vec sustitucionAtras(const Mat& U, const Vec& b) {
    int n = b.size();
    Vec x(n, 0.0);

    for (int i = n - 1; i >= 0; i--) {
        double suma = 0.0;
        for (int j = i + 1; j < n; j++) {
            suma += U[i][j] * x[j];
        }
        if (fabs(U[i][i]) < EPS) {
            throw runtime_error("Division por pivote casi nulo.");
        }
        x[i] = (b[i] - suma) / U[i][i];
    }
    return x;
}

Vec eliminacionGauss(Mat A, Vec b) {
    int n = A.size();

    for (int k = 0; k < n - 1; k++) {
        int pivote = k;
        for (int i = k + 1; i < n; i++) {
            if (fabs(A[i][k]) > fabs(A[pivote][k])) pivote = i;
        }

        if (fabs(A[pivote][k]) < EPS) {
            throw runtime_error("La matriz es singular o casi singular.");
        }

        swap(A[k], A[pivote]);
        swap(b[k], b[pivote]);

        for (int i = k + 1; i < n; i++) {
            double factor = A[i][k] / A[k][k];
            for (int j = k; j < n; j++) {
                A[i][j] -= factor * A[k][j];
            }
            b[i] -= factor * b[k];
        }
    }

    return sustitucionAtras(A, b);
}

// --------- MATRIZ DE HILBERT ----------
Mat hilbert(int n) {
    Mat H(n, Vec(n));
    for (int i = 0; i < n; i++) {
        for (int j = 0; j < n; j++) {
            H[i][j] = 1.0 / (i + j + 1.0);
        }
    }
    return H;
}

// --------- MAIN ----------
int main() {
    try {
        int n = 10;

        Mat A = hilbert(n);
        Vec x_real(n, 1.0);
        Vec b = multiplicar(A, x_real);

        double condA = numeroCondicion(A);

        imprimirMatriz(A, "Matriz A (Hilbert)");
        cout << scientific << "Numero de condicion de A: " << condA << "\n\n";

        // Sistema original
        Vec x_original = eliminacionGauss(A, b);
        double error_original = norma(resta(x_original, x_real));
        double residuo_original = norma(resta(multiplicar(A, x_original), b));

        imprimirVector(x_original, "Solucion con sistema original");
        cout << "Error respecto a la solucion exacta: " << error_original << "\n";
        cout << "Residuo original: " << residuo_original << "\n\n";

        // Perturbacion pequena
        random_device rd;
        mt19937 gen(rd());
        normal_distribution<> dist(0.0, 1.0);

        Vec delta(n);
        for (int i = 0; i < n; i++) {
            delta[i] = 1e-7 * dist(gen);
        }

        Vec b_perturbado(n);
        for (int i = 0; i < n; i++) {
            b_perturbado[i] = b[i] + delta[i];
        }

        Vec x_perturbado = eliminacionGauss(A, b_perturbado);
        double error_perturbado = norma(resta(x_perturbado, x_real));
        double residuo_perturbado = norma(resta(multiplicar(A, x_perturbado), b_perturbado));

        imprimirVector(x_perturbado, "Solucion con perturbacion en b");
        cout << "Error con perturbacion: " << error_perturbado << "\n";
        cout << "Residuo perturbado: " << residuo_perturbado << "\n\n";

        double cambio_b = norma(delta) / norma(b);
        double cambio_x = norma(resta(x_perturbado, x_original)) / norma(x_original);

        cout << "Cambio relativo en b: " << cambio_b << "\n";
        cout << "Cambio relativo en x: " << cambio_x << "\n\n";

        cout << "=== ANALISIS ===\n";
        cout << "La matriz de Hilbert es mal condicionada, por lo que pequenas perturbaciones\n";
        cout << "en b pueden provocar cambios grandes en la solucion.\n";
        cout << "Esto muestra que el problema es sensible numericamente.\n";

    } catch (const exception& e) {
        cerr << "Error: " << e.what() << endl;
    }

    return 0;
}
