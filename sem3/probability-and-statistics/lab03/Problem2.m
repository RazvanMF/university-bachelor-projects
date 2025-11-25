pkg load statistics
p = input("Probability between 0.05 and 0.95: ");
for n = 1:3:100
  k=0:n;
  y = binopdf(k, n, p)
  #z = poisspdf()
  plot(k, y, 'b')
  #plot(k, z, 'r')
  pause(0.05)
endfor
