%Ćwiczenie: algorytm szybkiej transformacji Fouriera FFT
clear all;
% generacja sygnału
N = 8;                 % liczba próbek musi być potęgą 2
x = 0:N-1;
typBitReverse = 2;
typFFT = 2;
% kopia sygnału
xc = x;

% odwracanie bitów - wersja wolna
if (typBitReverse == 1)
    MSB = log2(N);
    y = zeros(1,N);
    for n = 0:N-1
        k = n;          % kopia, nie modyfikujemy zmiennej pętli
        nr = 0;
        for m = 1:MSB
            if (rem(k,2) == 0)
                k = k/2;
            else
                nr = nr + 2^(MSB-m);
                k = (k-1)/2;
            end
        end
        y(nr+1) = x(n+1);
    end
    x = y;
end

% odwracanie bitów - wersja szybsza
if (typBitReverse == 2)
    a = 1;
    for b = 1:N-1
        if (b < a)
            T = x(a);
            x(a) = x(b);
            x(b) = T;
        end
        c = N/2;        % <-- było: x = N/2;
        while (c < a)
            a = a - c;
            c = c/2;
        end
        a = a + c;
    end
end

% FFT wolna
if (typFFT == 1)
    for e = 1:log2(N)
        SM  = 2^(e-1);
        LB  = N/(2^e);
        LBM = 2^(e-1);
        OMB = 2^e;
        W = exp(-1j*2*pi/2^e);
        for b = 1:LB
            for m = 1:LBM   % <-- było: LMB
                g = (b-1)*OMB + m;
                d = g + SM;
                xgora = x(g);
                xdol  = x(d) * W^(m-1);
                x(g) = xgora + xdol;
                x(d) = xgora - xdol;
            end
        end
    end
end

% FFT szybka
if (typFFT == 2)
    for e = 1:log2(N)
        L = 2^e;
        M = 2^(e-1);
        Wi = 1;
        W = cos(2*pi/L) - 1j*sin(2*pi/L);
        for m = 1:M
            for g = m:L:N
                d = g + M;
                T = x(d) * Wi;
                x(d) = x(g) - T;
                x(g) = x(g) + T;
            end
            Wi = Wi * W;
        end
    end
end

xc = fft(xc);
blad_real = max(abs(real(x - xc)))
blad_imag = max(abs(imag(x - xc)))