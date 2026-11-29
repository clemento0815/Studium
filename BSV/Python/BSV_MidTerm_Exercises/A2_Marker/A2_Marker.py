"""Rotating and Translating 3D Data"""

# author: Clemens Loher
# date: 2026-11-29

# Import standard packages
import matplotlib.pyplot as plt
import numpy as np
import pandas as pd
from scipy import signal


# Daten einlesen Funktion
def read_markers(Dateipfad):
    """Diese Funktion liest Daten ein und gibt sie als np-Array zurück"""
    df = pd.read_csv(Dateipfad, delimiter=";", header=None, skiprows=1, decimal=",")
    data_in = df.to_numpy()
    return data_in


def transform(points, angle_deg, translation):
    """Diese Funktion rotiert Punkte gegen den Uhrzeigersinn um die Z-Achse bei gegebenen Winkel und fügt einen Vektor für die Translation hinzu
    Diese Funktion gibt ein Array in der selben Form zurück"""
    angle_rad = np.deg2rad(angle_deg)
    Rotation = [
        [np.cos(angle_rad), -np.sin(angle_rad), 0],
        [np.sin(angle_rad), np.cos(angle_rad), 0],
        [0, 0, 1],
    ]
    Translation = [100, -50, 20]
    points_rotated = (Rotation @ points.T).T
    points_rotated_translated = points_rotated + Translation
    return points_rotated_translated


# Daten einlesen
Dateipfad = "markers.csv"
data = read_markers(Dateipfad)
print(data)

# Drehung und Translation durchführen
data_moved = transform
