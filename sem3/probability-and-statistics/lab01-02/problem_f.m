pkg load statistics

N = input("Number of simulations, if you please: ");
U = rand(3, N);
Y = (U < 0.5);  # < 0.5 - heads, >= 0.5 - tails
X = sum(Y);

clf
hist(X);
