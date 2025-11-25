pkg load statistics
# correlation and regression
x = [20 20 21 22 22 22 23 23 23 23 23 23 24 24 24 24 24 25 25 25 25 25 25 25 25 25 26 26 27 27];
y = [75 75 75 76 76 77 77 78 78 78 78 78 79 79 79 79 79 79 79 79 80 80 80 80 80 80 80 80 81 82];

# means: average of the set
mean_x = mean(x);
mean_y = mean(y);

# variances: how far each number is from the mean
variance_x = var(x);
variance_y = var(y);

# covariances: how the mean values of 2 SETS move together (directional relationship)
covariance_xy = cov(x, y);

# correlation coefficient: linear correlation between 2 SETS of datasample
correlation_xy = corr(x, y);
