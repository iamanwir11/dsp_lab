// Unit step: u(n) is 0 for n < 0 and 1 for n >= 0.
n = -5:5;
msignal = bool2s(n >= 0);
scf(22); clf();
plot2d3(n, msignal);
xtitle("Unit step u(n)", "n", "Amplitude");
xgrid();
