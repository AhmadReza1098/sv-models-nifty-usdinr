#' ----
#' title " Case Studies on Volatility Models"
#' ---

###################################################
# Installing and loading require libraries
###################################################

install.packages("quantmod")
install.packages("stochvol")

# Loading required libraries
library(quantmod)
library(stochvol)

###################################################
# Details of Data
###################################################

# Deifine the date range
start_date <- as.Date("2015-01-01")
end_date <- as.Date("2024-12-31")

# Get NIFTY 50 data
getSymbols("^NSEI", src = "yahoo", from = start_date,to = end_date)
nifty <- Cl(NSEI)

# Get USD/INR data
getSymbols("INR=X", src = "yahoo", from = start_date, to = end_date)
usdinr <- Cl(`INR=X`)

###################################################
# Preparing data for estimation
###################################################

# Calculating daily log retuns
nifty_returns <- dailyReturn(nifty, type = "log")
usdinr_returns <- dailyReturn(usdinr, type = "log")

# Merge the data into one dataset
returns_data <- merge(nifty_returns, usdinr_returns, all = FALSE)

# Add the date column to the merged data
rdd <- data.frame(
  Date = index(returns_data), # Extract dates
  coredata(returns_data)      # Extract returns values
)

# Changing the column name
colnames(rdd) <- c("Date", "NIFTY_Returns", "USDINR_Returns")

rdd <- as.xts(rdd)

###################################################
# Visualization of data
###################################################

# Visualize the log returns 
par(mfrow = c(2, 1))
plot(rdd$NIFTY_Returns, main = "Daily Log Returns: NIFTY 50", col = "blue",ylab = "Returns")
plot(rdd$USDINR_Returns, main = "Daily Log Returns: USD/INR", col = "red", ylab = "Returns")

###################################################
# Estimating sv Model
###################################################

# Fit SV model for NIFTY 50
sv_fit_nifty <- svsample(rdd$NIFTY_Returns)
summary(sv_fit_nifty)

# --------- Interpretation Summary Block ---------
# The SV model finds persistent, strongly clustered volatility in NIFTY returns
# - Volatility is low on average (exp(mu/2) = 0.84% daily), but highly persistent (phi ≈ 0.97)
# - Volatility of volatility (sigma) is moderate, showing volatility can change but does so gradually.
# - All parameter estimates robust and in line with financial theory for returns.
# - Effective sample sizes (ESS) show convergence/MCMC quality is acceptable; may wish to run a longer chain for phi and sigma.


# Fit sv model for USD?INR
sv_fit_usdinr <- svsample(rdd$USDINR_Returns)
summary(sv_fit_usdinr)

# ----- Summary Interpretation -----
# - The USD/INR returns have a relatively low unconditional daily volatility (~0.31%).
# - Volatility is very persistent (phi ≈ 0.97), meaning shocks to volatility decay slowly and volatility clustering is strong.
# - Moderate volatility of volatility (sigma ≈ 0.225) shows that the volatility process itself varies over time but changes steadily.
# - The SV model is appropriate to capture the time-varying nature of USD/INR volatility.



###################################################
# Diagnostics & Model Fit
###################################################

# Plot ACF of standarized residuals
par(mfrow = c(1, 2))
acf(residuals(sv_fit_nifty, main = "ACF of Residuals (NIFTY)"))
acf(residuals(sv_fit_usdinr, main = "ACF of Residuals (USD/INR"))

# Interpretation
# model seems quite good fit, do not hav more acf/pacf problems 

# Model Fit
# Plot of standard residuals
myresid <- resid(sv_fit_nifty)
plot(myresid, rdd$NIFTY_Returns)

# Residual Plot shows no more patterns, no problem of heteroskedasticity 
# the Q-Q plot(origianl) diversion from the line shows the problem of non-normality or autocorrelation
# the Q-Q plot (std resid) show except few points it is evrywhere perfectly fit, no autocorrelation

# Q-Q plot for residuals
par(mfrow = c(1, 2))
qqnorm(residuals(sv_fit_nifty), main = "QQ plot (NIFTY)")
qqline(residuals(sv_fit_nifty), col = "red")


###################################################
# Forecasting
###################################################

# Predict 10 steps ahead
pred <- predict(sv_fit_nifty, 10)

# visualize the predicted distributions
plot(pred, lwd = 1)

# plot the latent volatilities and some forecasts
plot(sv_fit_nifty, forecast = pred)
# it shows quite reasonable fit

# Visualize the estimated volatilites
volplot(sv_fit_nifty, forecast = 100, dates = index(rdd))
# the estimated volatility follows the quite similar patterns

# Final Interpretation
# it seems that model is quite good fit in our case
