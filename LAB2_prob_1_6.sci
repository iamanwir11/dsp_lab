// Chapter 1, Problem 1.6. Let T/Tp = k/N in lowest terms, T = 1/Fs.
// Then a shift by N adds phase 2*pi*k. The smallest positive such shift
// is N because k and N are coprime; in seconds the period is N*T = k*Tp.
// Conversely, a repeating nonconstant sinusoid has N*T/Tp integer.
// Example: F0 = 50 Hz, Fs = 120 Hz, so T/Tp = 5/12.
F0 = 50;
Fs = 120;
T = 1/Fs;
Tp = 1/F0;
k = 5;
N = 12;
n = 0:(3*N-1);
x = cos(2*%pi*F0*n*T);
xshift = cos(2*%pi*F0*(n+N)*T);
mprintf("T/Tp = %d/%d; N = %d; N*T = %.3f s = %d*Tp.\n", k, N, N, N*T, k);
mprintf("Maximum shift error: %.3e\n", max(abs(x - xshift)));
scf(106); clf();
plot2d3(n, x);
xtitle("Sampled sinusoid: fundamental period N = 12", "n", "x(n)");
xgrid();
