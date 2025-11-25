pkg load statistics

X1 = [22.4 21.7 24.5 23.4 21.6 23.3 22.4 21.6 24.8 20.0];
X2 = [17.7 14.8 19.6 19.6 12.1 14.8 15.4 12.6 14.0 12.2];

one_minus_alpha = input("Please input the confidence level (Real Number, bounded by 0 and 1): ");
alpha = 1 - one_minus_alpha;

n1 = length(X1);
n2 = length(X2);

sp = sqrt( ((n1-1) * var(X1) + (n2 - 1) * var(X2)) / (n1+n2-2) )  # function

m1 = mean(X1) - mean(X2) - tinv(1-alpha/2, n1+n2-2) * sp * sqrt(1/n1 + 1/n2);
m2 = mean(X1) - mean(X2) + tinv(1-alpha/2, n1+n2-2) * sp * sqrt(1/n1 + 1/n2);

printf("The confidence interval for the difference of the theoretical means, when sigma1 = sigma2 unknown is (m1, m2) = (%4.3f, %4.3f)\n", m1, m2);

c = (var(X1) / n1) / ((var(X1) / n1 + var(X2) / n2));
aux = (c*c)/(n1-1) + ((1-c)*(1-c)) / (n2 - 1);
n = ceil(1/aux);

m1b = mean(X1) - mean(X2) - tinv(1-alpha/2, n) * sqrt((var(X1)/n1) + (var(X2)/n2));
m2b = mean(X1) - mean(X2) + tinv(1-alpha/2, n) * sqrt((var(X1)/n1) + (var(X2)/n2));

printf("The confidence interval for the difference of the theoretical means, when sigma1 != sigma2 unknown is (m1b, m2b) = (%4.3f, %4.3f)\n", m1b, m2b);

r1 = (1/finv(1-alpha/2, n1-1, n2-1)) * ((var(X1))/var(X2));
r2 = (1/finv(alpha/2, n1-1, n2-1)) * ((var(X1))/var(X2));

printf("The confidence interval for the ratio of the variances is (r1, r2) = (%4.3f, %4.3f)\n", r1, r2);
