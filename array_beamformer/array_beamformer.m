% ------------------------------------------------------------------------------
% Microphone (Hydrophone) Linear Array Beamformer
%
% This script performs frequency–domain beamforming on data from a
% 40-element hydrophone array:
%   - Loads multichannel data 'sig' from a .mat file.
%   - Computes an M-point temporal FFT for each sensor.
%   - For each frequency in a given band, forms a spatial snapshot across
%     sensors and performs an N-point spatial FFT (beamforming).
%   - Maps beam indices to angles of arrival using array spacing.
%   - Plots a frequency–angle power map of the beamformer output.
% ------------------------------------------------------------------------------

clc; clear all; close all;

%% ------------------- Load Acoustic Data --------------------------------------
% The mat-file is assumed to contain:
%   sig(i,:) – signal from i-th hydrophone (i = 1..40)

load('run108_1m.mat', 'sig');  % Load only variable 'sig'
s = sig;                       % Rename for convenience
clear sig;

%% ------------------- Array and Processing Parameters -------------------------
numSensors = 40;    % Number of sensors (hydrophones)
dSensors   = 4;     % Inter-sensor spacing (e.g. meters)
c          = 1500;  % Speed of sound in water (m/s)
fs         = 750;   % Sampling frequency (Hz)
M          = 1024;  % FFT length (time-domain per sensor)
fmax       = 187.5; % Max frequency of interest (Hz)
fmin       = 25;    % Min frequency of interest (Hz)
N          = 128;   % FFT length for spatial FFT (beamforming)

%%--------Compute the M-point FFT of the i-th sensor signal---------------------
for i=1:numSensores
    % FFT each sensor signal to obtain frequency-domain data S(i,:)
    S(i,:)=fft(s(i,:),M);
end

%%---------Iterate over all frequency bins of interest--------------------------
for k=kmin:1:kmax
    Y=S(:,k+1);
    Z=fft(Y,128);          % Form spatial spectrum across steering angles
    Zi(k,:)=fftshift(Z);   % Center zero-angle component
    f=k*df;
    phis(k,:)=asin((-64:63)*c/(dSensores*128*f))*180/pi; % Angle grid (deg)
end

% Keep only the angle and beamforming results for the desired frequency range
phis=phis(kmin:kmax,:);
Zi=Zi(kmin:kmax,:);

% Plot spatial spectrum (magnitude in dB) vs. beam index and frequency bins
pcolor(20*log10(abs(Zi)))
shading interp

%% ------------------- Plot: Frequency–Angle Power Map -------------------------
figure
pcolor(real(phis),freqs,20*log10(abs(Zi)))
shading interp
colorbar;
xlabel('Angle (degrees)');
ylabel('Frequency (Hz)');
title('Frequency–Angle Beamformer Output');
