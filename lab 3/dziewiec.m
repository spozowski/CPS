clc; clear; close all;
f = 1;
k = 0.0001;
t_k = 3;
A = 0.5;


i1 = 5;
i2 = 50;
i3 = 1000;
ii = [i1 i2 i3];
jj = 3;
t = 0:k:t_k;

omega = 2 * pi * f; 
x = zeros(jj, length(t));
z = 0;

for j = 1:jj
    z = x(j,:);

    for i = 1:ii(j)                               
        z = z + (2*A)/(pi) * ((1)/(4*i^2-1))*cos(2*i*omega*t);

    end

    z = (A/pi)+(A/2*sin(omega*t))-(z);
    x(j,:) = z;
end


figure(1)
subplot(3,1,1)
plot(t,x(1,:))
grid on;
subplot(3,1,2)
plot(t,x(2,:))
grid on;
subplot(3,1,3)
plot(t,x(3,:))
grid on; 