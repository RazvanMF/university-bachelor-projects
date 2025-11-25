pkg load statistics
# normpdf, normcdf -> functions for normal distribution
# norminv -> function for normal quantiles/percentages

alpha = input("Please give alpha [0..1]: ");
beta = input("Please give beta [0..1]: ");

lb0_ncdf = normcdf(0)  # P(X <= 0)
ub0_ncdf = 1 - normcdf(0)  # P(X >= 0)

boundN_and = normcdf(1) - normcdf(-1)  # P(-1 <= X <= 1)
boundN_or = 1 - boundN_and  # P(X <= -1 or X >= 1)

# quantiles can be seen as percentages, and they are the INVERSE of the CDF
xN_alpha = norminv(alpha)  # P(X < xα) = P(X ≤ xα) = α (quantile of order α)
xN_beta = norminv(1 - beta)  # P (X > xβ) = P (X ≥ xβ) = β (quantile of order β)

# Gaussian bell distribution

plot_points = -3:0.1:3
plot(plot_points, normpdf(plot_points))  # mean is taken as 0 (average of all elements), standard deviation is 1

