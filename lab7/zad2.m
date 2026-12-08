clc; clear;close all; 
fs = 1000; f1 = 150; Wn = f1/(fs/2);
rzedy = [4 16 32]; %rzędy filtrów
okna = {'Hamming', 'Hanning', 'Czybyszew' };
R = 50; %tłumienie dla okna czybyszewa

for k = 1:3
    for N = rzedy
        switch k
            case 1, w = hamming(N+1);
            case 2, w = hann(N+1);
            case 3, w = chebwin(N+1, R);
        end
        
        b = fir1(N, Wn, 'low', w);
        [H, f] = freqz(b, 1, 1024, fs);
        
        figure; stem(0:N, b); grid on
        title(sprintf('Odp. impulsowa, okno %s, N=%d', okna{k}, N))
        xlabel('n [próbka]'); ylabel('h(n)')

        figure; plot(f, 20*log10(abs(H))); grid on
        title(sprintf('Ch. amplitudowa, okno %s, N=%d', okna{k}, N))
        xlabel('f [Hz]'); ylabel('|H(f)| [dB]')

        figure; plot(f, angle(H)*180/pi); grid on
        title(sprintf('Ch. fazowa, okno %s, N=%d', okna{k}, N))
        xlabel('f [Hz]'); ylabel('\phi(f) [°]')

        figure; zplane(b, 1)
        title(sprintf('Zera i bieguny, okno %s, N=%d', okna{k}, N))
    end
end



