pkg load statistics

printf("Exercise 2a\n")
N=input("Number of simulations: ");
p=input("Probability of event (0..1): ");

U=rand(1, N);
X=(U<p)

U_X = [0, 1]
N_X = hist(X, length(U_X));
rel_freq = N_X / N

