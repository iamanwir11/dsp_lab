// Lab 2, Exercise 1: examples of the eight requested Scilab functions.
// deff defines a function from strings (signature and body).
deff("y = demo_step(n)", "y = bool2s(n >= 0)");
n = -5:5;
// bool2s converts true/false to 1/0, element by element.
u = demo_step(n);
d = bool2s(n == 0);
// min and max return the smallest and largest elements of a vector.
mprintf("Step minimum = %g, maximum = %g\n", min(u), max(u));
scf(21); clf();
// subplot(rows, columns, position) selects a plot in a figure grid.
subplot(2, 1, 1);
// plot2d3 draws vertical bars for the discrete samples (n, u).
plot2d3(n, u);
// title, xlabel and ylabel set the title and the two axis labels.
title("Unit step u(n)");
xlabel("n"); ylabel("u(n)");
xgrid();
subplot(2, 1, 2);
plot2d3(n, d);
title("Unit sample delta(n)");
xlabel("n"); ylabel("delta(n)");
xgrid();
