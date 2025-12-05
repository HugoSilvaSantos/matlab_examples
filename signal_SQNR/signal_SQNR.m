% ------------------------------------------------------------------------------
% SQNR (Signal-to-Quantization-Noise Ratio) Analysis of a Sine Wave
% ------------------------------------------------------------------------------
% This script generates a sine wave, quantizes it using a uniform quantizer,
% computes the quantization error and noise power, and compares the result
% with the theoretical SQNR formula.
% ------------------------------------------------------------------------------

clc; clear all; close all;

%% ------------------ Signal Parameters ----------------------------------------
fo = 1/50;     % Normalized signal frequency (cycles per sample)
N  = 200;      % Number of samples
b  = 6;        % Number of quantization bits

n = 0:N-1;                     % Sample index vector
x = sin(2*pi*fo*n);            % Original sine wave x[n]

%% ------------------ Quantization ---------------------------------------------
% Quantizer step size (full scale assumed to be [-1, 1])
q = 2 / (2^b);                 % Quantization step (Δ)

% Apply uniform quantization
xq = round(x / q) * q;         % Quantized signal xq[n]

% Quantization error
e  = x - xq;                   % Sample-wise error
e2 = sum(e.^2);                % Total squared error
p  = 10*log10(e2 / N);         % Noise power in dB

%% ------------------ Plot Original and Quantized Signals ----------------------
figure;
stem(x); hold on;
stem(xq,'r');
title('Original and Quantized Signal');
xlabel('Sample Index');
ylabel('Amplitude');
legend('Original x[n]','Quantized x_q[n]');

%% ------------------ Plot Quantization Error ----------------------------------
figure;
stem(e);
title('Quantization Error e[n]');
xlabel('Sample Index');
ylabel('Error Value');

%% ------------------ Theoretical SQNR -----------------------------------------
sqnr = 6.02*b + 1.76;         % Ideal SQNR formula (dB)

fprintf('Theoretical SQNR (dB): %.2f\n', sqnr);
fprintf('Measured Noise Power (dB): %.2f\n', p);
