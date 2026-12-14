// Chapter 1, Problem 1.7. All frequencies below are in Hz.
// For an arbitrary input with content up to 10 kHz, use Fs > 20 kHz.
// (c) keeps Fs = 8 kHz and changes the input tone to 9 kHz.
Fmax = 10000;
Fs = 8000;
F = [5000, 9000];
Fa = F - Fs*round(F/Fs);
n = 0:23;
mprintf("(a) Fs > %g Hz guarantees no aliasing at the band edge.\n", 2*Fmax);
scf(107); clf();
for i = 1:2
    raw = cos(2*%pi*F(i)*n/Fs);
    alias = cos(2*%pi*Fa(i)*n/Fs);
    mprintf("Tone %g Hz folds to %g Hz (signed %g Hz); error %.3e\n", F(i), abs(Fa(i)), Fa(i), max(abs(raw-alias)));
    subplot(2, 1, i);
    plot2d3(n, raw);
    xtitle(msprintf("%g Hz sampled at %g Hz: alias %g Hz", F(i), Fs, abs(Fa(i))), "n", "x(n)");
    xgrid();
end
