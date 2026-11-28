clc; clear;close all; 
N1 = 4;
N2 = 16;
N3 = 32;

f1 = 150;

fs = 1000;

b = fir1(N3,f1/(fs/2));

freqz(b,1,512)