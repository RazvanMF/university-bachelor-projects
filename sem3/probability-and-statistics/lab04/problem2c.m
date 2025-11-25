pkg load statistics

printf("Exercise 2b\n");
p=input("Probability of event (0..1): ");
N=input("Number of simulations: ");

X = zeros(1, N)

for i=1:N
  X(i)=0;
  while (rand() >= p)
    X(i) = X(i) + 1;
  endwhile
  # printf("%d", failure)
endfor;

k=0:20;
p_k=geopdf(k, p);

U_X = unique(X);
N_X = hist(X, length(U_X));
relative_frequences = N_X / N;

clf;
plot(U_X, relative_frequences, '*', k, p_k, 'ro')
