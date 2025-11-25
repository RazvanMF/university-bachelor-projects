pkg load statistics
# fpdf, fcdf -> functions for fisher distribution
# finv -> function for fisher quantiles

df1 = input("Please give 1st degree of freedom: ");
df2 = input("Please give 2nd degree of freedom: ");
alpha = input("Please give alpha [0..1]: ");
beta = input("Please give beta [0..1]: ");

lb0_fcdf = fcdf(0, df1, df2)  # P(X <= 0)
ub0_fcdf = 1 - fcdf(0, df1, df2)  # P(X >= 0)

boundF_and = fcdf(1, df1, df2) - fcdf(-1, df1, df2)  # P(-1 <= X <= 1)
boundF_or = 1 - boundF_and  # P(X <= -1 or X >= 1)

# quantiles can be seen as percentages, and they are the INVERSE of the CDF
xF_alpha = finv(alpha, df1, df2)  # P(X < xα) = P(X ≤ xα) = α (quantile of order α)
xF_beta = finv(1 - beta, df1, df2)  # P (X > xβ) = P (X ≥ xβ) = β (quantile of order β)

plot_points = -3:0.1:3
plot(plot_points, fpdf(plot_points, df1, df2))


