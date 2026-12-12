clc;
clear;
close;

// Dải tần số góc [-pi, pi]
w = linspace(-%pi, %pi, 1000);

// (a) Xung chữ nhật độ dài 6: x(n) = u(n) - u(n-6)
//     X(w) = [1 - exp(-j*6*w)] / [1 - exp(-j*w)]
X_a = zeros(w);
for idx = 1:length(w)
    if abs(w(idx)) < 1e-7 then
        X_a(idx) = 6.0;
    else
        X_a(idx) = abs(sin(3 * w(idx)) / sin(w(idx) / 2));
    end
end

// (b) Dãy hàm mũ phản nhân quả: x(n) = 2^n * u(-n)
//     X(w) = 2 / [2 - exp(j*w)]
X_b = abs(2 ./ (2 - exp(%i * w)));

// (c) Dãy dịch thời gian: x(n) = (1/4)^n * u(n+4)
//     X(w) = 256 * exp(j*4*w) / [1 - 0.25*exp(-j*w)]
X_c = abs((256 * exp(%i * 4 * w)) ./ (1 - 0.25 * exp(-%i * w)));

// (d) Dãy sin suy giảm nhân quả: x(n) = a^n * sin(w_0*n) * u(n) (a = 0.7, w_0 = pi/3)
//     X(w) = a*sin(w_0)*exp(-j*w) / [1 - 2*a*cos(w_0)*exp(-j*w) + a^2*exp(-j*2*w)]
a_val = 0.7;
w0_val = %pi / 3;
Num_d = a_val * sin(w0_val) * exp(-%i * w);
Den_d = 1 - 2 * a_val * cos(w0_val) * exp(-%i * w) + a_val^2 * exp(-%i * 2 * w);
X_d = abs(Num_d ./ Den_d);

// (g) Dãy lẻ hữu hạn: x(n) = {-2, -1, 0, 1, 2} (gốc tại 0)
//     X(w) = -j * [2*sin(w) + 4*sin(2*w)]
X_g_complex = -%i * (2 * sin(w) + 4 * sin(2 * w));
X_g_mag = abs(X_g_complex);
X_g_phase = atan(imag(X_g_complex), real(X_g_complex));

// (h) Dãy tam giác cụt đối xứng: x(n) = A * (2M+1 - |n|) khi |n| <= M (M = 3, A = 1)
//     X(w) = A*M*sin((2M+1)*w/2)/sin(w/2) + A*[sin((M+1)*w/2)/sin(w/2)]^2
M = 3;
A_val = 1;
X_h = zeros(w);
for idx = 1:length(w)
    if abs(w(idx)) < 1e-7 then
        X_h(idx) = A_val * (3 * M^2 + 3 * M + 1); // Tại w = 0, M = 3 => 37
    else
        term1 = M * sin((2 * M + 1) * w(idx) / 2) / sin(w(idx) / 2);
        term2 = (sin((M + 1) * w(idx) / 2) / sin(w(idx) / 2))^2;
        X_h(idx) = A_val * (term1 + term2);
    end
end

f_p49 = figure(49);
f_p49.figure_name = "Proakis Problem 4.9: DTFT Magnitude Spectrum Gallery";
f_p49.background = 8;

subplot(3, 2, 1);
plot(w, X_a, "b-", "LineWidth", 1.8);
xgrid(1, 1, 7);
title("(a) Xung chữ nhật N=6: |\sin(3\omega)/\sin(\omega/2)|", "fontsize", 2);
xlabel("\omega (rad)", "fontsize", 2); ylabel("Biên độ", "fontsize", 2);

subplot(3, 2, 2);
plot(w, X_b, "r-", "LineWidth", 1.8);
xgrid(1, 1, 7);
title("(b) Hàm mũ phản nhân quả x(n) = 2^n u(-n)", "fontsize", 2);
xlabel("\omega (rad)", "fontsize", 2); ylabel("Biên độ", "fontsize", 2);

subplot(3, 2, 3);
plot(w, X_c, "g-", "LineWidth", 1.8);
xgrid(1, 1, 7);
title("(c) Dãy trễ sớm x(n) = (0.25)^n u(n+4)", "fontsize", 2);
xlabel("\omega (rad)", "fontsize", 2); ylabel("Biên độ", "fontsize", 2);

subplot(3, 2, 4);
plot(w, X_d, "m-", "LineWidth", 1.8);
xgrid(1, 1, 7);
title("(d) Sóng sin suy giảm: Cộng hưởng đỉnh tại \omega_0 = \pi/3", "fontsize", 2);
xlabel("\omega (rad)", "fontsize", 2); ylabel("Biên độ", "fontsize", 2);

subplot(3, 2, 5);
plot(w, X_g_mag, "c-", "LineWidth", 1.8);
xgrid(1, 1, 7);
title("(g) Dãy {-2,-1,0,1,2}: |X(\omega)| = |2\sin(\omega) + 4\sin(2\omega)|", "fontsize", 2);
xlabel("\omega (rad)", "fontsize", 2); ylabel("Biên độ", "fontsize", 2);

subplot(3, 2, 6);
plot(w, X_h, "k-", "LineWidth", 1.8);
xgrid(1, 1, 7);
title("(h) Dãy tam giác cụt (M = 3): X(0) = 37", "fontsize", 2);
xlabel("\omega (rad)", "fontsize", 2); ylabel("Biên độ", "fontsize", 2);
