pkg load statistics

n = 3  # number of trials
p = 0.5  # probability

#for n=1:50:10001
#  k=0:n;
#  y = binopdf(k, n, p)
#  plot(k, y, 'b')
#  pause(0.01)
#endfor

p = 0.05
for n=30:30:900
  k=0:n;
  y = poisspdf(k, n*p)
  plot(k, y, 'b')
  pause(0.05)
endfor

