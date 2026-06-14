%% clear cell
close all;clear all;clc;
%% Time vectors
fs = 500; % sampling frequency
t1 = linspace(0, 2, 1000);
t2 = linspace(2, 4, 1000);
t3 = linspace(4, 6, 1000);
t = [t1, t2, t3];
%% signals
y1 = sin(t1*2*pi*50);
y2 = sin(t2*2*pi*100);
y3 = sin(t2*2*pi*150);
%% Signals wit Noise
n1 = y1 + 0.5*(rand(size(t1))-0.5);
n2 = y2 + 0.5*(rand(size(t1))-0.5);
n3 = y3 + 0.5*(rand(size(t1))-0.5);
n = [n1, n2, n3];
% Frequency vector
N = length(n);
f = linspace(0, fs, N);
%% plotting original signals
figure(1)   %plot the signals
plot(t1, y1), grid;
hold on
plot(t2, y2)
hold on
plot(t3, y3)
title('Time Domain of Signal')
xlabel('Time(sec)')
ylabel('Power(mW)')
legend('50Hz', '100 Hz', '150 Hz')
%% plotting noisy signals
figure(2) %plot signals with noise
plot(t1, n1), grid;
hold on
plot(t2, n2)
hold on
plot(t3, n3)
title('Time Domain of Signal with nose')
xlabel('Time(sec)')
ylabel('Power(mW)')
legend('50Hz', '100 Hz', '150 Hz')
%% plotting filterd signals
figure(3)
lowpass(n, 40, fs)
figure(4)
highpass(n, 120, fs)
figure(5)
bandpass(n, [70 120], fs)