pkg load statistics

p=input("Probability of event (0..1): ");
s=input("Number of successes: ");
N=input("Number of simulations: ");

X = zeros(1, N);

# for every simulation, insert in X(i) the number of failures until the s success
# MANUAL
for i=1:N
  X(i)=0;
  local_s = 0;
  while(local_s != s)
    while (rand() >= p)
      X(i) = X(i) + 1;
    endwhile;
    local_s += 1;
  endwhile;
endfor;

# AUTOMATIC
k=0:max(X);
p_k=nbinpdf(k, s, p);

# HISTOGRAM
U_X = unique(X);
N_X = hist(X, length(U_X));
relative_frequences = N_X / N;

clf;
plot(U_X, relative_frequences, '*', k, p_k, 'ro')
