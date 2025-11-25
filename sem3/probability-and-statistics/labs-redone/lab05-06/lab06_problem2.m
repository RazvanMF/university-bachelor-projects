pkg load statistics

X1 = [22.4 21.7 24.5 23.4 21.6 23.3 22.4 21.6 24.8 20.0];
X2 = [17.7 14.8 19.6 19.6 12.1 14.8 15.4 12.6 14.0 12.2];
n1 = length(X1);
n2 = length(X2);

alpha = input("Please insert the significance level: ");

# variance difference => vartest2 (two tailed, checking for difference/equality)  (fisher)
# null hypothesis => the variances are the same
# alt. hypothesis => the variances seem to differ

[H, PVAL, CI, STATS] = vartest2(X1, X2, "alpha", alpha, "tail", "both")

q1 = finv(alpha/2, n1-1, n2-1);
q2 = finv(1-alpha/2, n2-1, n1-1);

RR = [-inf, q1, q2, inf];

printf("---INFO ON A---\n");
printf("H is %d\n", H);
if (H == 0)
  printf("The null hypothesis is not rejected, the variances are the same\n");
else
  printf("The null hypothesis is rejected, the variances seem to differ\n");
endif
printf("The confidence interval for the chosen significance level %4.3f is [%4.3f, %4.3f]\n", alpha, CI);
printf("The rejection region for the two-tailed test is [%4.3f, %4.3f] U [%4.3f, %4.3f]\n", RR);
printf("Chances that the data could have occurred under the null hypothesis: %4.3f\n", PVAL);
printf("The observed value of the test statistic: %4.3f\n", STATS.fstat);


# means difference, mean(X2) > mean(X1) alternative hypothesis => mean(X2) <= maan(X1) null hypothesis
# => ttest2

[H, PVAL, CI, STATS] = ttest2(X1, X2, "alpha", alpha, "tail", "right")
quantile = tinv(1-alpha, STATS.df);
RR = [quantile, inf];


printf("---INFO ON B---\n");
printf("H is %d\n", H);
if (H == 0)
  printf("The null hypothesis is not rejected, the gas mileage does NOT seem to be higher, on average, when premium gasoline is used\n");
else
  printf("The null hypothesis is rejected, the the gas mileage seems to be higher, on average, when premium gasoline is used\n");
endif
# printf("The confidence interval for the chosen significance level %4.3f is [%4.3f, %4.3f]\n", alpha, CI);
printf("The rejection region for the right-tailed test is [%4.3f, %4.3f]\n", RR);
printf("Chances that the data could have occurred under the null hypothesis: %4.3f\n", PVAL);
printf("The observed value of the test statistic: %4.3f\n", STATS.tstat);

