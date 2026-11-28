clc; clear; close all;

fs = 1000;
L  = [-0.005717 -0.02166 -0.06795 -0.1233 0.8516 ...
    -0.1233   -0.06795 -0.02166 -0.005717];
M = [1];

% delta kroneckera

N_prob = 40; 
n = 0:(N_prob-1);    
t = n / fs;             


delta = zeros(1, N_prob);
delta(1) = 1;   

N = 1024; % Liczba punktów (rozdzielczość charakterystyki)
[H, f] = freqz(L, M, N, fs);

% 3. Przepuszczamy deltę przez filtr (to jest właśnie odpowiedź impulsowa)
h_kronecker = filter(L, M, delta);

% 4. Rysowanie wykresów
figure(1);

% Wykres wejścia (Delty Kroneckera)
subplot(2,1,1);
stem(t, delta, 'filled', 'LineWidth', 1.5, 'MarkerSize', 6);
title('Sygnał wejściowy: Delta Kroneckera \delta[n]');
xlabel('Czas [s]');
ylabel('Amplituda');
ylim([-0.1 1.2]);      % Ustawienie osi Y dla lepszej czytelności
grid on;

% Wykres wyjścia (Odpowiedzi impulsowej)
subplot(2,1,2);
stem(t, h_kronecker, 'filled', 'LineWidth', 1.5, 'MarkerSize', 6, 'Color', 'r');
title('Sygnał wyjściowy: Odpowiedź impulsowa h[n]');
xlabel('Czas [s]');
ylabel('Amplituda');
grid on;

% Jedna figura z czterema wykresami
figure(2);

% 1) Odpowiedź impulsowa
subplot(2,2,1);
stem(t, h_kronecker, 'filled');
grid on;
xlabel('Czas [s]');
ylabel('Amplituda');
title('Odpowiedź impulsowa');

% 2) Charakterystyka amplitudowo-częstotliwościowa [dB]
subplot(2,2,2);
plot(f, 20*log10(abs(H)));
grid on;
xlabel('Częstotliwość [Hz]');
ylabel('Magnituda [dB]');
title('Charakterystyka amplitudowa');

% % 2) Charakterystyka amplitudowo-częstotliwościowa [dB]
% subplot(2,2,2);
% plot(f, abs(H));
% grid on;
% xlabel('Częstotliwość [Hz]');
% ylabel('Magnituda [dB]');
% title('Charakterystyka amplitudowa');

H_phase_deg = angle(H) * (180/pi);
% 3) Charakterystyka fazowo-częstotliwościowa [stopnie]
subplot(2,2,3);
plot(f, H_phase_deg, 'LineWidth', 1.5);
grid on;
xlabel('Częstotliwość [Hz]');
ylabel('Faza [stopnie]');
title('Charakterystyka fazowa');

% 4) Rozkład zer i biegunów
subplot(2,2,4);
zplane(L, M);
title('Rozkład zer i biegunów');


