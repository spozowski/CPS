clc; clear; close all;

nazwa_pliku = 'zdjecie.png'; 
obraz_rgb = imread(nazwa_pliku);

% 1. Najpierw sprawdzam, co to za obraz, bo czasem pliki potrafią zaskoczyć (np. indeksowane)
info = imfinfo(nazwa_pliku);
disp(['Format: ', info.Format, ', Głębia: ', num2str(info.BitDepth)]);

% 2. Robię konwersje według schematu z rysunku:

% RGB -> Monochromatyczny (szary)
obraz_szary = rgb2gray(obraz_rgb);

% Monochromatyczny -> Binarny (używam progu 0.5, ale można pokombinować)
obraz_binarny = im2bw(obraz_szary, 0.5);

% RGB -> Indeksowany (zmniejszam do 256 kolorów, bo tyle standardowo wystarcza)
[obraz_ind, mapa_kolorow] = rgb2ind(obraz_rgb, 256);

% Indeksowany -> z powrotem na RGB (żeby sprawdzić, czy dużo straciliśmy na jakości)
obraz_ind_na_rgb = ind2rgb(obraz_ind, mapa_kolorow);

% Monochromatyczny -> Indeksowany
[obraz_szary_ind, mapa_szara] = gray2ind(obraz_szary, 256);

% Tablica MATLABA -> Monochromatyczny (mat2gray normalizuje macierz do przedziału 0-1)
macierz_bzdur = magic(256); 
obraz_z_macierzy = mat2gray(macierz_bzdur);

% 3. Wyświetlanie wyników w okienkach

figure('Name', 'Oryginał');
imshow(obraz_rgb);
title('Oryginalny obraz RGB');

figure('Name', 'Szary (rgb2gray)');
imshow(obraz_szary);
title('Po rgb2gray - monochromatyczny');

figure('Name', 'Binarny (im2bw)');
imshow(obraz_binarny);
title('Po im2bw - binarny (próg 0.5)');

figure('Name', 'Indeksowany (rgb2ind)');
imshow(obraz_ind, mapa_kolorow);
title('Po rgb2ind - indeksowany');

figure('Name', 'Indeksowany -> RGB');
imshow(obraz_ind_na_rgb);
title('Po ind2rgb - powrót do RGB');

figure('Name', 'Szary -> Indeksowany');
imshow(obraz_szary_ind, mapa_szara);
title('Po gray2ind');

figure('Name', 'Tablica -> Szary');
imshow(obraz_z_macierzy);
title('Po mat2gray - z macierzy magic()');

% Osobne okno z tekstem z imfinfo (zamiast wywalania tego do konsoli)
figure('Name', 'Info o pliku (imfinfo)');
axis off;
tekst_info = sprintf('PLIK: %s\nFormat: %s\nWymiary: %dx%d pikseli\nGłębia: %d bitów\nTyp kolorów: %s', ...
    info.Filename, info.Format, info.Width, info.Height, info.BitDepth, info.ColorType);
text(0.1, 0.5, tekst_info, 'FontSize', 12, 'FontName', 'Consolas');