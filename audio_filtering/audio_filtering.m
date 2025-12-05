% ------------------------------------------------------------------------------
% Audio Filtering – Eliminate Parasitic Tones from an Audio File
%
% This script:
%   1. Loads a WAV audio file containing narrowband noise at ~748 Hz and 2003 Hz.
%   2. Analyzes the signal using PSD and spectrogram.
%   3. Designs two FIR bandstop (notch) filters to remove those noise bands.
%   4. Applies the filters to the audio signal.
%   5. Shows the filtered signal’s spectrum and spectrogram.
%   6. Writes the cleaned audio to a new WAV file.
% ------------------------------------------------------------------------------

clc; clear all; close all;

%% ------------------- Parameters ----------------------------------------------
n = 500;  % FIR filter order (higher -> narrower and deeper notches)

%% ------------------- Load Audio File -----------------------------------------
% For older MATLAB:
% [y, fs] = wavread('sndfile6.wav');

[y, fs] = audioread('sndfile6.wav');   % y: audio samples, fs: sample rate

% Optional: listen to input signal
% sound(y, fs);

%% ------------------- Initial Spectral Analysis -------------------------------
figure;
specgram(y, 2048, fs);
title('Original Audio - Spectrogram');
xlabel('Time');
ylabel('Frequency');

figure;
psd(y, 2048, fs);    % Power spectral density estimate
title('Original Audio - Power Spectral Density');
xlabel('Frequency (Hz)');
ylabel('Power/Frequency (dB/Hz)');
% From inspection, strong noise tones around 748 Hz and 2003 Hz are visible.

%% ------------------- Design FIR Bandstop Filters -----------------------------
% Stopband 1 around ~748 Hz
Wn1 = [726 800] * 2 / fs;     % Normalized stopband edges for first notch

% Stopband 2 around ~2003 Hz
Wn2 = [1970 2040] * 2 / fs;   % Normalized stopband edges for second notch

% Design Hamming-window based FIR bandstop filters
b1 = fir1(n, Wn1, 'stop');    % First notch filter
b2 = fir1(n, Wn2, 'stop');    % Second notch filter

%% ------------------- Apply Filters -------------------------------------------
% Cascade the two notch filters
y2 = filter(b1, 1, y);        % Remove first noise band
y3 = filter(b2, 1, y2);       % Remove second noise band

%% ------------------- Analyze Filtered Signal ---------------------------------
figure;
psd(y3, 2048, fs);
title('Filtered Audio - Power Spectral Density');
xlabel('Frequency (Hz)');
ylabel('Power/Frequency (dB/Hz)');

figure;
specgram(y3, 2048, fs);
title('Filtered Audio - Spectrogram');
xlabel('Time');
ylabel('Frequency');

% Optional: listen to filtered signal
% sound(y3, fs);

%% ------------------- Save Filtered Audio -------------------------------------
% For older MATLAB:
% wavwrite(y3, fs, 'sndfile6_filtered.wav');

audiowrite('sndfile6_filtered.wav', y3, fs);
disp('Filtered audio saved as sndfile6_filtered.wav');
