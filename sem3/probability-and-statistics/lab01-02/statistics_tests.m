pkg load statistics
# We ask the user to input a required value
n = input("Give the number of trials: (n is a natural number) n = ");
p = input("Give the probability of success (p is real number between 0 and 1) p = ");

# We'll have another variable x, which is the number of successes

x = 0:1:n;
px = binopdf(x, n, p);
plot(x, px, 'r+')

hold on

xx = 0:0.01:n
cx = binocdf(xx, n, p);
plot(xx, cx, 'b')
