clc;
clear;
close all;

% Multiplication-based AM / DSB-SC experiment
n = 0:1000-1;
Am = 4;               % Message amplitude
Ac = 5;               % Carrier amplitude
fc = 1000;            % Carrier frequency (Hz)
fm = 100;             % Message frequency (Hz)
fs = 5000;            % Sampling frequency (Hz)

m = Am/Ac;            % Amplitude ratio (0.8)

CariSig = Ac*sin(2*pi*fc/fs*n);
MesSig = Am*sin(2*pi*fm/fs*n);
y = MesSig.*CariSig;

figure;
subplot(3,1,1);
plot(n,CariSig); grid on;
title('Carrier Signal'); xlabel('Index n'); ylabel('Amplitude');

subplot(3,1,2);
plot(n,MesSig); grid on;
title('Message Signal'); xlabel('Index n'); ylabel('Amplitude');

subplot(3,1,3);
plot(n,y); grid on;
title('Amplitude-Modulated Product Signal (DSB-SC)');
xlabel('Index n'); ylabel('Amplitude');

sgtitle('Amplitude Modulation Experiment');
