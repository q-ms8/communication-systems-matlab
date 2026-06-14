close all;clear;clc;
%% Sampling settings
Fs = 1000;              % Sampling frequency
T = 1/Fs;               % Sampling period
L = 6000;               % Total length
t = (0:L-1)*T;          % Time vector
%% Construct signal
y1 = sin(2*pi*50*t(1:2000));     % 0-2s: 50 Hz
y2 = sin(2*pi*100*t(2001:4000)); % 2-4s: 100 Hz
y3 = sin(2*pi*150*t(4001:6000)); % 4-6s: 150 Hz
signal = [y1, y2, y3];
%% Add noise
rng(1); % for consistent result
noise = 0.5 * (rand(1, L) - 0.5);
noisy_signal = signal + noise;
%% Simple filtering!
filtered_lp = lowpass(noisy_signal, 40, Fs);           % Lowpass < 40 Hz
filtered_bp = bandpass(noisy_signal, [70 120], Fs);    % Bandpass 70–120 Hz
filtered_hp = highpass(noisy_signal, 120, Fs);         % Highpass > 120 Hz

%% Frequency domain
NFFT = 1024;
f = Fs*(0:(NFFT/2))/NFFT;
Y_noisy = fft(noisy_signal, NFFT)/L;
Y_lp = fft(filtered_lp, NFFT)/L;
Y_bp = fft(filtered_bp, NFFT)/L;
Y_hp = fft(filtered_hp, NFFT)/L;
%% Plot Lowpass
figure;
subplot(2,1,1)
plot(t, noisy_signal, 'b'); hold on;
plot(t, filtered_lp, 'r');
title('Lowpass Filtering (Fpass = 40 Hz)');
xlabel('Time (s)'); ylabel('Amplitude'); grid on;
legend('Original', 'Filtered');
subplot(2,1,2)
plot(f, 2*abs(Y_noisy(1:NFFT/2+1)), 'b'); hold on;
plot(f, 2*abs(Y_lp(1:NFFT/2+1)), 'r');
title('Power Spectrum (Lowpass)');
xlabel('Frequency (Hz)'); ylabel('Power Spectrum'); grid on;
legend('Original', 'Filtered');
%% Plot Bandpass
figure;
subplot(2,1,1)
plot(t, noisy_signal, 'b'); hold on;
plot(t, filtered_bp, 'r');
title('Bandpass Filtering (Fpass = [70 120] Hz)');
xlabel('Time (s)'); ylabel('Amplitude'); grid on;
legend('Original', 'Filtered');
subplot(2,1,2)
plot(f, 2*abs(Y_noisy(1:NFFT/2+1)), 'b'); hold on;
plot(f, 2*abs(Y_bp(1:NFFT/2+1)), 'r');
title('Power Spectrum (Bandpass)');
xlabel('Frequency (Hz)'); ylabel('Power Spectrum'); grid on;
legend('Original', 'Filtered');
%% Plot Highpass
figure;
subplot(2,1,1)
plot(t, noisy_signal, 'b'); hold on;
plot(t, filtered_hp, 'r');
title('Highpass Filtering (Fpass = 120 Hz)');
xlabel('Time (s)'); ylabel('Amplitude'); grid on;
legend('Original', 'Filtered');
subplot(2,1,2)
plot(f, 2*abs(Y_noisy(1:NFFT/2+1)), 'b'); hold on;
plot(f, 2*abs(Y_hp(1:NFFT/2+1)), 'r');
title('Power Spectrum (Highpass)');
xlabel('Frequency (Hz)'); ylabel('Power Spectrum'); grid on;
legend('Original', 'Filtered');
