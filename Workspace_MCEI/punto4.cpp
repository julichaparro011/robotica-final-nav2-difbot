#include <iostream>
#include <iomanip>
#include <Eigen/Dense>
#include <chrono>

using namespace std;
using namespace Eigen;
using namespace std::chrono;

int main() {
    int n = 6;
    MatrixXd A(n, n);

    // Matriz de Hilbert
    for (int i = 0; i < n; i++) {
        for (int j = 0; j < n; j++) {
            A(i, j) = 1.0 / (i + j + 1.0);
        }
    }

    cout << "Matriz A:\n" << A << "\n\n";

    // 1. Inversa directa
    auto inicio_directa = high_resolution_clock::now();
    MatrixXd A_inv_directa = A.inverse();
    auto fin_directa = high_resolution_clock::now();
    double tiempo_directa = duration<double>(fin_directa - inicio_directa).count();
    double error_directa = (MatrixXd::Identity(n, n) - A * A_inv_directa).norm();

    cout << "Inversa por metodo directo:\n" << A_inv_directa << "\n\n";
    cout << scientific;
    cout << "Tiempo inversa directa: " << tiempo_directa << " s\n";
    cout << "Error ||I - A*A_inv|| (directa): " << error_directa << "\n\n";

    // 2. Inversa por QR
    auto inicio_qr = high_resolution_clock::now();
    HouseholderQR<MatrixXd> qr(A);
    MatrixXd Q = qr.householderQ() * MatrixXd::Identity(n, n);
    MatrixXd R = qr.matrixQR().topLeftCorner(n, n).template triangularView<Upper>();
    MatrixXd A_inv_qr = R.inverse() * Q.transpose();
    auto fin_qr = high_resolution_clock::now();
    double tiempo_qr = duration<double>(fin_qr - inicio_qr).count();
    double error_qr = (MatrixXd::Identity(n, n) - A * A_inv_qr).norm();

    cout << "Inversa por QR:\n" << A_inv_qr << "\n\n";
    cout << "Tiempo inversa QR: " << tiempo_qr << " s\n";
    cout << "Error ||I - A*A_inv|| (QR): " << error_qr << "\n\n";

    // 3. Inversa por SVD
    auto inicio_svd = high_resolution_clock::now();
    JacobiSVD<MatrixXd> svd(A, ComputeThinU | ComputeThinV);
    VectorXd singularValues = svd.singularValues();
    MatrixXd S_inv = MatrixXd::Zero(n, n);

    for (int i = 0; i < singularValues.size(); i++) {
        if (singularValues(i) > 1e-12) {
            S_inv(i, i) = 1.0 / singularValues(i);
        }
    }

    MatrixXd A_inv_svd = svd.matrixV() * S_inv * svd.matrixU().transpose();
    auto fin_svd = high_resolution_clock::now();
    double tiempo_svd = duration<double>(fin_svd - inicio_svd).count();
    double error_svd = (MatrixXd::Identity(n, n) - A * A_inv_svd).norm();

    cout << "Inversa por SVD:\n" << A_inv_svd << "\n\n";
    cout << "Tiempo inversa SVD: " << tiempo_svd << " s\n";
    cout << "Error ||I - A*A_inv|| (SVD): " << error_svd << "\n\n";

    // Comparacion final
    cout << "=============== COMPARACION ===============\n";
    cout << "Metodo\t\tTiempo (s)\t\tError\n";
    cout << "Directo\t\t" << tiempo_directa << "\t" << error_directa << "\n";
    cout << "QR\t\t" << tiempo_qr << "\t" << error_qr << "\n";
    cout << "SVD\t\t" << tiempo_svd << "\t" << error_svd << "\n\n";

    cout << "=== ANALISIS ===\n";
    cout << "El metodo directo suele ser rapido, pero puede ser sensible al mal condicionamiento.\n";
    cout << "QR ofrece mayor estabilidad numerica que la inversion directa.\n";
    cout << "SVD es normalmente el metodo mas estable cuando la matriz esta mal condicionada.\n";

    return 0;
}
