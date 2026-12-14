// Unit impulse: delta(n) is 1 at n = 0 and 0 elsewhere.
n = -5:5;
msignal = bool2s(n == 0);
scf(23); clf();
plot2d3(n, msignal);
xtitle("Unit impulse delta(n)", "n", "Amplitude");
xgrid();
