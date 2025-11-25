pkg load statistics
n = input("Please insert the number of trials: ");
p = input("Please insert the probability: ");

#MANUAL
U = rand(1, n)  # 10 random variables between 0 and 1, on a single row (probabilities)
X = (U < p)  # for every element in U, 0(success) if greater than p, 1(failure) otherwise

#HISTOGRAM
U_X = [0, 1]  # posibilities
N_X = hist(X, length(U_X))  # histogram of all elements of X
rel_freq = N_X / n  # frequency of success and failure
