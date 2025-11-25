pkg load statistics

X = [7 7 4 5 9 9 4 12 8 1 8 7 3 13 2 1 17 7 12 5 6 2 1 13 14 10 2 4 9 11 3 5 12 6 10 7];
n = length(X);

#alpha  # significance level
#1 - alpha  # confidence level

one_minus_alpha = input("Please input the confidence level (Real Number, bounded by 0 and 1): ");
alpha = 1 - one_minus_alpha;

sigma = 5;  # theoretical standard deviation
m1 = mean(X) - (sigma / sqrt(n)) * (norminv(1 - alpha/2, 0, 1));
m2 = mean(X) - (sigma / sqrt(n)) * (norminv(alpha/2, 0, 1));

printf("The confidence interval for the theoretical mean, when sigma is known, is (m1, m2) = (%4.3f, %4.3f)\n", m1, m2);

# s - sample standard deviation: std()
m1b = mean(X) - (std(X) / sqrt(n)) * tinv(1 - alpha/2, n - 1);
m2b = mean(X) - (std(X) / sqrt(n)) * tinv(alpha/2, n - 1);

printf("The confidence interval for the theoretical mean, w/o sigma, is (m1b, m2b) = (%4.3f, %4.3f)\n", m1b, m2b);

#!!!! s^2 is the selection variance:
v1 = ( ((n-1) * var(X)) / chi2inv( (1-alpha/2), n - 1) );
v2 = ( ((n-1) * var(X)) / chi2inv( (alpha/2), n - 1) );

printf("The confidence interval for the variance is (v1, v2) = (%4.3f, %4.3f)\n", v1, v2);

# we square root the variance confidence interval
s1 = sqrt(v1);
s2 = sqrt(v2);
printf("The confidence interval for the standard deviation is (s1, s2) = (%4.3f, %4.3f)\n", s1, s2);

