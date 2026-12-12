clc;
clear;
close;

// Tham số bài toán
A = 2.0;
a = 4.0;
F = linspace(-10, 10, 2000); // Tần số Hertz [-10, 10]

// -------------------------------------------------------------------------
// Câu (a): Xung hàm mũ một phía: x_a(t) = A * exp(-at) * u(t)
// X_a(F) = A / (a + j*2*pi*F)
// Biên độ: |X_a(F)| = A / sqrt(a^2 + (2*pi*F)^2)
// Pha:     \angle X_a(F) = -atan(2*pi*F / a)
// -------------------------------------------------------------------------
Xa1 = A ./ (a + %i * 2 * %pi * F);
Xa1_mag = abs(Xa1);
Xa1_phase = atan(imag(Xa1), real(Xa1));

// -------------------------------------------------------------------------
// Câu (b): Xung hàm mũ đối xứng hai phía: x_a(t) = A * exp(-a*|t|)
// X_a(F) = 2*a*A / [a^2 + (2*pi*F)^2]
// Biên độ: |X_a(F)| = 2*a*A / [a^2 + (2*pi*F)^2]
// Pha:     \angle X_a(F) = 0 (hàm thực và chẵn)
// -------------------------------------------------------------------------
Xa2 = (2 * a * A) ./ (a^2 + (2 * %pi * F).^2);
Xa2_mag = abs(Xa2);
Xa2_phase = zeros(F);

f_p42 = figure(42);
f_p42.figure_name = "Proakis Problem 4.2: Fourier Transform of Exponential Pulses";
f_p42.background = 8;

// 1. Phổ biên độ câu (a)
subplot(2, 2, 1);
plot(F, Xa1_mag, "b-", "LineWidth", 2);
xgrid(1, 1, 7);
title(["(a) Một phía x_a(t) = 2e^{-4t}u(t): Phổ biên độ |X_a(F)|"; ...
       "|X_a(0)| = 2/4 = 0.5; Bán thông dải tần F_{3dB} \approx 0.637 Hz"], "fontsize", 2);
xlabel("Tần số F (Hz)", "fontsize", 2); ylabel("|X_a(F)|", "fontsize", 2);

// 2. Phổ pha câu (a)
subplot(2, 2, 2);
plot(F, Xa1_phase, "r-", "LineWidth", 2);
xgrid(1, 1, 7);
title(["(a) Phổ pha: \angle X_a(F) = -\arctan(2\pi F / a)"; ...
       "Pha biến thiên phi tuyến từ +\pi/2 về -\pi/2"], "fontsize", 2);
xlabel("Tần số F (Hz)", "fontsize", 2); ylabel("Góc pha (rad)", "fontsize", 2);

// 3. Phổ biên độ câu (b)
subplot(2, 2, 3);
plot(F, Xa2_mag, "g-", "LineWidth", 2);
xgrid(1, 1, 7);
title(["(b) Hai phía x_a(t) = 2e^{-4|t|}: Phổ biên độ |X_a(F)|"; ...
       "|X_a(0)| = 1.0; Suy giảm nhanh hơn dạng bậc 2 ở tần số cao"], "fontsize", 2);
xlabel("Tần số F (Hz)", "fontsize", 2); ylabel("|X_a(F)|", "fontsize", 2);

// 4. Phổ pha câu (b)
subplot(2, 2, 4);
plot(F, Xa2_phase, "m-", "LineWidth", 2);
xgrid(1, 1, 7);
title(["(b) Phổ pha: \angle X_a(F) = 0 rad"; ...
       "Hàm thời gian đối xứng chẵn thực => Phổ pha triệt tiêu hoàn toàn"], "fontsize", 2);
xlabel("Tần số F (Hz)", "fontsize", 2); ylabel("Góc pha (rad)", "fontsize", 2);
