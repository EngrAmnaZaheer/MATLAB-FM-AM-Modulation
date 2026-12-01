clc;
clear;
close all;

% Frequency Modulation (FM)
t = 0:0.0001:1;       % High-resolution time vector
fm = 8;               % Message frequency (Hz)
fc = 50;              % Carrier frequency (Hz)
m = 2.6;              % FM modulation index

msg = sin(2*pi*fm*t);
carrier = sin(2*pi*fc*t);
y = sin(2*pi*fc*t + m*sin(2*pi*fm*t));

figure;
subplot(3,1,1);
plot(t,msg); grid on;
xlabel('Time (s)'); ylabel('Amplitude');
title('Message Signal');

subplot(3,1,2);
plot(t,carrier); grid on;
xlabel('Time (s)'); ylabel('Amplitude');
title('Carrier Signal');

subplot(3,1,3);
plot(t,y); grid on;
xlabel('Time (s)'); ylabel('Amplitude');
title('FM Signal');

sgtitle('Frequency Modulation (FM)');
