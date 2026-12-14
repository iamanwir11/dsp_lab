// Chapter 1, Problem 1.3. A discrete tone repeats only for rational w/(2*pi).
// (d) Product-to-sum gives two nonzero tones with irrational normalized
// frequencies 1/(16*pi) +/- 1/16. (e) has distinct periods 4, 16, 8.
Tp = 2*%pi/5;
t = linspace(0, 2*Tp, 401);
n = 0:47;
xa = 3*cos(5*t + %pi/6);
xb = 3*cos(5*n + %pi/6);
xc = 2*exp(%i*(n/6 - %pi));
xd = cos(n/8).*cos(%pi*n/8);
xe = cos(%pi*n/2) - sin(%pi*n/8) + 3*cos(%pi*n/4 + %pi/3);
mprintf("(a) Periodic: Tp = 2*pi/5 = %.6f s.\n", Tp);
mprintf("(b)-(d) Aperiodic. (e) Periodic: N = 16 samples.\n");
mprintf("(e) Maximum error after shifting by 16: %.3e\n", max(abs(xe(17:$) - xe(1:$-16))));
scf(103); clf();
subplot(3, 2, 1); plot(t, xa); xtitle("(a) Periodic cosine", "t (s)", "xa(t)");
subplot(3, 2, 2); plot2d3(n, xb); xtitle("(b) Aperiodic cosine", "n", "x(n)");
subplot(3, 2, 3); plot2d3(n, real(xc)); xtitle("(c) Real part", "n", "Re{x(n)}");
subplot(3, 2, 4); plot2d3(n, imag(xc)); xtitle("(c) Imaginary part", "n", "Im{x(n)}");
subplot(3, 2, 5); plot2d3(n, xd); xtitle("(d) Aperiodic product", "n", "x(n)");
subplot(3, 2, 6); plot2d3(n, xe); xtitle("(e) Periodic sum", "n", "x(n)");
