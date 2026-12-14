// Lab 1, Exercise 1.2: sampling and truncation quantization.
F = 50;
Fs = 300;
T = 1/F;
N = Fs/F;
delta = 0.1;
t = linspace(0, 5*T, 1001);
n = 0:(5*N-1);
xa = 3*sin(100*%pi*t);
x = 3*sin(%pi*modulo(n, N)/3);
x(find(modulo(n, 3) == 0)) = 0; // Exact zeros before applying floor.
// Chapter 1, Sec. 1.4: truncation selects the lower quantization level.
xq = delta*floor(x/delta);
mprintf("x(n) = 3*sin(pi*n/3); f = %.6f cycles/sample, omega = pi/3 rad/sample\n", F/Fs);
mprintf("Fundamental period: %d samples (%.0f ms).\n", N, 1000*N/Fs);
mprintf("     n          x(n)       xq(n)\n");
for i = 1:length(n)
    mprintf("   %3d     %9.5f     %5.1f\n", n(i), x(i), xq(i));
end
scf(12); clf();
subplot(3, 1, 1);
plot(t, xa);
xtitle("Analog signal xa(t)", "t (s)", "Amplitude");
xgrid();
subplot(3, 1, 2);
plot2d3(n, x);
xtitle("Sampled signal x(n)", "n (samples)", "Amplitude");
xgrid();
subplot(3, 1, 3);
plot2d3(n, xq);
xtitle("Truncated quantization xq(n), step = 0.1", "n (samples)", "Amplitude");
xgrid();
