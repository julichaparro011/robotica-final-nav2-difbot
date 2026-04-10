#include <iostream>
#include <fstream>
#include <sstream>
#include <vector>
#include <algorithm>
#include <cmath>
#include <iomanip>
#include <string>
#include <stdexcept>
#include <gsl/gsl_roots.h>
#include <gsl/gsl_errno.h>

using std::vector;
using std::string;

static vector<vector<double>> csvread_like_octave(const string& filename) {
    std::ifstream fin(filename);
    if (!fin.is_open()) throw std::runtime_error("No pude abrir el archivo: " + filename);

    vector<vector<double>> xraw;
    string line;

    while (std::getline(fin, line)) {
        if (line.empty()) continue;
        for (char &c : line) if (c == ';') c = ',';

        std::stringstream ss(line);
        string s1, s2;
        if (!std::getline(ss, s1, ',')) continue;
        if (!std::getline(ss, s2, ',')) continue;

        try {
            double a = std::stod(s1);
            double b = std::stod(s2);
            xraw.push_back({a, b});
        } catch (...) {
            continue;
        }
    }

    if (xraw.size() < 2) throw std::runtime_error("El CSV debe tener al menos 2 filas numéricas.");
    return xraw;
}

static vector<double> interp1_linear(const vector<double>& xt, const vector<double>& xy, const vector<double>& x) {
    vector<double> f;
    f.reserve(x.size());

    size_t j = 0;
    for (double xq : x) {
        while (j + 1 < xt.size() && xt[j + 1] < xq) j++;

        if (xq <= xt.front()) {
            f.push_back(xy.front());
        } else if (xq >= xt.back()) {
            f.push_back(xy.back());
        } else {
            while (j + 1 < xt.size() && xt[j + 1] < xq) j++;
            double x0 = xt[j], x1 = xt[j + 1];
            double y0 = xy[j], y1 = xy[j + 1];
            double t = (xq - x0) / (x1 - x0);
            f.push_back(y0 + t * (y1 - y0));
        }
    }
    return f;
}

static int sign_octave(double v) {
    if (v > 0.0) return 1;
    if (v < 0.0) return -1;
    return 0;
}

struct LinParams { double a, b, fa, fb; };

static double f_lin(double t, void* p) {
    auto* par = static_cast<LinParams*>(p);
    double a = par->a, b = par->b, fa = par->fa, fb = par->fb;
    double s = (t - a) / (b - a);
    return fa + (fb - fa) * s;
}

static double gsl_falsepos_root(double a, double b, double fa, double fb, double tol) {
    gsl_function F;
    LinParams params{a, b, fa, fb};
    F.function = &f_lin;
    F.params = &params;

    const gsl_root_fsolver_type* T = gsl_root_fsolver_falsepos;
    gsl_root_fsolver* s = gsl_root_fsolver_alloc(T);

    gsl_root_fsolver_set(s, &F, a, b);

    int status = GSL_CONTINUE;
    int iter = 0, max_iter = 100;
    double r = 0.0;

    while (status == GSL_CONTINUE && iter < max_iter) {
        iter++;
        status = gsl_root_fsolver_iterate(s);
        r = gsl_root_fsolver_root(s);
        a = gsl_root_fsolver_x_lower(s);
        b = gsl_root_fsolver_x_upper(s);
        status = gsl_root_test_interval(a, b, 0.0, tol);
    }

    gsl_root_fsolver_free(s);
    return r;
}

int main() {
    try {
        gsl_set_error_handler_off();

        vector<vector<double>> xraw = csvread_like_octave("senal_irregular_compleja_10_ciclos.csv");

        vector<double> xt, xy;
        xt.reserve(xraw.size());
        xy.reserve(xraw.size());
        for (const auto& row : xraw) {
            xt.push_back(row[0]);
            xy.push_back(row[1]);
        }

        double dt = 0.001;
        vector<double> x;
        for (double t = xt.front(); t <= xt.back() + 0.5 * dt; t += dt) x.push_back(t);

        vector<double> f = interp1_linear(xt, xy, x);

        double tol = 1e-12;

        vector<int> sg(f.size());
        for (size_t i = 0; i < f.size(); ++i) sg[i] = sign_octave(f[i]);

        vector<int> idx_zero;
        for (size_t i = 0; i < f.size(); ++i) {
            if (std::abs(f[i]) <= tol) idx_zero.push_back((int)i);
        }

        vector<int> idx_bracket;
        for (size_t i = 0; i + 1 < sg.size(); ++i) {
            if ((long long)sg[i] * (long long)sg[i + 1] < 0) idx_bracket.push_back((int)i);
        }

        vector<double> t_roots(idx_bracket.size(), 0.0);
        for (size_t k = 0; k < idx_bracket.size(); ++k) {
            int i = idx_bracket[k];
            double a  = x[i];
            double b  = x[i + 1];
            double fa = f[i];
            double fb = f[i + 1];
            t_roots[k] = gsl_falsepos_root(a, b, fa, fb, tol);
        }

        vector<double> t_zero_exact;
        t_zero_exact.reserve(idx_zero.size());
        for (int id : idx_zero) t_zero_exact.push_back(x[id]);

        vector<double> t_all;
        t_all.reserve(t_roots.size() + t_zero_exact.size());
        t_all.insert(t_all.end(), t_roots.begin(), t_roots.end());
        t_all.insert(t_all.end(), t_zero_exact.begin(), t_zero_exact.end());
        std::sort(t_all.begin(), t_all.end());

        vector<double> t_unique;
        for (size_t i = 0; i < t_all.size(); ++i) {
            if (t_unique.empty() || std::abs(t_all[i] - t_unique.back()) > 10.0 * tol) {
                t_unique.push_back(t_all[i]);
            }
        }

        int n = (int)t_unique.size();
        int m = 20;

        vector<int> bin(n);
        for (int i = 1; i <= n; ++i) {
            double val = (double)i * (double)m / (double)n;
            int b = (int)std::ceil(val);
            if (b < 1) b = 1;
            if (b > m) b = m;
            bin[i - 1] = b;
        }

        vector<double> y(m, 0.0), sum(m, 0.0);
        vector<int> cnt(m, 0);

        for (int i = 0; i < n; ++i) {
            int b = bin[i] - 1;
            sum[b] += t_unique[i];
            cnt[b] += 1;
        }
        for (int j = 0; j < m; ++j) y[j] = (cnt[j] > 0) ? (sum[j] / (double)cnt[j]) : 0.0;

        std::cout << std::fixed << std::setprecision(12);
        std::cout << "Instantes de cruce por cero (t):\n";
        for (int j = 0; j < m; ++j) std::cout << y[j] << "\n";

        vector<double> dz;
        for (int j = 0; j + 1 < m; ++j) dz.push_back(y[j + 1] - y[j]);

        double mean_dz = 0.0;
        for (double v : dz) mean_dz += v;
        mean_dz = dz.empty() ? 0.0 : (mean_dz / (double)dz.size());

        double T = 2.0 * mean_dz;

        std::cout << "Periodo aproximado en segundos:\n";
        std::cout << T << "\n";

    } catch (const std::exception& e) {
        std::cerr << "Error: " << e.what() << "\n";
        return 1;
    }
    return 0;
}
