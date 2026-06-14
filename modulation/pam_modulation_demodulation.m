%% Pulse Amplitude Modulation (PAM) and Demodulation
% Course: Communication Systems
% Date: 2025-2-15

%% clearation cell  
clear;  
clc;  
close all;  

%% define parameters  

fs = 1000; % sampling frequency (hz)  
t = 1; % duration of the signal (seconds)  
n = linspace(0, t, fs); % time vector  
f = (-fs/2:fs/2-1); % frequency vector for fft  

% generate the input signal  
m = sin(2*pi*5*n) - sin(2*pi*7*n) - sin(2*pi*10*n);  

% compute the fft of the input signal  
m_fft = fftshift(fft(m));  

% define carrier signal parameters  
fc = 100; % carrier frequency  
dutycycle = 50;  

% generate the carrier signal (rectangular pulse train)  
s = square(2*pi*fc*n, dutycycle); % carrier signal  
s(find(s<0)) = 0; % make it unipolar  

% compute the fft of the carrier signal  
s_fft = fftshift(fft(s));  

% implement pam modulation  
pam = s .* m; % pam signal  

% compute the fft of the pam-modulated signal  
pam_fft = fftshift(fft(pam));  


%% plotting 

% plot the original input signal in time domain  
subplot(4,2,1);  
plot(n, m);  
ylim([-3 3]);  
xlabel('time (s)');  
ylabel('amplitude');  
title('original input signal (time domain)');  

% plot the original input signal in frequency domain  
subplot(4,2,2);  
plot(f, abs(m_fft)/fs);  
xlabel('frequency (hz)');  
ylabel('magnitude');  
title('original input signal (frequency domain)');  

% plot the pam-modulated signal in time domain  
subplot(4,2,3);  
plot(n, pam);  
ylim([-3 3]);  
xlabel('time (s)');  
ylabel('amplitude');  
title('pam-modulated signal (time domain)');  

% plot the pam-modulated signal in frequency domain  
subplot(4,2,4);  
plot(f, abs(pam_fft)/fs);  
xlabel('frequency (hz)');  
ylabel('magnitude');  
title('pam-modulated signal (frequency domain)');  

% add noise to the modulated signal to simulate a real-world transmission channel  
noisy_pam = awgn(pam, 10, 'measured'); % add gaussian white noise  

% compute the fft of the noisy pam signal  
noisy_pam_fft = fftshift(fft(noisy_pam));  

% plot the noisy received signal in time domain  
subplot(4,2,5);  
plot(n, noisy_pam);  
ylim([-3 3]);  
xlabel('time (s)');  
ylabel('amplitude');  
title('noisy received signal (time domain)');  

% plot the noisy received signal in frequency domain  
subplot(4,2,6);  
plot(f, abs(noisy_pam_fft)/fs);  
xlabel('frequency (hz)');  
ylabel('magnitude');  
title('noisy received signal (frequency domain)');  

% implement the demodulation process using a low-pass filter  
fpass = 10; % cutoff frequency of the low-pass filter (hz)  
r = lowpass(noisy_pam, fpass, fs); % apply low-pass filter  

% compute the fft of the demodulated signal  
r_fft = fftshift(fft(r));  

% plot the demodulated signal in time domain  
subplot(4,2,7);  
plot(n, r);  
ylim([-3 3]);  
xlabel('time (s)');  
ylabel('amplitude');  
title('demodulated signal (time domain)');  

% plot the demodulated signal in frequency domain  
subplot(4,2,8);  
plot(f, abs(r_fft)/fs);  
xlabel('frequency (hz)');  
ylabel('magnitude');  
title('demodulated signal (frequency domain)');  

% compare the original and demodulated signals in time domain  
figure;  
plot(n, m, 'b', n, r, 'r');  
legend('original signal', 'demodulated signal');  
title('comparison of original and demodulated signals (time domain)');  
xlabel('time (s)');  
ylabel('amplitude');  

% compare the original and demodulated signals in frequency domain  
figure;  
plot(f, abs(m_fft)/fs, 'b', f, abs(r_fft)/fs, 'r');  
legend('original signal', 'demodulated signal');  
title('comparison of original and demodulated signals (frequency domain)');  
xlabel('frequency (hz)');  
ylabel('magnitude');  