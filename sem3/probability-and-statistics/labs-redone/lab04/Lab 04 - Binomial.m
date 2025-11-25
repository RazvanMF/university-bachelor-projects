pkg load statistics
N = input("Please insert the number of simulations: ");
n = input("Please insert the number of trials: ");
p = input("Please insert the probability: ");

#MANUAL
U=rand(n, N); # matrix, n rows, N columns
X = sum(U<p)  # ON COLUMNS, all the numbers that are smaller than p

#AUTOMATIC
k = 0:n;
p_k = binopdf(k, n, p);
plot(k, p_k)

#HISTOGRAM
U_X = unique(X);
n_X = hist(X, length(U_X));
rel_freq = n_X / N;

plot(U_X, rel_freq, '*', k, p_k, 'ro')
