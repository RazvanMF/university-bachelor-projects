pkg load statistics
# tpdf, tcdf -> functions for student(t) distribution
# tinv -> function for student(t) quantiles/percentages

#df - degrees of freedom for the student distribution (refers to the number of independent observations/elements -> e.g. 10 elements require 9 degrees of freedom)
df = input("Please give the degrees of freedom: ");
alpha = input("Please give alpha [0..1]: ");
beta = input("Please give beta [0..1]: ");

lb0_tcdf = tcdf(0, df)  # P(X <= 0)
ub0_tcdf = 1 - tcdf(0, df)  # P(X >= 0)

boundT_and = tcdf(1, df) - tcdf(-1, df)  # P(-1 <= X <= 1)
boundT_or = 1 - boundT_and  # P(X <= -1 or X >= 1)

# quantiles can be seen as percentages, and they are the INVERSE of the CDF
xT_alpha = tinv(alpha, df)  # P(X < xα) = P(X ≤ xα) = α (quantile of order α)
xT_beta = tinv(1 - beta, df)  # P (X > xβ) = P (X ≥ xβ) = β (quantile of order β)

#Also Gaussian bell distribution
plot_points = -3:0.1:3
plot(plot_points, tpdf(plot_points, df))  # mean is taken as 0 (average of all elements), standard deviation is 1

