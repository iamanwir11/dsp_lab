// Chapter 1, Problem 1.10. Use range[-5,5], including both endpoints.
// The positive and negative extremes occur at t=0 and t=1/600 s.
L = 1024;
bitrate = 10000;
bits = log2(L);
Fs = bitrate/bits;
F = [300, 900];
Fa = F - Fs*round(F/Fs);
xmin = -5;
xmax = 5;
delta = (xmax-xmin)/(L-1); // Chapter 1, Eq. (1.4.27).
n = 0:29;
x = 3*cos(2*%pi*F(1)*n/Fs) + 2*cos(2*%pi*F(2)*n/Fs);
xalias = 3*cos(2*%pi*Fa(1)*n/Fs) + 2*cos(2*%pi*Fa(2)*n/Fs);
xq = xmin + delta*round((x-xmin)/delta);
mprintf("(a) %g bits/sample, Fs = %g Hz, folding frequency = %g Hz.\n", bits, Fs, Fs/2);
mprintf("(b) Nyquist rate: %g samples/s.\n", 2*max(F));
mprintf("(c) 0.6*pi and 1.8*pi rad/sample; cosine folding gives 0.6*pi and 0.2*pi.\n");
mprintf("(d) Resolution: 10/1023 = %.8f V.\n", delta);
mprintf("Maximum alias identity error: %.3e; maximum quantization error: %.3e V.\n", max(abs(x-xalias)), max(abs(x-xq)));
scf(110); clf();
subplot(2, 1, 1); plot2d3(n, x); xtitle("Unquantized samples", "n", "x(n)");
subplot(2, 1, 2); plot2d3(n, xq); xtitle("1024-level quantizer", "n", "xq(n)");
