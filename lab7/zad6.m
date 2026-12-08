clc; clear; close all;

A = 1;
fp = 1000;
k = 1/fp;
t = linspace(0:fp:1.023);
f1 = 150;
f2 = 250;
f3 = 400;

omega1 = f1*pi*2;
omega2 = f2*pi*2;
omega3 = f3*pi*2;

y = A*sin(omega1*t) + A*sin(omega2*t) + A*sin(omega3*t);


