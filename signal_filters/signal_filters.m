% ------------------------------------------------------------------------------
% IIR Filter Design Examples:
% - Bandstop filter (notch)
% - Bandpass filter (resonator)
% - Example: 50 Hz Bandpass filter
%
% Uses the general 2nd-order form:
%   H(z) = (1 - 2r*cos(w0)z^-1 + r^2 z^-2) /
%          (1 - 2R*cos(w0)z^-1 + R^2 z^-2)
%
% Changing r and R positions zeros and poles appropriately.
% ------------------------------------------------------------------------------

clc; clear all; close all;

%% ------------------- Part (a)(i) : Bandstop Filter ---------------------------
w = pi/2;         % Center frequency of stopband
r = 0.9;          % Zero radius (near unit circle → deep notch)
R = 0.1;          % Pole radius (inside unit circle)

num = [1 -2*r*cos(w) r^2];   % Notch zeros
den = [1 -2*R*cos(w) R^2];   % Stabilizing poles

figure;
freqz(num, den);
title('Bandstop Filter');

%% ------------------- Part (a)(ii) : Bandpass Filter --------------------------
% Swap r and R to move the poles closer to unit circle → resonance
num = [1 -2*R*cos(w) R^2];   % Zeros far from unit circle
den = [1 -2*r*cos(w) r^2];   % Poles close → bandpass effect

figure;
freqz(num, den);
title('Bandpass Filter');

%% ------------------- Part (b) : 50 Hz Bandpass Filter ------------------------
w1 = pi/5;        % New center frequency
A = 0.127767;     % Gain normalization factor

num = A * [1 -2*R*cos(w1) R^2];  % Scaled numerator
den = [1 -2*r*cos(w1) r^2];

figure;
freqz(num, den);
title('50 Hz Bandpass Filter');
