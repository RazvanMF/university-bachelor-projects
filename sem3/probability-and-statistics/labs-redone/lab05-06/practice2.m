pkg load statistics

X1 = [43 37 39 48 47 44 35 31 44 37];
X2 = [35 33 31 35 34 30 27 32 31 31];
n1 = length(X1);
n2 = length(X2);

alpha = 0.05;

[H, PVAL, CI, STATS] = vartest2(X1, X2, "alpha", alpha, "tail", "both");
if (H == 0)
  % same variance
  printf("same variance, H is 0, null hypothesis is not rejected\n");

  q1 = finv(alpha/2, n1-1, n2-1);
  q2 = finv(1-alpha/2, n2-1, n1-1);
  RR = [-inf, q1, q2, inf];

  printf("DO PRINTFs FOR ALL THE OTHER VALUES!!!\n");

  s_p = sqrt( ((n1 - 1) * var(X1) + (n2 - 1) * var(X2)) / (n1 + n2 - 2) );  # component of the same unknown sigma case (sp^2 formula, square rooted)
  uks1 = (mean(X1) - mean(X2) - tinv(1 - alpha/2, n1 + n2 - 2) * s_p * sqrt(1/n1 + 1/n2));
  uks2 = (mean(X1) - mean(X2) + tinv(1 - alpha/2, n1 + n2 - 2) * s_p * sqrt(1/n1 + 1/n2));

  printf("Confidence interval at %4.3f, computed manually is [%4.3f, %4.3f]\n", 1-alpha, uks1, uks2);
else
  % different variance
  printf("different variance, H is 1, null hypothesis is rejected\n");

  q1 = finv(alpha/2, n1-1, n2-1);
  q2 = finv(1-alpha/2, n2-1, n1-1);
  RR = [-inf, q1, q2, inf];

  printf("DO PRINTFs FOR ALL THE OTHER VALUES!!!\n");

  c = (var(X1) / n1) / (var(X1) / n1 + var(X2) / n2);  # component of the different unknown sigma case
  mid_compute = ( (c * c) / (n1 - 1) ) + ( ((1-c) * (1-c)) / (n2 - 1) );
  N = ceil(1 / mid_compute);  # N must be an integer

  ukd1 = (mean(X1) - mean(X2) - tinv(1 - alpha / 2, N) * sqrt( (var(X1)/n1) + (var(X2)/n2) ));
  ukd2 = (mean(X1) - mean(X2) + tinv(1 - alpha / 2, N) * sqrt( (var(X1)/n1) + (var(X2)/n2) ));

  printf("Confidence interval at %4.3f, computed manually is [%4.3f, %4.3f]\n", 1-alpha, ukd1, ukd2);
endif

