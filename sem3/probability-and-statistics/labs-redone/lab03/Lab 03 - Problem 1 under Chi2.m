pkg load statistics
# chi2pdf, chi2cdf -> functions for chi2 distribution
# chi2inv -> function for chi2 quantiles

df = input("Please give degrees of freedom: ");
alpha = input("Please give alpha [0..1]: ");
beta = input("Please give beta [0..1]: ");

lb0_c2cdf = chi2cdf(0, df)  # P(X <= 0)
ub0_c2cdf = 1 - chi2cdf(0, df)  # P(X >= 0)

boundC2_and = chi2cdf(1, df) - chi2cdf(-1, df)  # P(-1 <= X <= 1)
boundC2_or = 1 - boundC2_and  # P(X <= -1 or X >= 1)

# quantiles can be seen as percentages, and they are the INVERSE of the CDF
x_alpha = chi2inv(alpha, df)  # P(X < xα) = P(X ≤ xα) = α (quantile of order α)
x_beta = chi2inv(1 - beta, df)  # P (X > xβ) = P (X ≥ xβ) = β (quantile of order β)

plot_points = -3:0.1:3
plot(plot_points, chi2pdf(plot_points, df))


