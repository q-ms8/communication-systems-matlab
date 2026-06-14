clc;
close all;
clear all;

% Define input signal parameters
fs = 1000;            % Sampling frequency (Hz)
t = 0:1/fs:1;         % Time vector (1 second duration)
f1 = 10; f2 = 14; f3 = 20;  % Frequencies for input signal

% Generate the continuous-time input signal
m = sin(2 * pi * f1 * t) - sin(2 * pi * f2 * t) - sin(2 * pi * f3 * t);

% Generate sawtooth carrier signal for PWM
s = sawtooth(2 * pi * 10 * t + pi);

% PWM Modulation
n = length(s);
pwm = zeros(1, n);
for i = 1:n
    if (m(i) >= s(i))
        pwm(i) = 1;
    else
        pwm(i) = 0;
    end
end

% PWM Demodulation using Integrator-Based Approach
demod = filter(ones(1, 100)/100, 1, pwm);  % Simple low-pass filter

% Plot original input signal
figure;
subplot(4, 1, 1);
plot(t, m);
ylim([-3 3]);
xlabel('Time (s)');
ylabel('Input Signal');
title('Original Input Signal');
grid on;

% Plot sawtooth carrier signal
subplot(4, 1, 2);
plot(t, s);
ylim([-2 2]);
xlabel('Time (s)');
ylabel('Sawtooth Signal');
title('Sawtooth Carrier Signal');
grid on;

% Plot PWM signal
subplot(4, 1, 3);
plot(t, pwm);
ylim([-2 2]);
xlabel('Time (s)');
ylabel('PWM Signal');
title('PWM Modulated Signal');
grid on;

% Plot demodulated signal
subplot(4, 1, 4);
plot(t, demod);
ylim([-3 3]);
xlabel('Time (s)');
ylabel('Demodulated Signal');
title('Demodulated Signal');
grid on;

% Comparison of original and demodulated signals
figure;
plot(t, m, 'b', 'LineWidth', 1.5);
hold on;
plot(t, demod, 'r--', 'LineWidth', 1.5);
xlabel('Time (s)');
ylabel('Amplitude');
legend('Original Signal', 'Demodulated Signal');
title('Comparison of Original and Demodulated Signals');
grid on;
