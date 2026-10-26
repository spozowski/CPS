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

    for i = 0:ii(j)
        n = 2*i - 1;                               
        z = z + (4*A)/(pi^2) * 1/(2*i + 1)^2 * cos((2*i+1)*omega*t) ;

    end

    z = (A/2)-(z);
    x(j,:) = z;
end

% x1 = 0;
% for i = 0:i1
%     n = 2*i - 1;                               
%     x1 = x1 + (4*A)/(pi^2) *((1)/(((2*i)+1))^2)* cos(((2*i)+1)*omega*t);
% 
% end
% x1 = (A/2)-(x1);
% 
% x2 = 0;
% for i = 0:i2
%     n = 2*i - 1;                               
%     x2 = x2 + (4*A)/(pi^2) *((1)/(((2*i)+1))^2)* cos(((2*i)+1)*omega*t);
% 
% end
% x2 = (A/2)-(x2);
% 
% x3 = 0;
% for i = 0:i3
%     n = 2*i - 1;                               
%     x3 = x3 + (4*A)/(pi^2) *((1)/(((2*i)+1))^2)* cos(((2*i)+1)*omega*t);
% 
% end
% x3 = (A/2)-(x3);
% 
% 
% figure(1)
% subplot(3,1,1)
% plot(t,x1)
% grid on;
% subplot(3,1,2)
% plot(t,x2)
% grid on;
% subplot(3,1,3)
% plot(t,x3)
% grid on; 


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