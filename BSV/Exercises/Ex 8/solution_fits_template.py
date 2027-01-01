# author:	Thomas Haslwanter
# date:		Dec-2026
# Import the standard packages
import numpy as np
import matplotlib.pyplot as plt
import pandas as pd
from scipy import stats
import pingouin as pg


def use_polyfit(recent: int) -> tuple:
    """Line Fits with 'polyfit'
    The data are taken from
    from: https://ourworldindata.org/co2-emissions

    Parameters
    ----------
    recent : how many years are taken into consideration for the fit

    Returns
    -------
    world : pd.DataFrame, with the world-data
    austria : pd.DataFrame, with the Austria-data
    """

    # Get the data

    # Get the groups (e.g. 'Austria')
    region = df.groupby("Entity")

    world = region.get_group("World")
    austria = region.get_group("Austria")

    # Plot them, just to see what they are like

    # Analyze the global emissions

    # Extract the last few years

    # Make the linear and a quadratic fit

    # Put the values for the fits in a 'directory' ...
    fitted = {}
    fitted["x"] = np.linspace(x_fit.min(), x_fit.max(), len(x_fit))
    fitted["linear"] = np.polyval(p_line, x_fit)

    # ...and plot them over the data

    return world, austria


if __name__ == "__main__":
    correlation()  # Ex 1
    recent = -70
    (world, austria) = use_polyfit(recent)  # Ex 2
