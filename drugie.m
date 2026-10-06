clc;clear;
A = 0.5;
B = 0.9;
fs = 2000;
k = 1/fs;
f1 = 200;
f2 = 350;
t = 0:k:2;
omega1 = f1*pi*2;
omega2 = f2*pi*2;

y1 = A*sin(omega1*t);
y2 = B*cos(omega2*t);

y3 = y1 + y2;
y4 = y1 - y2;

figure(1)
subplot(4,1,1)
plot(t,y1, 'b')
subplot(4,1,2)
plot(t,y2, 'b')
subplot(4,1,3)
plot(t,y3, 'b')
subplot(4,1,4)
plot(t,y4, 'b')
