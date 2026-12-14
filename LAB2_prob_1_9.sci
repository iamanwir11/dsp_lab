// Chapter 1, Problem 1.9. Input tones at 240 Hz and 360 Hz.
// The 360 Hz sine folds to -240 Hz and subtracts from the first sine.
Fs = 600;
F = [240, 360];
omega = 2*%pi*F/Fs;
n = 0:18;
tn = n/Fs;
t = linspace(0, tn($), 601);
xa = sin(480*%pi*t) + 3*sin(720*%pi*t);
x = sin(omega(1)*n) + 3*sin(omega(2)*n);
ya = -2*sin(480*%pi*t);
mprintf("(a) Nyquist rate: %g samples/s. (b) Folding frequency: %g Hz.\n", 2*max(F), Fs/2);
mprintf("(c) 0.8*pi and 1.2*pi rad/sample; the latter is equivalent to -0.8*pi.\n");
mprintf("    Net signal: x(n) = -2*sin(0.8*pi*n).\n");
mprintf("(d) Ideal reconstruction: ya(t) = -2*sin(480*pi*t).\n");
mprintf("Maximum sample error after reconstruction: %.3e\n", max(abs(x + 2*sin(480*%pi*tn))));
scf(109); clf();
subplot(3, 1, 1); plot(t, xa); xtitle("Original signal", "t (s)", "xa(t)");
subplot(3, 1, 2); plot2d3(n, x); xtitle("Sampled at 600 Hz", "n", "x(n)");
subplot(3, 1, 3); plot(t, ya); xtitle("Ideal reconstruction", "t (s)", "ya(t)");
