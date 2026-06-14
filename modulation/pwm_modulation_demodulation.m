%% Pulse Width Modulation (PWM) and Demodulation
% Course: Communication Systems
% Date: 2025-2-23

%% clearation cell  

clc;
close all;
clear all;

%% the procces 
% Define parameters
Fs = 1000; % Sampling frequency
T = 1/Fs;
t = 0:T:1; % Time vector

% input signal 
f = sin(10*pi*t) - sin(14*pi*t) - sin(20*pi*t);

% sawtooth carrier 
sawtooth_freq = 50; % Frequency of sawtooth wave
sawtooth = sawtooth(2*pi*sawtooth_freq*t+pi);

% Modulation
pwm = f > sawtooth; % Generate PWM signal

% Demodulation 
demodulated = filter(ones(1,50)/50,1,pwm); % Simple low-pass filtering

demodulated = demodulated - mean(demodulated); % Normalize

%% plotting


% original 
subplot(4,1,1);
plot(t,f, 'b');
ylim([-2 2]);
xlabel('Time');
ylabel('Original Signal');
grid on;
title('Original Signal');

% sawtooth signal
subplot(4,1,2);
plot(t,sawtooth, 'r');
ylim([-2 2]);
xlabel('Time');
ylabel('Sawtooth Signal');
grid on;
title('Sawtooth Carrier Signal');

% PWM signal
subplot(4,1,3);
plot(t,pwm, 'k');
ylim([-0.5 1.5]);
xlabel('Time');
ylabel('PWM Signal');
grid on;
title('PWM Modulated Signal');

% demodulated signal
subplot(4,1,4);
plot(t,demodulated, 'g');
ylim([-2 2]);
xlabel('Time');
ylabel('Demodulated Signal');
grid on;
title('Demodulated Signal');
