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
    znak = 1;
   
    for i = 1:ii(j)
        n = 2*i - 1;                               
        z = z + (2*A)/pi * znak * (1/n) * cos(n*omega*t);
        znak = -znak;

    end
    z = (A/2)+(z);
    x(j,:) = z;
end

% x1 = 0;
% znak = 1;
% for i = 1:i1
%     n = 2*i - 1;                               
%     x1 = x1 + (2*A)/pi * znak * (1/n) * cos(n*omega*t);
%     znak = -znak;
% 
% end
% x1 = (A/2)+(x1);
% 
% x2 = 0;
% znak = 1;
% for i = 1:i2
%     n = 2*i - 1;                               
%     x2 = x2 + (2*A)/pi * znak * (1/n) * cos(n*omega*t);
%     znak = -znak;
% end
% x2 = (A/2)+(x2);
% 
% x3 = 0;
% znak = 1;
% for i = 1:i3
%     n = 2*i - 1;                               
%     x3 = x3 + (2*A)/pi * znak * (1/n) * cos(n*omega*t);
%     znak = -znak;
% end
% x3 = (A/2)+(x3);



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