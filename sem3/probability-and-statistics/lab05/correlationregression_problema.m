pkg load statistics

# (20, 21, ...) -> values
# ( 3,  1, ...) -> frequencies

X = [20 * ones(1, 2), 21 * ones(1, 1), 22 * ones(1, 3), 23 * ones(1, 6), 24 * ones(1, 5), 25 * ones(1, 9), 26 * ones(1, 2), 27 * ones(1, 2)];
Y = [75 * ones(1, 2), 76 * ones(1, 1), 77 * ones(1, 3), 78 * ones(1, 6), 79 * ones(1, 5), 80 * ones(1, 9), 81 * ones(1, 2), 82 * ones(1, 2)];

c = cov(X, Y, 1);
c(1, 2)

c2 = corrcoef(X, Y);
c2(1, 2)
