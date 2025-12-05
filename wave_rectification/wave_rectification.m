% Full Wave Rectification via Fourier synthesis and IFFT
% ------------------------------------------------------------------------------
% The script builds the discrete spectrum of a full-wave rectified
% sinusoid using its Fourier-series coefficients and then converts
% that spectrum back to the time domain with an IFFT.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
clc;
clear all;
close all;

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Define signals and DFT parameters
A=2;           % Signal amplitude (Volts)
N=200;         % Number of samples used to represent one period
fs=1000;       % Sampling frequency (Hz)
f=50;          % Fundamental frequency of the rectified sine (Hz)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Compute DFT bin spacing
df=fs/N;       % Frequency resolution of DFT
k0=f*N/fs      % Bin index corresponding to 50 Hz

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Initialize Fourier spectrum
X=zeros(1,N);  % Allocate N-point complex spectrum
X(1)=2*A*N/pi; % DC term of full-wave rectified sine wave

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Insert harmonic cosine-series coefficients
n=1;
while k0*n<=(N-1)/2
    % Populate the positive and negative frequency bins with the
    % cosine-series coefficients of the rectified sine wave.
    X(k0*n+1)=-4*A*N/(pi*(4*n^2-1)*2);
    X(N-k0*n+1)=-4*A*N/(pi*(4*n^2-1)*2);
    n=n+1;
end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Construct waveform via inverse FFT
x=ifft(X);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Plot the reconstructed waveform
figure
plot((0:N-1)/fs, x)
Title('Full Wave Rectification');
