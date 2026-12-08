%% CPS - Zadanie 1: analiza ukladu cyfrowego H5(z), fs = 1000 Hz
clear; close all; clc;

fs = 1000;                 % czestotliwosc probkowania [Hz]
Ts = 1/fs;

% Wspolczynniki licznika (FIR) i mianownika
b = [-0.005717 -0.02166 -0.06795 -0.1233 0.8516 ...
     -0.1233 -0.06795 -0.02166 -0.005717];
a = 1;

%% 1. Odpowiedz impulsowa
N = 15;                         % liczba wyswietlanych probek
[h, n] = impz(b, a, N);

figure('Name','Odpowiedz impulsowa');
stem(n, h, 'filled', 'LineWidth', 1.2);
grid on;
xlabel('n [probki]  (t = n \cdot T_s,  T_s = 1 ms)');
ylabel('h[n]');
title('Odpowiedz impulsowa h[n] ukladu H_5(z)');

%% 2. Charakterystyka amplitudowo-czestotliwosciowa
Nf = 4096;
[H, f] = freqz(b, a, Nf, fs);   % f w [Hz], zakres 0 ... fs/2
magdB = 20*log10(abs(H));

figure('Name','Charakterystyka amplitudowa');
plot(f, magdB, 'LineWidth', 1.5);
grid on;
xlabel('f [Hz]');
ylabel('|H(f)| [dB]');
title('Charakterystyka amplitudowo-czestotliwosciowa');
xlim([0 fs/2]);
hold on;
yline(-3, 'r--', '-3 dB');
hold off;

%% 3. Charakterystyka fazowo-czestotliwosciowa
phaseDeg = rad2deg(angle(H));          % faza zawinieta (-180...180)
phaseUnw = rad2deg(unwrap(angle(H)));  % faza rozwinieta

figure('Name','Charakterystyka fazowa');
plot(f, phaseDeg, 'LineWidth', 1.5);
grid on;
xlabel('f [Hz]');
ylabel('\phi(f) [stopnie]');
title('Charakterystyka fazowo-czestotliwosciowa');
xlim([0 fs/2]); yticks(-180:90:180);

figure('Name','Charakterystyka fazowa (rozwinieta)');
plot(f, phaseUnw, 'LineWidth', 1.5);
grid on;
xlabel('f [Hz]');
ylabel('\phi(f) [stopnie]');
title('Charakterystyka fazowo-czestotliwosciowa (faza rozwinieta)');
xlim([0 fs/2]);

%% 4. Zera, bieguny, stabilnosc
z = roots(b);                         % zera
p = roots([1 zeros(1, length(b)-1)]); % bieguny: z^8 = 0 -> 8 x z=0

disp('Zera:');      disp(z);
disp('Moduly zer:'); disp(abs(z));
disp('Bieguny:');   disp(p);

figure('Name','Zera i bieguny');
zplane(b, a);
grid on;
title('Rozklad zer i biegunow H_5(z)');
xlabel('Re\{z\}'); ylabel('Im\{z\}');

if all(abs(p) < 1)
    disp('Wszystkie bieguny wewnatrz okregu jednostkowego -> uklad STABILNY');
else
    disp('Uklad NIESTABILNY');
end
fprintf('Stabilny wg isstable: %d\n', isstable(b, a));

%% 5. Struktura ukladu (postac bezposrednia FIR)
figure('Name','Struktura ukladu', 'Color', 'w', 'Position', [100 100 1100 380]);
hold on; axis off; axis equal;
M  = length(b);      % 9 wspolczynnikow
dx = 2;              % odstep miedzy galeziami
yTop = 0; yMul = -1.5; ySum = -3;

text(-1.6, yTop, 'x[n]', 'FontSize', 11);
plot([-0.8 0], [yTop yTop], 'k');
for k = 0:M-1
    xk = k*dx;
    plot(xk, yTop, 'k.', 'MarkerSize', 14);           % wezel
    % opoznienie z^-1 miedzy wezlami
    if k < M-1
        rectangle('Position', [xk+0.6 yTop-0.3 0.8 0.6]);
        text(xk+0.68, yTop, 'z^{-1}', 'FontSize', 10);
        plot([xk xk+0.6], [yTop yTop], 'k');
        plot([xk+1.4 xk+dx], [yTop yTop], 'k');
    end
    % galaz do mnoznika
    plot([xk xk], [yTop yMul+0.35], 'k');
    patch([xk-0.35 xk+0.35 xk], [yMul+0.35 yMul+0.35 yMul-0.35], 'w');  % mnoznik
    text(xk+0.4, yMul, sprintf('b_%d', k), 'FontSize', 10);
    plot([xk xk], [yMul-0.35 ySum+0.25], 'k');
    % sumator
    rectangle('Position', [xk-0.25 ySum-0.25 0.5 0.5], 'Curvature', [1 1]);
    text(xk-0.13, ySum, '+', 'FontSize', 11);
    if k < M-1
        plot([xk+0.25 xk+dx-0.25], [ySum ySum], 'k');
    end
end
plot([(M-1)*dx+0.25 (M-1)*dx+1], [ySum ySum], 'k');
text((M-1)*dx+1.1, ySum, 'y[n]', 'FontSize', 11);
title('Struktura bezposrednia (transwersalna) filtru FIR H_5(z)');
hold off;

% Wartosci kontrolne
fk = [0 100 200 300 400 500];
Hk = freqz(b, a, fk, fs);
disp(table(fk', abs(Hk(:)), 20*log10(abs(Hk(:))), ...
    'VariableNames', {'f_Hz','modul','modul_dB'}));