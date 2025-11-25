pkg load statistics

A = [1021 980 1017 988 1005 998 1014 985 995 1004 1030 1015 995 1023];
B = [1070 970 993 1013 1006 1002 1014 997 1002 1010 975];
len_A = length(A);
len_B = length(B);

alpha = 0.05;

% two-tailed test for population variance difference  => null hypothesis says that they are equal, alternate says that they are different

[H, PVAL, CI, STATS] = vartest2(A, B, 'alpha', alpha, 'tail', 'both')
q1 = finv(alpha/2, len_A-1, len_B-1);
q2 = finv(1-alpha/2, len_B-1, len_A-1);
RR = [-inf, q1, q2, inf];


printf("---INFO ON A---\n");
if (H == 0)
  printf("The null hypothesis is not rejected, the variances of A and B seem to be equal\n");
else
  printf("The null hypothesis is rejected, the variances of A and B might be different\n");
endif

printf("The confidence interval for the chosen significance level %4.3f is [%4.3f, %4.3f]\n", alpha, CI);
printf("The rejection region for the two-tailed test is [%4.3f, %4.3f] U [%4.3f, %4.3f]\n", RR);
printf("Chances that the data could have occurred under the null hypothesis: %4.3f\n", PVAL);
printf("The observed value of the test statistic: %4.3f\n", STATS.fstat);


% mean comparison, no sigma => ttest2
% mean(A) > mean(B)  => alternate is mean(A) > mean(B)
%                    => null is mean(A) <= mean(B), i think

[H, PVAL, CI, STATS] = ttest2(A, B, 'alpha', 0.05, 'tail', 'right')
right_quantile = tinv(1-alpha, STATS.df);
RR = [right_quantile, inf];

printf("---INFO ON B---\n");
if (H == 0)
  printf("The null hypothesis is not rejected, supplier A isn't more reliable than supplier B\n");
else
  printf("The null hypothesis is rejected, supplier A is more reliable than supplier B\n");
endif

printf("The confidence interval for the chosen significance level %4.3f is [%4.3f, %4.3f]\n", alpha, CI);
printf("The rejection region for the two-tailed test is [%4.3f, %4.3f]\n", RR);
printf("Chances that the data could have occurred under the null hypothesis: %4.3f\n", PVAL);
printf("The observed value of the test statistic: %4.3f\n", STATS.tstat);




