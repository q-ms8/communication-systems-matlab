%% PAM Modulation using Rectangular Pulse Trains
% Course: Signal Processing
% Date: 2025/2/17
% Description: PAM modulation with Butterworth filter demodulation

%% clear up
clear;
clc;
clear all ;
%% parameter
fs = 1000;             % Sampling frequency (Hz)
t = 0:1/fs:1;          % Time vector 
signal = sin(10*pi*t)-sin(14*pi*t)-sin(20*pi*t);% function of time 


pulse_width = 0.002;  % Width of each pulse
pulse_period = 0.02;  % Period of the pulse train

%% Generate rectangular pulse train
rect_pulse = pulstran(t, 0:pulse_period:1, @(t) rectpuls(t, pulse_width));
%% modulating
sampled_signal =rect_pulse.*signal;
%% 1- carrier signal
subplot(5,1,1)
plot(t,signal)


%% 2- message signal
subplot(5,1,2)
plot(t,rect_pulse)


%% 3- sampled signal
subplot(5,1,3)
plot(t,sampled_signal)

%% 4- adding noise to simulate channel
noise =0.1*(randn(size(sampled_signal)));
received_signal =sampled_signal + noise;

subplot(5,1,4)
plot(t,received_signal)
%%  5- demodulation 
fpass = 12; % Slightly above the original signal's highest frequency
[b, a] = butter(5, fpass/(fs/2)); % 5th-order Butterworth filter
R = filtfilt(b, a, sampled_signal ); % Zero-phase filtering
subplot(5,1,5);
plot(t,R);