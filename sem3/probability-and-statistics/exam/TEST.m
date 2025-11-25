pkg load statistics

A = [1021 980 1017 988 1005 998 1014 985 995 1004 1030 1015 995 1023];  # supplier A's water bottle weights
B = [1070 970 993 1013 1006 1002 1014 997 1002 1010 975];  # supplier B's water bottle weights
nA = length(A); # the length of the vector A, obviously
nB = length(B); # the length of the vector B, indeed

printf("---PROBLEM A---\n5 percent significance level, check if the population variances differ\n");

# population variances are checked w/ the vartest2 fisher-based test.
#     two-tailed, we check for equality or difference in both sides (either greater or smaller)
# H0 (null hypothesis) is that the variances might be equal
# H1 (alternate hypothesis) is that the variances are most likely different

alpha = 0.05;  # significance level, given by the problem statement at "a" (confidence level is 0.95 in this case, given at "b")

[H, PVAL, CI, STATS] = vartest2(A, B, 'alpha', alpha, 'tail', 'both');
# H -> 0 or 1, shows null hypothesis rejection (0 - not rejected, 1 - rejected)
# PVAL -> how likely it is that the data could have occurred under the null hypothesis
# CI -> confidence interval for the given significance level
# ZVALUE -> observed value of the test statistic


if (H == 0)
  printf("\nH is 0; The null hypothesis is not rejected, the variances might be the same\n");
  RR = [-inf, CI(1), CI(2), inf];  # rejection region
  printf("----------------------------------------\n");

  printf("\n\n\n---PROBLEM B---\n95 percent confidence interval for the difference of the means\nSIGMA UNKNOWN, SAME VARIANCE/STANDARD DEVIATION CASE, APPROX. NORMAL DISTRIBUTION\n");
  # theoretical standard deviation is the same, and unknown => student t distribution case 1, with quantiles with n1 + n2 - 2 degrees of freedom

  s_p = sqrt( ((nA - 1) * var(A) + (nB - 1) * var(B)) / (nA + nB - 2) );  # component of the same unknown sigma case (sp^2 formula, square rooted)

  uks1 = (mean(A) - mean(B) - tinv(1 - alpha/2, nA + nB - 2) * s_p * sqrt(1/nA + 1/nA));
  uks2 = (mean(A) - mean(B) + tinv(1 - alpha/2, nA + nB - 2) * s_p * sqrt(1/nB + 1/nB));

  printf("\nThe 95 percent confidence interval for the difference of the average weights is (%4.3f, %4.3f)\n", uks1, uks2);
  printf("----------------------------------------\n");

  printf("\nEXTRAS FOR A:\n");
  printf("The confidence interval for the chosen significance level %4.3f is [%4.3f, %4.3f]\n", alpha, CI);
  printf("The rejection region for the two-tailed test is [%4.3f, %4.3f] U [%4.3f, %4.3f]\n", RR);
  printf("Chances that the data could have occurred under the null hypothesis: %4.3f (PVAL)\n", PVAL);
  printf("The observed value of the test statistic: %4.3f (FSTAT)\n", STATS.fstat);


else
  printf("H is 1; The null hypothesis is rejected, the variances seem to differ\n");
    RR = [-inf, CI(1), CI(2), inf];  # rejection region
  printf("\nEXTRAS:\n");
  printf("The confidence interval for the chosen significance level %4.3f is [%4.3f, %4.3f]\n", alpha, CI);
  printf("The rejection region for the two-tailed test is [%4.3f, %4.3f] U [%4.3f, %4.3f]\n", RR);
  printf("Chances that the data could have occurred under the null hypothesis: %4.3f (PVAL)\n", PVAL);
  printf("The observed value of the test statistic: %4.3f (FSTAT)\n", STATS.fstat);
  printf("----------------------------------------\n");

  printf("\n\n\n---PROBLEM B---\n95 percent confidence interval for the difference of the means\nSIGMA UNKNOWN, DIFFERENT VARIANCE/STANDARD DEVIATION CASE, APPROX. NORMAL DISTRIBUTION\n");
  # theoretical standard deviation is different and unknown => student t distribution case 2, with quantiles with N degrees of freedom (N computed via component)

  c = (var(A) / nA) / (var(B) / nB + var(A) / nA);  # component of the different unknown sigma case
  mid_compute = ( (c * c) / (nA - 1) ) / ( ((1-c) * (1-c)) / (nB - 1) );
  N = ceil(1 / mid_compute);  # N must be an integer

  ukd1 = (mean(A) - mean(B) - tinv(1 - alpha / 2, N) * sqrt( (var(A)/nA) + (var(B)/nB) ));
  ukd2 = (mean(A) - mean(B) + tinv(1 - alpha / 2, N) * sqrt( (var(A)/nA) + (var(B)/nB) ));
  printf("\nThe 95 percent confidence interval for the difference of the average weights is (%4.3f, %4.3f)\n", ukd1, ukd2);
  printf("----------------------------------------\n");
endif

