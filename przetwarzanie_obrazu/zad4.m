clc; clear; close all;

% Ładuję obrazki
img1 = imread('zdjecie.tiff'); 
img2 = imread('zdjecie.png');



% --- OPERACJE NA DWÓCH OBRAZACH ---

% 1. Dodawanie dwóch obrazów (imadd)
dodane_obrazy = imadd(img1, img2);

% 2. Odejmowanie dwóch obrazów (imabsdiff)
roznica_obrazow = imabsdiff(img1, img2);

% --- OPERACJE NA POJEDYNCZYM OBRAZIE (ARYTMETYKA) ---

% 3. Mnożenie (immultiply) - rozjaśniam obraz, mnożąc piksele przez 1.5
obraz_mnozony = immultiply(img1, 1.5);

% 4. Dodawanie/odejmowanie stałej wartości
obraz_dodany_stala = imadd(img1, 50); 
obraz_odjety_stala = imsubtract(img1, 50);

% --- OPERACJE PUNKTOWE I HISTOGRAM ---

% 5. Korekcja gamma (imadjust) - gamma 0.5 rozjaśnia obraz
obraz_gamma = imadjust(img1, [], [], 0.5); 

% 6. Wyrównanie histogramu (histeq)
obraz_wyrownany = histeq(img1);

% 7. Binaryzacja (im2bw) - stary sposób z ręcznym progiem
obraz_binarny_im2bw = im2bw(img1, 0.5);

% 8. Binaryzacja (imbinarize) - nowszy sposób, sam dobiera próg (Otsu)
obraz_binarny_imbinarize = imbinarize(img1);


% ==========================================
% WYŚWIETLANIE WYNIKÓW W OKIENKACH
% ==========================================

figure('Name', 'Oryginały');
subplot(1,2,1); imshow(img1); title('Obraz 1 (Cameraman)');
subplot(1,2,2); imshow(img2); title('Obraz 2 (Coins - dopasowany)');

figure('Name', 'Dodawanie i Odejmowanie obrazów');
subplot(1,2,1); imshow(dodane_obrazy); title('Dodawanie: imadd');
subplot(1,2,2); imshow(roznica_obrazow); title('Różnica: imabsdiff');

figure('Name', 'Mnożenie i dodawanie stałej');
subplot(1,3,1); imshow(img1); title('Oryginał');
subplot(1,3,2); imshow(obraz_mnozony); title('Mnożenie: immultiply (x1.5)');
subplot(1,3,3); imshow(obraz_dodany_stala); title('Dodawanie stałej (+50)');

figure('Name', 'Histogram');
imhist(img1);
title('Histogram obrazu Cameraman');

figure('Name', 'Korekcja Gamma i Wyrównanie Histogramu');
subplot(1,3,1); imshow(img1); title('Oryginał');
subplot(1,3,2); imshow(obraz_gamma); title('Korekcja gamma (imadjust, gamma=0.5)');
subplot(1,3,3); imshow(obraz_wyrownany); title('Wyrównanie histogramu (histeq)');

figure('Name', 'Binaryzacja');
subplot(1,3,1); imshow(img1); title('Oryginał');
subplot(1,3,2); imshow(obraz_binarny_im2bw); title('Binaryzacja: im2bw (próg 0.5)');
% Teraz to na 100% zadziała, bo img1 jest czystym 2D
subplot(1,3,3); imshow(obraz_binarny_imbinarize); title('Binaryzacja: imbinarize (Otsu)');