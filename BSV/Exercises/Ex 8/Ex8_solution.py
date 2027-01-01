"""header"""

# author: Clemens Loher
# date: 2026-12-17

# Import standard packages
import matplotlib.pyplot as plt
import numpy as np
import pandas as pd
from scipy import signal, stats

data_dir = "data"

# %% 1 Correlation Coefficients

# Read in the data (tab-separated; empty lines are skipped automatically)
co2_df = pd.read_csv(f"{data_dir}/historical_co2.csv", sep=r"\s+")
temp_df = pd.read_csv(f"{data_dir}/historical_temp.csv", sep=r"\s+")

# Columns are selected by position, so the exact column names don't matter:
# first column = age, last column = value
co2_df = co2_df.iloc[:, [0, -1]].dropna()  # remove rows with missing values
temp_df = temp_df.iloc[:, [0, -1]].dropna()

co2_age = co2_df.iloc[:, 0].to_numpy()  # [years before present]
co2 = co2_df.iloc[:, 1].to_numpy()  # [ppmv]
temp_age = temp_df.iloc[:, 0].to_numpy()
temp_F = temp_df.iloc[:, 1].to_numpy()  # deviation in Fahrenheit

# Convert to Celsius. These are temperature *deviations*, so the
# offset of 32 F cancels out, and only the factor 5/9 remains.
temp_C = temp_F * 5 / 9

# Plot temperature and CO2 as a function of time (two y-axes)
fig, ax1 = plt.subplots(figsize=(10, 5))
ax1.plot(temp_age / 1000, temp_C, color="C0", lw=0.8)
ax1.set_xlabel("Time [kyr before present]")
ax1.set_ylabel("Temperature deviation [°C]", color="C0")

ax2 = ax1.twinx()  # second y-axis, same x-axis
ax2.plot(co2_age / 1000, co2, color="C1", lw=0.8)
ax2.set_ylabel("CO2 [ppmv]", color="C1")

ax1.invert_xaxis()  # past on the left, present on the right
ax1.set_title("Temperature and CO2 over time")
plt.tight_layout()
plt.show()

# Suitable time range: only where BOTH data sets have values (overlap).
# Outside this range one of the two would have to be extrapolated.
t_start = max(co2_age.min(), temp_age.min())
t_end = min(co2_age.max(), temp_age.max())
step = 100  # [years]
common_time = np.arange(t_start, t_end, step)

# Interpolate both data sets to the common timeline
# (np.interp needs increasing x-values, so sort first)
co2_order = np.argsort(co2_age)
temp_order = np.argsort(temp_age)
co2_interp = np.interp(common_time, co2_age[co2_order], co2[co2_order])
temp_interp = np.interp(common_time, temp_age[temp_order], temp_C[temp_order])

print(f"Common time range: {t_start:.0f} - {t_end:.0f} years before present")

# Scatter plot of the interpolated data
plt.figure()
plt.plot(co2_interp, temp_interp, ".", ms=2)
plt.xlabel("CO2 [ppmv]")
plt.ylabel("Temperature deviation [°C]")
plt.title("Temperature vs CO2")

# Correlation coefficient and coefficient of determination
fit = stats.linregress(co2_interp, temp_interp)
r = fit.rvalue
r_squared = r**2

# Draw the regression line into the scatter plot
co2_line = np.array([co2_interp.min(), co2_interp.max()])
plt.plot(co2_line, fit.intercept + fit.slope * co2_line, color="C1")
plt.tight_layout()
plt.show()

print(f"Correlation coefficient r = {r:.3f}")
print(f"Coefficient of determination r^2 = {r_squared:.3f}")
print(f"Slope: {fit.slope:.3f} °C per ppmv CO2\n")

# Interpretation:
# r close to +1 -> strong positive linear relationship (more CO2, warmer).
# r^2 gives the fraction of the variance of the temperature that can be
# explained by a linear relationship with CO2 (e.g. r^2 = 0.7 -> 70 %).
# Important: a correlation does not prove causation! It only shows that
# the two parameters change together.

# %% 2 Line Fits

# Read in the emission data
em_df = pd.read_csv(f"{data_dir}/annual-co-emissions-by-region.csv")
value_col = em_df.columns[-1]  # last column = emissions (name not needed)

# Extract the world and Austrian data
region = em_df.groupby("Entity")
world = region.get_group("World")
austria = region.get_group("Austria")

# Plot the annual CO2 emissions vs the years
fig, axs = plt.subplots(2, 1, sharex=True, figsize=(8, 6))
axs[0].plot(world["Year"], world[value_col] / 1e9)
axs[0].set_ylabel("World [Gt]")
axs[0].set_title("Annual CO2 emissions")
axs[1].plot(austria["Year"], austria[value_col] / 1e6)
axs[1].set_ylabel("Austria [Mt]")
axs[1].set_xlabel("Year")
plt.tight_layout()
plt.show()

# Austrian data from the last 70 years
last_year = austria["Year"].max()
recent = austria[austria["Year"] > last_year - 70]
years = recent["Year"].to_numpy()
emissions = recent[value_col].to_numpy() / 1e6  # [Mt]

# Remove the offsets: the first data point becomes (0/0)
x = years - years[0]
y = emissions - emissions[0]

# Linear and quadratic fit
p_lin = np.polyfit(x, y, 1)  # [slope, intercept]
p_quad = np.polyfit(x, y, 2)  # [a, b, c] for a*x^2 + b*x + c
y_lin = np.polyval(p_lin, x)
y_quad = np.polyval(p_quad, x)

print(f"Linear fit:    y = {p_lin[0]:.3f} x + {p_lin[1]:.3f}")
print(f"Quadratic fit: y = {p_quad[0]:.5f} x^2 + {p_quad[1]:.3f} x + {p_quad[2]:.3f}")

# Plot original data, line, and quadratic curve
plt.figure()
plt.plot(x, y, "o", ms=3, label="Data")
plt.plot(x, y_lin, label="Linear fit")
plt.plot(x, y_quad, label="Quadratic fit")
plt.xlabel(f"Years since {years[0]}")
plt.ylabel(f"Emissions relative to {years[0]} [Mt]")
plt.title("Austrian CO2 emissions, last 70 years")
plt.legend()
plt.tight_layout()
plt.show()

# Residuals = data - fit
res_lin = y - y_lin
res_quad = y - y_quad

fig, axs = plt.subplots(2, 1, sharex=True, sharey=True, figsize=(8, 6))
axs[0].plot(x, res_lin, "o-", ms=3)
axs[0].axhline(0, color="gray", ls="dotted")
axs[0].set_ylabel("Residuals linear [Mt]")
axs[1].plot(x, res_quad, "o-", ms=3, color="C2")
axs[1].axhline(0, color="gray", ls="dotted")
axs[1].set_ylabel("Residuals quadratic [Mt]")
axs[1].set_xlabel(f"Years since {years[0]}")
plt.tight_layout()
plt.show()

# Interpretation:
# Linear fit: the residuals show a systematic pattern (an arc: negative at
# the ends, positive in the middle) -> a straight line does not describe
# the data well, because emissions rose first and are falling now.
# Quadratic fit: the arc disappears and the residuals become smaller, so
# the quadratic curve describes the overall trend better. But the residuals
# are still not random: there are humps around 1973 and 2005, i.e. real
# events (e.g. oil crisis, economic changes) that no simple polynomial captures.
