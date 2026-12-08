clc; clear; close all;
rzedy = [ 4 16 32 64];
fs = 1000;

F = [0 0.1 0.2 0.3 0.4 0.5 0.6 0.7 0.8 0.9 1];
A = [1 1 1 0.5 0.5 0.7 0.7 0.7 0.1 0.1 0.1];


for N = rzedy
    [b,a] = yulewalk(N,F,A);
    [H, f] = freqz(b, 1, 1024, fs);
    
    figure;
    subplot(2,2,1)
    stem(0:N, b); grid on
    title(sprintf('Odp. impulsowa,N=%d', N))
    xlabel('n [próbka]'); ylabel('h(n)')
    
    subplot(2,2,2)
    plot(f, 20*log10(abs(H))); grid on
    title(sprintf('Ch. amplitudowa, N=%d', N))
    xlabel('f [Hz]'); ylabel('|H(f)| [dB]')
    
    subplot(2,2,3)
    plot(f, angle(H)*180/pi); grid on
    title(sprintf('Ch. fazowa, N=%d', N))
    xlabel('f [Hz]'); ylabel('\phi(f) [°]')
    
    subplot(2,2,4)
    zplane(b, 1)
    title(sprintf('Zera i bieguny, N=%d', N))
end