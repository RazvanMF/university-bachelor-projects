pkg load statistics

printf("Exercise 2b\n")
N=input("Number of simulations: ");
n=input("Number of trials: ");
p=input("Probability of event (0..1): ");

U=rand(n, N); # matrix, n rows, N columns
X = sum(U<p)

k = 0:n;
p_k = binopdf(k, n, p);
plot(k, p_k)

U_X = unique(X);
n_X = hist(X, length(U_X));
rel_freq = n_X / N;

clf
plot(U_X, rel_freq, '*', k, p_k, 'ro')

