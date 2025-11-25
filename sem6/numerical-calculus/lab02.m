syms x;  % SYMBOLIC VARIABLE
f(x) = exp(x);
taylor(f(x), x, 'order', 10)
