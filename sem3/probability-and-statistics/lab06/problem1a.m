pkg load statistics

x = [7 7 4 5 9 9 4 12 8 1 8 7 3 13 2 1 17 7 12 5 6 2 1 13 14 10 2 4 9 11 3 5 12 6 10 7];
n = length(x);
alpha = input("What is the significance level? (0 .. 1): ");

# the null hypothesis H0, miu = 8.5  (it's considered together with miu > 8.5, the standard is met (great success))
# the alternative hypothesis H1, miu < 8.5  (the standard is not met)
# left-tailed test for the mean

printf("This is a left-tailed test, when sigma is known\n")
sigma = 5;
m0 = 8.5; # the test value

[H, PVAL, CI, ZVALUE] = ztest(x, m0, sigma, 'alpha', alpha, 'tail', 'left');

zalpha = norminv(alpha, 0, 1);
RR = [-inf, zalpha];
printf("\nH is %d\n", H)

if (H == 1)
  printf("the null hypothesis is rejected.\nthe data suggests that the standard is not met.\n")
else
  printf("the null hypothesis is not rejected.\nthe data suggests that the standard is indeed met.\n")
endif

printf("the rejection region is (%4.3f, %4.3f)\n", RR)
printf("the observed value of the test statistic is %4.3f\n", ZVALUE)
printf("the P value of the test is %4.3f\n", PVAL)

printf("\ncommentaries for others:\nsolutionfor 1b: ttest\nsolutionfor 2a: vartest2\nsolutionfor 2b: ttest2\n")

#1b - right-tailed test for the mean, ttest (sigma unknown) (ONLY tstat)
#2a - two-tailed test for comparing variances, vartest2 (the variances seem to be equal / different)
#2b - right-tailed test for the difference of the means, ttest2
