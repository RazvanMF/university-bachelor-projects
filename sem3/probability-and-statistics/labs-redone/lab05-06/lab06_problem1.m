pkg load statistics

# variances seem to differ between 2 samples => vartest2 (Fisher test for ratio of the variances), two-tailed (either different or the same)
#     if H is 0 for the given significance value alpha, then the null hypothesis is not rejected, and the variances are equal
#     if H is 1, then the null hypothesis is rejected, and the variances are different
#     if left-tailed, we'd assume that variance1 < variance2
#     if right-tailed, we'd assume that variance1 > variance2

# on average, blank1 does less/more/different as blank2 => ttest2 (Student t test for mean comparisons, when sigma is unknown)
#     left-tailed => blank1 does less than blank2, H0(null hypothesis) would be that they are equal, H1(alt. hypothesis) would be that they are different (<)
#     right-tailed => blank1 does more than blank2, H0(null hypothesis) would be that they are equal, H1(alt. hypothesis) would be that they are different (>)
#     left-tailed => blank1 does different than blank2, H0(null hypothesis) would be that they are equal, H1(alt. hypothesis) would be that they are different (<>)
#     H = 0 => null hypothesis
#     H = 1 => alternative hypothesis

# comparing a mean to a given number => ttest (Student t test for mean comparisons, when sigma is unknown)

X = [7 7 4 5 9 9 4 12 8 1 8 7 3 13 2 1 17 7 12 5 6 2 1 13 14 10 2 4 9 11 3 5 12 6 10 7];
n = length(X);
sigma = 5;
alpha = input('Please insert the significance level: ');

# a. Assuming that past experience indicates that σ = 5, at the 5% significance level,
# does the data suggest that the standard is met? What about at 1%? (standard is 8.5)

# standard is met if and only if mean >= 8.5 (left-tailed test for mean comparisons, on 1 sample, with sigma known => ztest)
# => the alternative hypothesis is mean < 8.5

[H, PVAL, CI, ZVALUE] = ztest(X, 8.5, sigma, "alpha", alpha, "tail", "left");

# H -> 0 or 1, shows null hypothesis rejection (0 - not rejected, 1 - rejected)
# CI -> confidence interval for the given significance level
# PVAL -> how likely it is that the data could have occurred under the null hypothesis
# ZVALUE -> observed value of the test statistic

# RR -> rejection region, get the quantiles for the given test, or in other words, not CI

left_quantile = norminv(alpha);
# inexistent, but the right quantile would've been norminv(1 - alpha) ?
RR = [-inf, left_quantile];

printf("---INFO ON A---\n");
printf("H is %d\n", H);
if (H == 0)
  printf("The null hypothesis is not rejected, the standard is met. (mean(X) >= 8.5)\n");
else
  printf("The null hypothesis is rejected, the standard is not met. (mean(X) < 8.5)\n");
endif
# printf("The confidence interval for the chosen significance level %4.3f is [%4.3f, %4.3f]\n", alpha, CI)
printf("The rejection region for the left-tailed test is [%4.3f, %4.3f]\n", RR);
printf("Chances that the data could have occurred under the null hypothesis: %4.3f\n", PVAL);
printf("The observed value of the test statistic: %4.3f\n", ZVALUE);


# for b, we need to check if the data exceeds 5.5 on average => check for alternative, right-tailed ttest (null would mean does not exceed)
[H, PVAL, CI, STATS] = ttest(X, 5.5, 'alpha', alpha, 'tail', 'right');
right_quantile = tinv(1 - alpha, STATS.df);  # also -tinv(alpha)
RR = [right_quantile, inf];

printf("---INFO ON B---\n");
printf("H is %d\n", H);
if (H == 0)
  printf("The null hypothesis is not rejected, the file size is not exceeded. (mean(X) <= 5.5)\n");
else
  printf("The null hypothesis is rejected, the file size is exceeded. (mean(X) > 5.5)\n");
endif
# printf("The confidence interval for the chosen significance level %4.3f is [%4.3f, %4.3f]\n", alpha, CI)
printf("The rejection region for the right-tailed test is [%4.3f, %4.3f]\n", RR);
printf("Chances that the data could have occurred under the null hypothesis: %4.3f\n", PVAL);
printf("The observed value of the test statistic: %4.3f\n", STATS.tstat);






