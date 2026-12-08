clc; clear; close all;
N   = 4;
fo1 = 200;
fo2 = 300;
Fs  = 1000;

%% Projekt: prototyp Butterwortha -> pasmowy -> biliniowa (z predistortion)
[z,p,k]   = buttap(N);
[A,B,C,D] = zp2ss(z,p,k);
u1 = 2*Fs*tan(fo1*(2*pi/Fs)/2);       % predistortion
u2 = 2*Fs*tan(fo2*(2*pi/Fs)/2);
Bw = u2 - u1;
Wo = sqrt(u1*u2);
[At,Bt,Ct,Dt] = lp2bp(A,B,C,D,Wo,Bw);
[Ad,Bd,Cd,Dd] = bilinear(At,Bt,Ct,Dt,Fs);
[bz,az]       = ss2tf(Ad,Bd,Cd,Dd);

%% Charakterystyki
f = linspace(0, Fs/2, 1024);          % oś w Hz, 0 ... Nyquist
H = freqz(bz, az, f, Fs);
L = 60;                               % liczba próbek odp. impulsowej
[h, n] = impz(bz, az, L);
Nf = 2*N;                             % rząd filtru pasmowego

%% Wykresy
figure;
subplot(2,2,1)
stem(n, h); grid on
title(sprintf('Odp. impulsowa, N=%d', Nf))
xlabel('n [próbka]'); ylabel('h(n)')

subplot(2,2,2)
plot(f, 20*log10(abs(H))); grid on
xline([fo1 fo2], 'r--');              % zadane krawędzie pasma
ylim([-80 5])
title(sprintf('Ch. amplitudowa, N=%d', Nf))
xlabel('f [Hz]'); ylabel('|H(f)| [dB]')

subplot(2,2,3)
plot(f, unwrap(angle(H))*180/pi); grid on
title(sprintf('Ch. fazowa, N=%d', Nf))
xlabel('f [Hz]'); ylabel('\phi(f) [°]')

subplot(2,2,4)
zplane(bz, az)
title(sprintf('Zera i bieguny, N=%d', Nf))