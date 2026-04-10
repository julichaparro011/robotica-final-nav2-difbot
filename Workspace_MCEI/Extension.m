function Extension()
    clc; clear; close all;

    % =========================================
    % Cargar datos desde CSV
    % =========================================
    data = csvread('multivariable_1000.csv', 1, 0);

    Vdata = data(:,1);
    Idata = data(:,2);
    Tdata = data(:,3);

    % Promedios automáticos
    I0 = mean(Idata);
    T0 = mean(Tdata);

    % Intervalo automático
    a = min(Vdata);
    b = max(Vdata);

    % Coeficientes dados
    beta0 = 47.4503;
    beta1 = 5.1016;
    beta2 = 12.5219;
    beta3 = -0.8359;

    % Modelo P(V) con I y T fijas en sus promedios
    P = @(V) beta0 + beta1.*V + beta2*I0 + beta3*T0;

    tol = 1e-6;
    maxIter = 200;

    % Para máximo: minimizar -P(V)
    [xg_max, ~, itg_max] = golden_section(@(V) -P(V), a, b, tol, maxIter);
    [xb_max, ~, itb_max] = brent_method(@(V) -P(V), a, b, tol, maxIter);

    % Para mínimo: minimizar P(V)
    [xg_min, ~, itg_min] = golden_section(@(V) P(V), a, b, tol, maxIter);
    [xb_min, ~, itb_min] = brent_method(@(V) P(V), a, b, tol, maxIter);

    fprintf('\n========== RESULTADOS ==========\n');
    fprintf('I promedio = %.6f A\n', I0);
    fprintf('T promedio = %.6f C\n', T0);
    fprintf('Intervalo de V = [%.6f, %.6f]\n\n', a, b);

    fprintf('--- SEGMENTO AUREO ---\n');
    fprintf('Voltaje de maxima potencia = %.10f V\n', xg_max);
    fprintf('Potencia maxima = %.10f W\n', P(xg_max));
    fprintf('Iteraciones max = %d\n\n', itg_max);

    fprintf('Voltaje de minima potencia = %.10f V\n', xg_min);
    fprintf('Potencia minima = %.10f W\n', P(xg_min));
    fprintf('Iteraciones min = %d\n\n', itg_min);

    fprintf('--- BRENT ---\n');
    fprintf('Voltaje de maxima potencia = %.10f V\n', xb_max);
    fprintf('Potencia maxima = %.10f W\n', P(xb_max));
    fprintf('Iteraciones max = %d\n\n', itb_max);

    fprintf('Voltaje de minima potencia = %.10f V\n', xb_min);
    fprintf('Potencia minima = %.10f W\n', P(xb_min));
    fprintf('Iteraciones min = %d\n\n', itb_min);

    fprintf('--- SOLUCION TEORICA ---\n');
    fprintf('Como beta1 = %.4f > 0, la funcion es creciente en V.\n', beta1);
    fprintf('Maximo teorico en V = %.10f\n', b);
    fprintf('Minimo teorico en V = %.10f\n', a);
    fprintf('Pmax teorica = %.10f W\n', P(b));
    fprintf('Pmin teorica = %.10f W\n', P(a));
end

function [xopt, fopt, iter] = golden_section(f, a, b, tol, maxIter)
    gr = (sqrt(5) - 1) / 2;
    c = b - gr * (b - a);
    d = a + gr * (b - a);
    fc = f(c);
    fd = f(d);
    iter = 0;

    while abs(b - a) > tol && iter < maxIter
        if fc < fd
            b = d;
            d = c;
            fd = fc;
            c = b - gr * (b - a);
            fc = f(c);
        else
            a = c;
            c = d;
            fc = fd;
            d = a + gr * (b - a);
            fd = f(d);
        end
        iter = iter + 1;
    end

    xopt = (a + b) / 2;
    fopt = f(xopt);
end

function [x, fx, iter] = brent_method(f, a, b, tol, maxIter)
    x = (a + b) / 2;
    w = x;
    v = x;
    fx = f(x);
    fw = fx;
    fv = fx;
    d = 0;
    e = 0;
    iter = 0;

    for k = 1:maxIter
        iter = k;
        xm = 0.5 * (a + b);
        tol1 = tol * abs(x) + 1e-12;
        tol2 = 2 * tol1;

        if abs(x - xm) <= (tol2 - 0.5 * (b - a))
            break;
        end

        accepted = false;

        if abs(e) > tol1
            r = (x - w) * (fx - fv);
            q = (x - v) * (fx - fw);
            p = (x - v) * q - (x - w) * r;
            q = 2 * (q - r);

            if q > 0
                p = -p;
            end
            q = abs(q);

            etemp = e;
            e = d;

            if abs(p) < abs(0.5 * q * etemp) && p > q * (a - x) && p < q * (b - x)
                d = p / q;
                u = x + d;
                if (u - a < tol2) || (b - u < tol2)
                    d = sign(xm - x) * tol1;
                end
                accepted = true;
            end
        end

        if ~accepted
            if x >= xm
                e = a - x;
            else
                e = b - x;
            end
            d = 0.3819660 * e;
        end

        if abs(d) >= tol1
            u = x + d;
        else
            u = x + sign(d + (d == 0)) * tol1;
        end

        fu = f(u);

        if fu <= fx
            if u >= x
                a = x;
            else
                b = x;
            end
            v = w; fv = fw;
            w = x; fw = fx;
            x = u; fx = fu;
        else
            if u < x
                a = u;
            else
                b = u;
            end

            if fu <= fw || w == x
                v = w; fv = fw;
                w = u; fw = fu;
            elseif fu <= fv || v == x || v == w
                v = u; fv = fu;
            end
        end
    end
end
