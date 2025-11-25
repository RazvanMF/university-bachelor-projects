pkg load statistics

X1 = [22.4 21.7 24.5 23.4 21.6 23.3 22.4 21.6 24.8 20.0];
X2 = [17.7 14.8 19.6 19.6 12.1 14.8 15.4 12.6 14.0 12.2];
n1 = length(X1);
n2 = length(X2);

one_minus_alpha = input("Please input the confidence level (Real Number, bounded by 0 and 1): ");
alpha = 1 - one_minus_alpha;

# theoretical standard deviation is the same, and known => normal distribution quantiles, w/ mean 0 and standard deviation 1
# theoretical standard deviation is the same, and unknown => student t distribution quantiles, with n1 + n2 - 2 degrees of freedom
# theoretical standard deviation is different and unknown => student t distribution quantiles, with N degrees of freedom (N computed via component)
# variance ratio => fisher distribution quantiles, with n1 − 1 (1st degree of freedom) and n2 − 1 (2nd degree of freedom) degrees of freedom

s_p = sqrt( ((n1 - 1) * var(X1) + (n2 - 1) * var(X2)) / (n1 + n2 - 2) );  # component of the same unknown sigma case (sp^2 formula, square rooted)

uks1 = (mean(X1) - mean(X2) - tinv(1 - alpha/2, n1 + n2 - 2) * s_p * sqrt(1/n1 + 1/n2));
uks2 = (mean(X1) - mean(X2) + tinv(1 - alpha/2, n1 + n2 - 2) * s_p * sqrt(1/n1 + 1/n2));
# uks -> unknown, same

printf("The confidence interval for the difference of the theoretical means, when sigma1 = sigma2 unknown is (uks1, uks2) = (%4.3f, %4.3f)\n", uks1, uks2);




c = (var(X1) / n1) / (var(X1) / n1 + var(X2) / n2);  # component of the different unknown sigma case
mid_compute = ( (c * c) / (n1 - 1) ) + ( ((1-c) * (1-c)) / (n2 - 1) );
N = ceil(1 / mid_compute);  # N must be an integer

ukd1 = (mean(X1) - mean(X2) - tinv(1 - alpha / 2, N) * sqrt( (var(X1)/n1) + (var(X2)/n2) ));
ukd2 = (mean(X1) - mean(X2) + tinv(1 - alpha / 2, N) * sqrt( (var(X1)/n1) + (var(X2)/n2) ));

printf("The confidence interval for the difference of the theoretical means, when sigma1 != sigma2 unknown is (ukd1, ukd2) = (%4.3f, %4.3f)\n", ukd1, ukd2);



mid_ratio = (var(X1) / var(X2));
r1 = (1 / finv(1-alpha/2, n1-1, n2-1) * mid_ratio);
r2 = (1 / finv(alpha/2, n1-1, n2-1) * mid_ratio);

printf("The confidence interval for the ratio of the variances is (r1, r2) = (%4.3f, %4.3f)\n", r1, r2);





