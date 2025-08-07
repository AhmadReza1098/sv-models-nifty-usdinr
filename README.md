# sv-models-nifty-usdinr
Stochastic volatility modeling of NIFTY 50 and USD/INR daily returns (2015-2024) using Bayesian MCMC. Includes data processing, SV model estimation, diagnostics, and 10-step ahead volatility forecasting with clear interpretation and visualization.
# Stochastic Volatility Modeling: NIFTY 50 & USD/INR (2015-2024)

This repository contains an end-to-end R workflow for estimating and diagnosing Stochastic Volatility (SV) models on financial return series. We analyze daily log returns of the NIFTY 50 index and USD/INR exchange rate from 2015 to 2024 using Bayesian MCMC methods (`stochvol` package).

---

## Features

- Data download from Yahoo Finance for NIFTY 50 (^NSEI) and USD/INR (INR=X)
- Calculation of daily log returns and data preparation
- Estimation of SV models with MCMC sampling
- Summary and interpretation of key SV parameters:
  - Long-run volatility level (mu)
  - Volatility persistence (phi)
  - Volatility of volatility (sigma)
- Comprehensive diagnostics:
  - ACF of standardized residuals
  - Residual plots and Q-Q plots for normality checks
- Forecasting capabilities with 10-step ahead predictive distributions
- Clear visualizations of returns, residuals, latent volatility, and forecasts
- Interpretation emphasizing model fit and volatility dynamics

---

## Requirements

Install and load required packages:

install.packages(c("quantmod", "stochvol"))
library(quantmod)
library(stochvol)


---

## Usage

1. Run the script to load and preprocess data.
2. Estimate SV models for NIFTY 50 and USD/INR daily returns.
3. Inspect model summaries and diagnostics.
4. Generate forecasts and visualize predicted volatilities.

---

## Interpretation Highlights

- NIFTY 50 returns show moderate average daily volatility (~0.84%), highly persistent volatility (phi ~ 0.97), and moderate volatility fluctuations (sigma ~0.20).
- USD/INR returns display lower volatility (~0.31%), but equally persistent volatility clustering (phi ~ 0.97) and slightly higher volatility of volatility (sigma ~ 0.22).
- Residual diagnostics suggest no major autocorrelation issues.
- Forecasts demonstrate reasonable fit and provide insight into short-term volatility dynamics.

---

## References

- Jacquier, Polson, and Rossi (1994), "Bayesian Analysis of Stochastic Volatility Models"
- Kastner (2016), `stochvol` package documentation
- Yahoo Finance historical data

---

*Feel free to contribute or raise issues for improvements!*
