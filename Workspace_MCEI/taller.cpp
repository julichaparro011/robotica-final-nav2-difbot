#include <iostream>
#include <vector>
#include <cmath>
#include <iomanip>
#include <chrono>
#include <random>

using namespace std;
using namespace std::chrono;

typedef vector<double> Vec;
typedef vector<Vec> Mat;

const int n = 10;
const double EPS = 1e-12;

// ---------------- UTILIDADES ----------------
Mat identidad(int n) {
    Mat I(n, Vec(n, 0.0));
    for (int i = 0; i < n; i++) I[i][i] = 1.0;
    return I;
}

Mat transpuesta(const Mat& A) {
    int f = A.size(), c = A[0].size();
    Mat T(c, Vec(f));
    for (int i = 0; i < f; i++)
        for (int j = 0; j < c; j++)
            T[j][i] = A[i][j];
    return T;
}

Mat multiplicar(const Mat& A, const Mat& B) {
    int f = A.size(), m = B.size(), c = B[0].size();
    Mat C(f, Vec(c, 0.0));
    for (int i = 0; i < f; i++)
        for (int k = 0; k < m; k++)
            for (int j = 0; j < c; j++)
                C[i][j] += A[i][k] * B[k][j];
    return C;
}

Vec multiplicar(const Mat& A, const Vec& x) {
    int f = A.size(), c = A[0].size();
    Vec y(f, 0.0);
    for (int i = 0; i < f; i++)
        for (int j = 0; j < c; j++)
            y[i] += A[i][j] * x[j];
    return y;
}

double norma(const Vec& v) {
    double suma = 0.0;
    for (double val : v) suma += val * val;
    return sqrt(suma);
}

Vec resta(const Vec& a, const Vec& b) {
    int m = a.size();
    Vec r(m);
    for (int i = 0; i < m; i++) r[i] = a[i] - b[i];
    return r;
}

void imprimirMatriz(const Mat& A, const string& nombre) {
    cout << nombre << ":\n";
    for (const auto& fila : A) {
        for (double val : fila)
            cout << setw(10) << fixed << setprecision(4) << val << " ";
        cout << "\n";
    }
    cout << "\n";
}

void imprimirVector(const Vec& v, const string& nombre) {
    cout << nombre << ":\n";
    for (double val : v)
        cout << fixed << setprecision(6) << val << "\n";
    cout << "\n";
}

// ---------------- SUSTITUCIONES ----------------
Vec sustitucionAdelante(const Mat& L, const Vec& b) {
    int n = b.size();
    Vec y(n, 0.0);
    for (int i = 0; i < n; i++) {
        double suma = 0.0;
        for (int j = 0; j < i; j++)
            suma += L[i][j] * y[j];
        y[i] = (b[i] - suma) / L[i][i];
    }
    return y;
}

Vec sustitucionAtras(const Mat& U, const Vec& b) {
    int n = b.size();
    Vec x(n, 0.0);
    for (int i = n - 1; i >= 0; i--) {
        double suma = 0.0;
        for (int j = i + 1; j < n; j++)
            suma += U[i][j] * x[j];
        x[i] = (b[i] - suma) / U[i][i];
    }
    return x;
}

// ---------------- 1. ELIMINACION DE GAUSS ----------------
Vec eliminacionGauss(Mat A, Vec b) {
    int n = A.size();

    for (int k = 0; k < n - 1; k++) {
        int pivote = k;
        for (int i = k + 1; i < n; i++) {
            if (fabs(A[i][k]) > fabs(A[pivote][k])) {
                pivote = i;
            }
        }

        if (fabs(A[pivote][k]) < EPS) {
            throw runtime_error("La matriz es singular o casi singular.");
        }

        if (pivote != k) {
            swap(A[k], A[pivote]);
            swap(b[k], b[pivote]);
        }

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

// ---------------- 2. FACTORIZACION LU ----------------
void factorizacionLU(const Mat& A, Mat& L, Mat& U) {
    int n = A.size();
    L = identidad(n);
    U = Mat(n, Vec(n, 0.0));

    for (int i = 0; i < n; i++) {
        for (int k = i; k < n; k++) {
            double suma = 0.0;
            for (int j = 0; j < i; j++)
                suma += L[i][j] * U[j][k];
            U[i][k] = A[i][k] - suma;
        }

        for (int k = i + 1; k < n; k++) {
            double suma = 0.0;
            for (int j = 0; j < i; j++)
                suma += L[k][j] * U[j][i];

            if (fabs(U[i][i]) < EPS) {
                throw runtime_error("Pivote nulo en LU.");
            }

            L[k][i] = (A[k][i] - suma) / U[i][i];
        }
    }
}

Vec resolverLU(const Mat& A, const Vec& b) {
    Mat L, U;
    factorizacionLU(A, L, U);
    Vec y = sustitucionAdelante(L, b);
    return sustitucionAtras(U, y);
}

// ---------------- 3. FACTORIZACION QR (Gram-Schmidt) ----------------
double productoPunto(const Vec& a, const Vec& b) {
    double suma = 0.0;
    for (size_t i = 0; i < a.size(); i++) suma += a[i] * b[i];
    return suma;
}

Vec getColumna(const Mat& A, int col) {
    int n = A.size();
    Vec v(n);
    for (int i = 0; i < n; i++) v[i] = A[i][col];
    return v;
}

void setColumna(Mat& A, int col, const Vec& v) {
    int n = A.size();
    for (int i = 0; i < n; i++) A[i][col] = v[i];
}

void factorizacionQR(const Mat& A, Mat& Q, Mat& R) {
    int n = A.size();
    Q = Mat(n, Vec(n, 0.0));
    R = Mat(n, Vec(n, 0.0));

    for (int j = 0; j < n; j++) {
        Vec v = getColumna(A, j);

        for (int i = 0; i < j; i++) {
            Vec qi = getColumna(Q, i);
            R[i][j] = productoPunto(qi, getColumna(A, j));
            for (int k = 0; k < n; k++) {
                v[k] -= R[i][j] * qi[k];
            }
        }

        R[j][j] = norma(v);
        if (fabs(R[j][j]) < EPS) {
            throw runtime_error("La matriz no permite una QR estable.");
        }

        for (int k = 0; k < n; k++) {
            Q[k][j] = v[k] / R[j][j];
        }
    }
}

Vec resolverQR(const Mat& A, const Vec& b) {
    Mat Q, R;
    factorizacionQR(A, Q, R);

    Mat Qt = transpuesta(Q);
    Vec y = multiplicar(Qt, b);
    return sustitucionAtras(R, y);
}

// ---------------- GENERACION DEL SISTEMA ----------------
Mat generarMatrizSPD(int n) {
    random_device rd;
    mt19937 gen(rd());
    uniform_real_distribution<> dis(0.0, 1.0);

    Mat M(n, Vec(n));
    for (int i = 0; i < n; i++)
        for (int j = 0; j < n; j++)
            M[i][j] = dis(gen);

    Mat Mt = transpuesta(M);
    Mat A = multiplicar(Mt, M);

    for (int i = 0; i < n; i++) {
        A[i][i] += n;
    }

    return A;
}

Vec generarVector(int n) {
    random_device rd;
    mt19937 gen(rd());
    uniform_real_distribution<> dis(0.0, 1.0);

    Vec b(n);
    for (int i = 0; i < n; i++) b[i] = dis(gen);
    return b;
}

// ---------------- MAIN ----------------
int main() {
    try {
        Mat A = generarMatrizSPD(n);
        Vec b = generarVector(n);

        imprimirMatriz(A, "Matriz A");
        imprimirVector(b, "Vector b");

        // Gauss
        auto inicio_gauss = high_resolution_clock::now();
        Vec x_gauss = eliminacionGauss(A, b);
        auto fin_gauss = high_resolution_clock::now();
        double tiempo_gauss = duration<double>(fin_gauss - inicio_gauss).count();
        double residuo_gauss = norma(resta(multiplicar(A, x_gauss), b));

        cout << "Solucion por Eliminacion de Gauss:\n";
        imprimirVector(x_gauss, "x_gauss");
        cout << "Tiempo Gauss: " << scientific << tiempo_gauss << " s\n";
        cout << "Residuo Gauss: " << residuo_gauss << "\n\n";

        // LU
        auto inicio_lu = high_resolution_clock::now();
        Vec x_lu = resolverLU(A, b);
        auto fin_lu = high_resolution_clock::now();
        double tiempo_lu = duration<double>(fin_lu - inicio_lu).count();
        double residuo_lu = norma(resta(multiplicar(A, x_lu), b));

        cout << "Solucion por LU:\n";
        imprimirVector(x_lu, "x_lu");
        cout << "Tiempo LU: " << scientific << tiempo_lu << " s\n";
        cout << "Residuo LU: " << residuo_lu << "\n\n";

        // QR
        auto inicio_qr = high_resolution_clock::now();
        Vec x_qr = resolverQR(A, b);
        auto fin_qr = high_resolution_clock::now();
        double tiempo_qr = duration<double>(fin_qr - inicio_qr).count();
        double residuo_qr = norma(resta(multiplicar(A, x_qr), b));

        cout << "Solucion por QR:\n";
        imprimirVector(x_qr, "x_qr");
        cout << "Tiempo QR: " << scientific << tiempo_qr << " s\n";
        cout << "Residuo QR: " << residuo_qr << "\n\n";

        // Comparacion
        cout << "================ COMPARACION ================\n";
        cout << "Metodo\t\tTiempo (s)\t\tResiduo\n";
        cout << "Gauss\t\t" << tiempo_gauss << "\t" << residuo_gauss << "\n";
        cout << "LU\t\t" << tiempo_lu << "\t" << residuo_lu << "\n";
        cout << "QR\t\t" << tiempo_qr << "\t" << residuo_qr << "\n";

    } catch (const exception& e) {
        cerr << "Error: " << e.what() << endl;
    }

    return 0;
}
