pkg load statistics

# -------------------------------------------------------------------
#   In statistics, the standard deviation is a measure of the amount of variation of a random variable expected about its mean.
# A low standard deviation indicates that the values tend to be close to the mean (also called the expected value) of the set,
# while a high standard deviation indicates that the values are spread out over a wider range.
#   Standard deviation may be abbreviated SD, and is most commonly represented in mathematical texts
# and equations by the lower case Greek letter σ (sigma)

#   The confidence interval is the range of values that you expect your estimate to fall
# between a certain percentage of the time if you run your experiment again or re-sample the population in the same way.
#   The confidence level is the percentage of times you expect to reproduce an estimate
# between the upper and lower bounds of the confidence interval, and is set by the alpha value (significance level)  (1 - alpha).
#   A confidence interval is the mean of your estimate plus and minus the variation in that estimate.
# This is the range of values you expect your estimate to fall between if you redo your test, within a certain level of confidence.
#   Confidence, in statistics, is another way to describe probability.
# For example, if you construct a confidence interval with a 95% confidence level,
# you are confident that 95 out of 100 times the estimate will fall between the upper and lower values specified by the confidence interval.
# -------------------------------------------------------------------

X = [7 7 4 5 9 9 4 12 8 1 8 7 3 13 2 1 17 7 12 5 6 2 1 13 14 10 2 4 9 11 3 5 12 6 10 7]
n = length(X)
sigma = 0.05  # theoretical standard deviation

# alpha = significance level
# 1 - alpha = confidence level

one_minus_alpha = input("Please insert the confidence level (0..1): ")
alpha = 1 - one_minus_alpha

m1 = mean(X) - (sigma / sqrt(n)) * (norminv(1 - alpha/2, 0, 1));
m2 = mean(X) - (sigma / sqrt(n)) * (norminv(alpha/2, 0, 1));

# -> X barred = mean of x;
# -> sigma = theoretical standard deviation, given
# -> sqrt(n) = length of n under square root (ofc)
# -> quantiles -> refer to the normal distribution (when sigma given) of mean 0 and standard deviation 1 (quantiles are found w/ the ___inv() functions)

printf("The confidence interval for the theoretical mean, when sigma is known, is (m1, m2) = (%4.3f, %4.3f)\n", m1, m2);



n1 = mean(X) - (std(X) / sqrt(n)) * (tinv(1 - alpha/2, n - 1));
n2 = mean(X) - (std(X) / sqrt(n)) * (tinv(alpha/2, n - 1));

# -> X barred = mean of x
# -> s = sample standard deviation, when sigma(theoretical) is not given, calculated by the std() function
# -> sqrt(n) = length of n under square root (ofc)
# -> quantiles -> refer to the student t distribution (when sigma not given), with n-1 degrees of freedom (quantiles are found w/ the ___inv() functions)

printf("The confidence interval for the theoretical mean, w/o sigma, is (n1, n2) = (%4.3f, %4.3f)\n", n1, n2);



# variance is standard deviation squared! (var = std^2)

v1 = ( ((n-1) * var(X)) / chi2inv( (1-alpha/2), n - 1) );
v2 = ( ((n-1) * var(X)) / chi2inv( (alpha/2), n - 1) );

# -> n-1 = length of x - 1
# -> s^2 = selection variance (computed w/ var() function)
# -> quantiles -> refer to the chi2 distribution (for population variance), with n-1 degrees of freedom (quantiles are found w/ the ___inv() functions)

printf("The confidence interval for the variance is (v1, v2) = (%4.3f, %4.3f)\n", v1, v2);

# since variance is standard deviation squared, we can get the standard deviation interval by square rooting the variance

s1 = sqrt(v1)
s2 = sqrt(v2)

printf("The confidence interval for the standard deviation is (s1, s2) = (%4.3f, %4.3f)\n", s1, s2);


