import pandas as pd

# Leer el archivo CSV
df = pd.read_csv("accdata.csv")

# Guardar cada columna por separado
fecha = df["Date"]
hora = df["Time"]
ax = df["accel_x"]
ay = df["accel_y"]
az = df["accel_z"]

# Mostrar las primeras filas
print("Fecha:")
print(fecha.head())

print("\nHora:")
print(hora.head())

print("\nAceleración X:")
print(ax.head())

print("\nAceleración Y:")
print(ay.head())

print("\nAceleración Z:")
print(az.head())
