% =========================================================
%  Signal Noise Removal System
%  Author  : M.A. Sayeed
%  Version : 1.0
%  Description: Demonstrates how to add noise to a clean
%               signal and then remove it using a moving
%               average filter and a Gaussian filter.
% =========================================================

clc;          % Clear command window
clear;        % Clear all variables
close all;    % Close all figure windows

%% ---- Step 1: Generate a Clean Signal ----
Fs   = 1000;          % Sampling frequency (Hz)
T    = 1/Fs;          % Sampling period
t    = 0:T:1-T;       % Time vector (1 second, 1000 samples)

% Composite signal: two sine waves combined
f1   = 5;             % First frequency (Hz)
f2   = 20;            % Second frequency (Hz)
signal_clean = sin(2*pi*f1*t) + 0.5*sin(2*pi*f2*t);

%% ---- Step 2: Add Noise to the Signal ----
noise_level = 0.8;    % Noise amplitude
noise       = noise_level * randn(size(t));   % Gaussian white noise
signal_noisy = signal_clean + noise;

%% ---- Step 3: Apply Filters ----
% (a) Moving Average Filter
window_size   = 15;                          % Filter window length
signal_ma     = src.movingAvgFilter(signal_noisy, window_size);

% (b) Gaussian Filter
sigma         = 3;                           % Standard deviation
signal_gauss  = src.gaussianFilter(signal_noisy, sigma);

%% ---- Step 4: Calculate SNR (Signal-to-Noise Ratio) ----
snr_noisy = src.calcSNR(signal_clean, signal_noisy);
snr_ma    = src.calcSNR(signal_clean, signal_ma);
snr_gauss = src.calcSNR(signal_clean, signal_gauss);

fprintf('==========================================\n');
fprintf('  Signal Noise Removal — Results\n');
fprintf('==========================================\n');
fprintf('  SNR (Noisy Signal)        : %6.2f dB\n', snr_noisy);
fprintf('  SNR (Moving Avg Filter)   : %6.2f dB\n', snr_ma);
fprintf('  SNR (Gaussian Filter)     : %6.2f dB\n', snr_gauss);
fprintf('==========================================\n');

%% ---- Step 5: Plot All Results ----
src.plotResults(t, signal_clean, signal_noisy, signal_ma, signal_gauss, ...
                snr_noisy, snr_ma, snr_gauss);

%% ---- Step 6: Plot Frequency Spectrum ----
src.plotSpectrum(signal_clean, signal_noisy, signal_ma, signal_gauss, Fs);

%% ---- Step 7: Save Results ----
src.saveResults(t, signal_clean, signal_noisy, signal_ma, signal_gauss);

disp('Done! Check the results/ folder for saved outputs.');
