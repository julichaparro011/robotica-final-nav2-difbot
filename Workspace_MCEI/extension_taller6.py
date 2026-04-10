import math
import pandas as pd

# =========================================
# Cargar datos
# =========================================
data = pd.read_csv("multivariable_1000.csv")

Vdata = data["Voltaje_V"]
Idata = data["Corriente_A"]
Tdata = data["Temperatura_C"]

I0 = Idata.mean()
T0 = Tdata.mean()

a = Vdata.min()
b = Vdata.max()

# Coeficientes dados
beta0 = 47.4503
beta1 = 5.1016
beta2 = 12.5219
beta3 = -0.8359

def P(V):
    return beta0 + beta1 * V + beta2 * I0 + beta3 * T0

def golden_section(f, a, b, tol=1e-6, max_iter=200):
    gr = (math.sqrt(5) - 1) / 2
    c = b - gr * (b - a)
    d = a + gr * (b - a)
    fc = f(c)
    fd = f(d)
    it = 0

    while abs(b - a) > tol and it < max_iter:
        if fc < fd:
            b = d
            d = c
            fd = fc
            c = b - gr * (b - a)
            fc = f(c)
        else:
            a = c
            c = d
            fc = fd
            d = a + gr * (b - a)
            fd = f(d)
        it += 1

    xopt = (a + b) / 2
    return xopt, f(xopt), it

def brent_method(f, a, b, tol=1e-6, max_iter=200):
    x = (a + b) / 2.0
    w = x
    v = x
    fx = f(x)
    fw = fx
    fv = fx
    d = 0.0
    e = 0.0

    for it in range(1, max_iter + 1):
        xm = 0.5 * (a + b)
        tol1 = tol * abs(x) + 1e-12
        tol2 = 2.0 * tol1

        if abs(x - xm) <= (tol2 - 0.5 * (b - a)):
            return x, fx, it

        accepted = False

        if abs(e) > tol1:
            r = (x - w) * (fx - fv)
            q = (x - v) * (fx - fw)
            p = (x - v) * q - (x - w) * r
            q = 2.0 * (q - r)

            if q > 0:
                p = -p
            q = abs(q)

            etemp = e
            e = d

            if abs(p) < abs(0.5 * q * etemp) and p > q * (a - x) and p < q * (b - x):
                d = p / q
                u = x + d
                if (u - a < tol2) or (b - u < tol2):
                    d = math.copysign(tol1, xm - x)
                accepted = True

        if not accepted:
            if x >= xm:
                e = a - x
            else:
                e = b - x
            d = 0.3819660 * e

        if abs(d) >= tol1:
            u = x + d
        else:
            u = x + math.copysign(tol1, d if d != 0 else 1)

        fu = f(u)

        if fu <= fx:
            if u >= x:
                a = x
            else:
                b = x
            v, fv = w, fw
            w, fw = x, fx
            x, fx = u, fu
        else:
            if u < x:
                a = u
            else:
                b = u

            if fu <= fw or w == x:
                v, fv = w, fw
                w, fw = u, fu
            elif fu <= fv or v == x or v == w:
                v, fv = u, fu

    return x, fx, max_iter

xg_max, _, itg_max = golden_section(lambda V: -P(V), a, b)
xb_max, _, itb_max = brent_method(lambda V: -P(V), a, b)

xg_min, _, itg_min = golden_section(lambda V: P(V), a, b)
xb_min, _, itb_min = brent_method(lambda V: P(V), a, b)

print("\n========== RESULTADOS ==========")
print(f"I promedio = {I0:.6f} A")
print(f"T promedio = {T0:.6f} C")
print(f"Intervalo de V = [{a:.6f}, {b:.6f}]\n")

print("--- SEGMENTO AUREO ---")
print(f"Voltaje de maxima potencia = {xg_max:.10f} V")
print(f"Potencia maxima = {P(xg_max):.10f} W")
print(f"Iteraciones max = {itg_max}\n")

print(f"Voltaje de minima potencia = {xg_min:.10f} V")
print(f"Potencia minima = {P(xg_min):.10f} W")
print(f"Iteraciones min = {itg_min}\n")

print("--- BRENT ---")
print(f"Voltaje de maxima potencia = {xb_max:.10f} V")
print(f"Potencia maxima = {P(xb_max):.10f} W")
print(f"Iteraciones max = {itb_max}\n")

print(f"Voltaje de minima potencia = {xb_min:.10f} V")
print(f"Potencia minima = {P(xb_min):.10f} W")
print(f"Iteraciones min = {itb_min}\n")

print("--- SOLUCION TEORICA ---")
print(f"Como beta1 = {beta1:.4f} > 0, la funcion es creciente en V.")
print(f"Maximo teorico en V = {b:.10f}")
print(f"Minimo teorico en V = {a:.10f}")
print(f"Pmax teorica = {P(b):.10f} W")
print(f"Pmin teorica = {P(a):.10f} W")
