# LAB 01 - PLOTS

x = 0:0.01:3;  # start:step:stop
hold on  # add this so they are all ploted on the same big plot
subplot(2, 2, 1)
plot(x, (x.^5)/10, ":m")  # element-wise power scaling
subplot(2, 2, 2)
plot(x, x .* sin(x), "--r")
subplot(2, 2, 3)
plot(x, cos(x), "-b")
title("goofy aah")
#legend ("x^5 / 10", "x * sin(x)", "cos(x)")



