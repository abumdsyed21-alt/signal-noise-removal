% =========================================================
%  src/calcSNR.m
%  Signal-to-Noise Ratio (SNR) Calculator
%
%  Formula:
%    SNR (dB) = 10 * log10( Power_signal / Power_noise )
%
%  Inputs:
%    clean    - Original clean signal
%    noisy    - Noisy or filtered version of the signal
%
%  Output:
%    snr_dB   - SNR in decibels (higher = better quality)
% =========================================================

function snr_dB = calcSNR(clean, noisy)

    noise        = clean - noisy;             % Isolate the noise/error
    power_signal = mean(clean.^2);            % Mean power of clean signal
    power_noise  = mean(noise.^2);            % Mean power of noise/error

    % Avoid division by zero
    if power_noise == 0
        snr_dB = Inf;
    else
        snr_dB = 10 * log10(power_signal / power_noise);
    end

end
