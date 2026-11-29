"""Smoothing and Differentiating Knee Data"""

# author: Clemens Loher
# date: 2026-11-29

## Import standard packages
import matplotlib.pyplot as plt
import numpy as np
import pandas as pd
from scipy import signal


## Funktion Daten einlesen
def read_data(Dateipfad):
    """Liest die Daten aus einer txt Datei ein und gibt Zeitvektor und Winkelvektor zurück"""
    Data_in = np.loadtxt(Dateipfad, skiprows=4, delimiter="\t")
    time = Data_in[:, 0]
    angle = Data_in[:, 1]
    return time, angle


## Daten einlesen
Dateipfad = "knee_angle.txt"
time, angle = read_data(Dateipfad)

## Daten glätten mit SavGol
smoothed_angle = signal.savgol_filter(angle, window_length=21, polyorder=3)

## Ableitung
dt = time[1] - time[0]
velocity = signal.savgol_filter(angle, window_length=21, polyorder=3, deriv=1, delta=dt)

## Maximale Geschwindigkeit berechnen
maximum_velocity = np.max(velocity)

## Zeit für der maximalen Geschwindigkeit berechnen
time_maximum_velocity = np.argmax(velocity)
# time_maximum_velocity = np.where(maximum_velocity == velocity)[0][0]
print(time_maximum_velocity)

## Ergebnis herausschreiben
print(
    f"Maximum angular velocity {maximum_velocity:5.1f} at {time[time_maximum_velocity]:4.2f}"
)
out_file = "knee_results.txt"
with open(out_file, "w") as fh:
    fh.write(
        f"Maximum angular velocity {maximum_velocity:5.1f}deg/s at {time[time_maximum_velocity]:4.2f}\n"
    )


## Plotten
fig, ax1 = plt.subplots(2, 1, figsize=(10, 5))
# oberer Plot: Winkel
ax1[0].plot(time, angle, ".", label="angle")
ax1[0].plot(time, smoothed_angle, label="angle smoothed")
ax1[0].set_xlabel("Time [s]")
ax1[0].set_ylabel("Knee angle [deg]", color="b")
ax1[0].legend()
# ax1[0].tick_params(axis="y", labelcolor="b")
ax1[0].set_title("Knee angle")

# unterer Plot: Geschwindigkeit
ax1[1].plot(time, velocity, "b-", label="Velocity")
ax1[1].plot(
    time[time_maximum_velocity],
    velocity[time_maximum_velocity],
    "r*",
    ms=10,
    label="maximum",
)
ax1[1].set_xlabel("Time [s]")
ax1[1].set_ylabel("Velocity [deg/s]", color="b")
ax1[1].tick_params(axis="y", labelcolor="b")
ax1[1].legend()
ax1[1].set_title("Velocity")

fig.suptitle("Knee flexion during walking")
plt.tight_layout()
plt.savefig("knee_velocity.png", dpi=600)
plt.show()
