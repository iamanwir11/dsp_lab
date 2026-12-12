clc;
clear;
close;

// Cho dãy x(n) = {1, 0, -1, 2, 3} với gốc n = 0 tại phần tử 2
// Mở rộng đối xứng trên n = -3:3: x(n) = [1, 0, -1, 2, 3, 0, 0]
n_vec = -3:3;
x_val = [1, 0, -1, 2, 3, 0, 0];

// 1. Phân tách thành phần chẵn x_e(n) và lẻ x_o(n)
//    x_e(n) = [x(n) + x(-n)] / 2
//    x_o(n) = [x(n) - x(-n)] / 2
x_flip = x_val($:-1:1); // x(-n)
x_e = (x_val + x_flip) / 2;
x_o = (x_val - x_flip) / 2;

// 2. Tính DTFT thực nghiệm
w = linspace(-%pi, %pi, 1000);
X_total = zeros(w);
X_R = zeros(w); // Biến đổi của x_e(n)
X_I = zeros(w); // -j * Biến đổi của x_o(n)

for idx = 1:length(w)
    X_total(idx) = sum(x_val .* exp(-%i * w(idx) * n_vec));
    X_R(idx) = sum(x_e .* cos(w(idx) * n_vec)); // x_e thực chẵn => X_R thực chẵn
    X_I(idx) = sum(-x_o .* sin(w(idx) * n_vec)); // x_o thực lẻ => j*X_I thuần ảo lẻ
end

// 3. Tín hiệu tổng hợp: Y(w) = X_I(w) + X_R(w) * exp(j * 2 * w)
//    Theo lý thuyết IDTFT: y(n) = -j * x_o(n) + x_e(n+2)
//    Kiểm chứng phần thực của y(n): y_real(n) = x_e(n+2)
//    Kiểm chứng phần ảo của y(n):   y_imag(n) = -x_o(n)

f_p411 = figure(411);
f_p411.figure_name = "Proakis Problem 4.11: DTFT Symmetry & Even-Odd Decomposition";
f_p411.background = 8;

// Tín hiệu gốc và các thành phần chẵn lẻ
subplot(2, 2, 1);
plot2d3(n_vec, x_val, 2);
plot(n_vec, x_val, "bo", "MarkerSize", 6, "LineWidth", 1.5);
xgrid(1, 1, 7);
title("Tín hiệu gốc x(n) trên n = -3..3", "fontsize", 2);
xlabel("Chỉ số mẫu n", "fontsize", 2); ylabel("x(n)", "fontsize", 2);

subplot(2, 2, 2);
plot2d3(n_vec, x_e, 3);
plot(n_vec, x_e, "go", "MarkerSize", 6, "LineWidth", 1.5);
plot2d3(n_vec, x_o, 5);
plot(n_vec, x_o, "rx", "MarkerSize", 8, "LineWidth", 2);
xgrid(1, 1, 7);
title("Phân tích: x_e(n) (xanh lá, chẵn) và x_o(n) (đỏ, lẻ)", "fontsize", 2);
xlabel("Chỉ số mẫu n", "fontsize", 2); ylabel("Biên độ", "fontsize", 2);
legend(["x_e(n) (Phần chẵn)", "x_o(n) (Phần lẻ)"]);

// Phổ thực X_R(w) và phổ ảo X_I(w)
subplot(2, 2, 3);
plot(w, X_R, "b-", "LineWidth", 2);
plot(w, X_I, "r--", "LineWidth", 2);
xgrid(1, 1, 7);
title(["Tính chất đối xứng DTFT: X_R(\omega) (thực, chẵn) và X_I(\omega) (thực, lẻ)"; ...
       "Re\{X(\omega)\} = \mathcal{F}\{x_e(n)\}; Im\{X(\omega)\} = \mathcal{F}\{-j\cdot x_o(n)\}"], "fontsize", 2);
xlabel("\omega (rad)", "fontsize", 2); ylabel("Biên độ phổ", "fontsize", 2);
legend(["X_R(\omega) = Re{X}", "X_I(\omega) = Im{X}"]);

// Tín hiệu tái cấu trúc y(n)
subplot(2, 2, 4);
n_y = -5:5;
y_real = zeros(n_y);
y_imag = zeros(n_y);
for idx = 1:length(n_y)
    n_shift = n_y(idx) + 2;
    if n_shift >= -3 & n_shift <= 3 then
        y_real(idx) = x_e(n_shift + 4); // x_e(n+2)
    end
    n_curr = n_y(idx);
    if n_curr >= -3 & n_curr <= 3 then
        y_imag(idx) = -x_o(n_curr + 4); // -x_o(n)
    end
end
plot2d3(n_y, y_real, 2);
plot(n_y, y_real, "bo", "MarkerSize", 6, "LineWidth", 1.5);
plot2d3(n_y, y_imag, 5);
plot(n_y, y_imag, "ro", "MarkerSize", 6, "LineWidth", 1.5);
xgrid(1, 1, 7);
title(["Tín hiệu tái cấu trúc: y(n) = \mathcal{F}^{-1}\{X_I(\omega) + X_R(\omega)e^{j2\omega}\}"; ...
       "Phần thực: x_e(n+2); Phần ảo: -x_o(n)"], "fontsize", 2);
xlabel("Chỉ số mẫu n", "fontsize", 2); ylabel("y(n)", "fontsize", 2);
legend(["Re{y(n)} = x_e(n+2)", "Im{y(n)} = -x_o(n)"]);
