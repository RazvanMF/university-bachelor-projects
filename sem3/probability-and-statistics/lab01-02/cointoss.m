pkg load statistics
# coin toss
trials = 3
heads_chance = 0.5
trial_points = 0:1:(trials)

p1 = binopdf(0, 3, 0.5)  # P(X = 0)
p2 = 1 - binopdf(1, 3, 0.5)  # P(X != 1)

p3 = binocdf(2, 3, 0.5)  # P(X <= 2)
p4 = binocdf(1, 3, 0.5)  # P(X < 2) = P(X <= 1)

p5 = 1 - binocdf(0, 3, 0.5)  # P(X >= 1) = 1 - P(X < 1) = 1 - P(X <= 0)
p6 = 1 - binocdf(1, 3, 0.5)  # P(X > 1) = 1 - P(X <= 1)

trialpdf = binopdf(trial_points, trials, heads_chance)
plot(trial_points, trialpdf, "b--")
# values: 1/8, 3/8, 3/8, 1/8
