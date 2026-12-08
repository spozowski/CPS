clc; clear; close all;

dB1 = 3;
dB2 = 20;
N = 2; % wtedy wychodzi rząd 4
fo1 =200;
fo2 =300;
fs = 1000;

Wn1 = fo1/(fs/2);
Wn2 = fo2/(fs/2);

Wn = [Wn1 Wn2];
[b,a] = ellip(N,dB1,dB2,Wn,"stop");
% Odpowiedź impulsowa
[h, t] = impz(b, a);

% Zera i bieguny
z = roots(b);     % zera   (licznik)
p = roots(a);     % bieguny (mianownik)

% Charakterystyka częstotliwościowa (amplituda i faza)
[H, f] = freqz(b, a, [], fs);   % f w Hz

% Jedna figura z czterema wykresami
figure(1);

% 1) Odpowiedź impulsowa
subplot(2,2,1);
stem(t, h, 'filled');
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


% 3) Charakterystyka fazowo-częstotliwościowa [stopnie]
subplot(2,2,3);
plot(f, unwrap(angle(H))*180/pi);
grid on;
xlabel('Częstotliwość [Hz]');
ylabel('Faza [stopnie]');
title('Charakterystyka fazowa');

% 4) Rozkład zer i biegunów
subplot(2,2,4);
zplane(b, a);
title('Rozkład zer i biegunów');

% Wypisanie współczynników i informacji o stabilności
fprintf('Współczynniki b: %s\n', mat2str(b,6));
fprintf('Współczynniki a: %s\n', mat2str(a,6));
fprintf('\nZera H(z):     %s\n', mat2str(z.',4));
fprintf('Bieguny H(z):  %s\n', mat2str(p, 4));
fprintf('Moduły biegunów |p_i|: %s\n', mat2str(abs(p).',4));
