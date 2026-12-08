clc; clear; close all;

obraz = imread('zdjecie.png');

% --- SKALOWANIE (imresize) ---
% Zmniejszam obrazek o połowę, żeby było widać różnicę
obraz_pomniejszony = imresize(obraz, 0.5);

% --- OBRACANIE (imrotate) ---
% Obracam o 45 stopni w lewo (domyślnie jest w lewo, czyli przeciwnie do wskazówek zegara)
obraz_obrocony = imrotate(obraz, 45);

% --- KADROWANIE (imcrop) ---
% Tutaj wycinam kawałek. Podaję wektor [x_min, y_min, szerokość, wysokość].
% Gdybym nic nie wpisał w nawiasie, MATLAB pozwoliłby mi wyciąć to myszką.
prostokat = [100, 100, 200, 150]; 
obraz_przyciety = imcrop(obraz, prostokat);

% --- PRZEKSZTAŁCENIE AFINICZNE (maketform + imtransform) ---
% Robię tutaj tzw. "shear" (pochylenie/ścinanie) obrazu.
% Macierz przekształcenia 3x3. Współczynnik 0.5 przy drugim '0' w pierwszym wierszu 
% sprawia, że obraz się pochyla.
macierz_przeksztalcenia = [1, 0.5, 0; 
    0, 1,   0; 
    0, 0,   1];

% Tworzę strukturę transformacji typu 'affine'
T = maketform('affine', macierz_przeksztalcenia);

% Aplikuję ją na obrazek. UWAGA: imtransform może obciąć rogi, 
% jeśli nowy obraz wyjdzie poza oryginalne wymiary.
obraz_przeksztalcony = imtransform(obraz, T);


% --- WYŚWIETLANIE W OKIENKACH ---

figure('Name', 'Oryginał');
imshow(obraz);
title('Oryginalny obraz');

figure('Name', 'Skalowanie - imresize');
imshow(obraz_pomniejszony);
title('Skalowanie: imresize (skala 0.5)');

figure('Name', 'Obracanie - imrotate');
imshow(obraz_obrocony);
title('Obracanie: imrotate (45 stopni)');

figure('Name', 'Kadrowanie - imcrop');
imshow(obraz_przyciety);
title('Kadrowanie: imcrop (wycięty fragment 200x150)');

figure('Name', 'Transformacja afiniczna - imtransform');
imshow(obraz_przeksztalcony);
title('Przekształcenie: maketform + imtransform (shear)');