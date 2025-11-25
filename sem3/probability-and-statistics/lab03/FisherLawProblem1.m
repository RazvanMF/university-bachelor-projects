# inequality - cdf - continuous
# equality - pdf

# fcdf(X, DF1, DF2)
  # X - argument of the function
  # DF1, DF2 - degrees of freedom (params)

m = input("First degree of freedom: ");
n = input("Second degree of freedom: ");
alpha = input("alpha [0..1]: ");
beta = input("beta [0..1]: ");

fcdf(0, m, n)
1-fcdf(0, m, n)
fcdf(1, m, n) - fcdf(-1, m, n)
1 - (fcdf(1, m, n) - fcdf(-1, m, n))

# quantiles => inv command
x_alpha = finv(alpha, m, n);
x_beta = finv(1-beta, m, n);


