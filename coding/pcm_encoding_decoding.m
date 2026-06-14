%% Pulse Code Modulation (PCM) and Demodulation
% Course: Digital Communication Systems
% Date: 2025-3-10
% Description: This script implements Pulse Code Modulation (PCM) and demodulation
%              for a given input signal. The original signal, sampled signal,
%              quantized signal, encoded PCM signal, and demodulated signal are
%              plotted for analysis.

%% Clear Workspace and Close Figures
clc;
close all;
clear all;

%% Define Input Signal Parameters
% Frequencies of the sinusoidal components
frequencies = [5, 7, 10]; % Frequencies in Hz
sampling_freq = 50; % Sampling frequency in Hz (chosen to be higher than Nyquist rate)
duration = 1; % Duration of the signal in seconds

%% Generate the Input Signal
% The input signal is a combination of three sinusoidal components:
% f(t) = sin(2*pi*5*t) - sin(2*pi*7*t) - sin(2*pi*10*t)
t = 0:1/sampling_freq:duration;
f_t = sin(2*pi*frequencies(1)*t) - sin(2*pi*frequencies(2)*t) - sin(2*pi*frequencies(3)*t);

%% Plot the Original Input Signal
subplot(5,1,1);
plot(t, f_t);
title('Original Input Signal');
ylabel('Amplitude--->');
xlabel('Time--->');
grid on;

%% Sample the Signal
subplot(5,1,2);
stem(t, f_t);
title('Sampled Signal');
ylabel('Amplitude--->');
xlabel('Time--->');
grid on;

%% PCM Modulation
% Prompt the user to enter the number of bits for the PCM system
n = 10;
L = 2^n; % Number of quantization levels

%% Quantization Process
% Define quantization levels and quantize the signal
vmax = max(f_t);
vmin = min(f_t);
del = (vmax - vmin) / L; % Step size for quantization
part = vmin:del:vmax; % Partition levels
code = vmin-(del/2):del:vmax+(del/2); % Quantization levels
[ind, q] = quantiz(f_t, part, code); % Quantize the signal

% Adjust indices to ensure they are within valid range
ind = max(0, min(L-1, ind));

% Plot Quantized Signal
subplot(5,1,3);
stem(t, q);
title('Quantized Signal');
ylabel('Amplitude--->');
xlabel('Time--->');
grid on;

%% Encoding Process
% Convert quantized indices to binary code
code = de2bi(ind, n, 'left-msb');
coded = reshape(code', 1, []); % Flatten the binary code into a row vector

% Plot Encoded PCM Signal
subplot(5,1,4);
stairs(linspace(0, t(end), length(coded)), coded);
ylim([-1 2]);
title('Encoded PCM Signal');
ylabel('Amplitude--->');
xlabel('Time--->');
grid on;

%% Demodulation Process
% Reconstruct the signal from the binary code
qunt = reshape(coded, n, length(coded)/n); % Reshape binary code into n-bit groups
index = bi2de(qunt', 'left-msb'); % Convert binary to decimal indices
q_recovered = del * index + vmin + (del/2); % Reconstruct quantized signal

%% Plot Comparison: Original vs Demodulated Signal
subplot(5,1,5);
plot(t, f_t, 'b', 'LineWidth', 1.5); % Original signal in blue
hold on;
plot(t, q_recovered, 'r', 'LineWidth', 1.5); % Demodulated signal in red
title('Comparison: Original vs Demodulated Signal');
ylabel('Amplitude--->');
xlabel('Time--->');
legend('Original Signal', 'Demodulated Signal');
grid on;
hold off;

%% Conclusion
% The demodulated signal closely matches the original signal, demonstrating
% the effectiveness of the PCM modulation and demodulation process.