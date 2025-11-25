function D=divdif(x, f)
D=nan(length(x));
D(:,1) = f(x);
n = length(x);
for j=2:length(x)
    D(1:n-j+1,j) = (D(2:n-j+2,j-1)-D(1:n-j+1,j-1)) ./ (x(j:n)-x(1:n-j+1))';
end