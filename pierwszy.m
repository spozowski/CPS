clc;clear;
A = rand(20);
A(1,:) = 1;
A(20,:) = 10;
x = 1:1:20;
f = 0.0001;
t = -2:f:2;

p = -2:f:2;

for i = 1:length(p)
    if p(i) <= -0.5  
        p(i) = 0;
    elseif p(i) >= 0.5
        p(i) = 0;
    else
        p(i) = 1;
    end
end

tro = -2:f:2;

for j = 1:length(tro)
    if tro(j) <= -1
        tro(j) = 0;
    elseif tro(j) >= 1
        tro(j) = 0;
    else
        tro(j) = 1 - abs(tro(j));
    end
end

s = -2:f:2;

for l = 1:length(s)
    if s(l) <= -0.25
        s(l) = 0;
    elseif s(l) >= 0.25
        s(l) = 0;
    else
        s(l) = (1 + cos(4 * pi * s(l))) / 2;
    end
end


figure(1)
subplot(3,1,1)
plot(t,p, 'b')
xlabel('')
ylabel('')
grid on
subplot(3,1,2)
plot(t,tro, 'r')
xlabel('')
ylabel('')
grid on
subplot(3,1,3)
plot(t,s, 'c')
xlabel('')
ylabel('')
grid on;

