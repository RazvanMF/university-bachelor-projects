pkg load statistics

n = input("Please give the number of trials: ");  # number of trials
x = 0:1:n;  # 0 successes, 1 successes, 2 successes, etc
p = input("Please give the probability of success: ");  # probability of success
pdf = binopdf(x, n, p)
cdf = binocdf(x, n, p)

hold on
plot(x, pdf, ":k")
plot(x, cdf, "--r")

c0 = binopdf(0, 3, 0.5)  # P(X = 0)
c1 = 1 - binopdf(1, 3, 0.5)  # P(X != 1)

d0 = binocdf(2, 3, 0.5)  # P(X <= 2)
d1 = binocdf(1, 3, 0.5)  # P(X < 2)

e0 = 1 - binocdf(0, 3, 0.5)  # P(X >= 1) = 1 - P(X < 1) = 1 - P(X <= 0)
e1 = 1 - binocdf(1, 3, 0.5)  # P(X > 1) = 1 - P(X <= 1)
