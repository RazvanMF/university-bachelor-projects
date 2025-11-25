% a matrix, 1st column are the values (i.e. nodes x0, ..., xn), 2nd and so
% forth are values of the functions f(x)

% e.g. f(x) = 1/(1+x), so f=@(x) 1./(1+x)
% x = [0 1 2]
% f = [f(0) f(1) f(2)] = f(x)

% input: x, f
% output: table

syms t;
f(t) = 1 ./ (1 + t);
x = [0 1 2];

M = nan(length(x));

% think of this as a partial sum maybe? ignore the matrix and try to get
% to the final solution, then build it?

% ----------------------------------------------------------------------

n = 2 * length(x);
z = repelem(x, 2);

div_diff = NaN(n, n);
div_diff(:,1) = repelem(f(x), 2);

df = @(x)  -1 ./ (x+1)^2;
df_values = df(x);

div_diff(1:2:n-1,2) = df_values;
div_diff(2:2:n-1,2) = diff(f(x)) ./ diff(x);

%for j=3:n
%    div_diff(1:n-j+1, j) = (div_diff(2:n-j+1))
%end








