% =========================================================
%  src/plotSpectrum.m
%  Frequency-Domain Plot using FFT (Fast Fourier Transform)
%
%  Shows how much energy is at each frequency.
%  Noise adds energy across ALL frequencies (flat spectrum).
%  Filters reduce that high-frequency energy.
%
%  Inputs:
%    clean  - Original clean signal
%    noisy  - Signal with added noise
%    ma     - Moving average filtered signal
%    gauss  - Gaussian filtered signal
%    Fs     - Sampling frequency (Hz)
% =========================================================

function plotSpectrum(clean, noisy, ma, gauss, Fs)

    N    = length(clean);
    f    = (0:N/2-1) * (Fs/N);   % Positive frequency axis

    % Compute single-sided amplitude spectrum for each signal
    amp_clean = getSpectrum(clean, N);
    amp_noisy = getSpectrum(noisy, N);
    amp_ma    = getSpectrum(ma,    N);
    amp_gauss = getSpectrum(gauss, N);

    %% Colours
    c_clean = [0.20, 0.63, 0.17];
    c_noisy = [0.85, 0.33, 0.10];
    c_ma    = [0.12, 0.47, 0.71];
    c_gauss = [0.58, 0.15, 0.68];

    fig = figure('Name', 'Signal Noise Removal — Frequency Spectrum', ...
                 'NumberTitle', 'off', ...
                 'Color', [0.12 0.12 0.15], ...
                 'Position', [120 60 1100 600]);

    ax = axes(fig, 'Color', [0.08 0.08 0.11], ...
                   'XColor', [0.7 0.7 0.7], ...
                   'YColor', [0.7 0.7 0.7], ...
                   'GridColor', [0.3 0.3 0.3], ...
                   'XGrid', 'on', 'YGrid', 'on', ...
                   'FontSize', 10);

    hold(ax, 'on');
    plot(ax, f, amp_noisy, 'Color', [c_noisy 0.5],  'LineWidth', 1.0, 'DisplayName', 'Noisy');
    plot(ax, f, amp_ma,    'Color', c_ma,            'LineWidth', 1.8, 'DisplayName', 'Moving Avg Filter');
    plot(ax, f, amp_gauss, 'Color', c_gauss,         'LineWidth', 1.8, 'DisplayName', 'Gaussian Filter');
    plot(ax, f, amp_clean, 'Color', c_clean,         'LineWidth', 2.2, 'DisplayName', 'Clean Signal', 'LineStyle', '--');
    hold(ax, 'off');

    xlabel(ax, 'Frequency (Hz)', 'Color', [0.8 0.8 0.8], 'FontSize', 11);
    ylabel(ax, 'Amplitude',      'Color', [0.8 0.8 0.8], 'FontSize', 11);
    title(ax,  'Frequency Spectrum Comparison (FFT)', ...
               'Color', 'w', 'FontSize', 14, 'FontWeight', 'bold');
    xlim(ax, [0, 100]);   % Show up to 100 Hz

    leg = legend(ax, 'show', 'Location', 'northeast');
    set(leg, 'TextColor', 'w', 'Color', [0.15 0.15 0.18], ...
             'EdgeColor', [0.4 0.4 0.4], 'FontSize', 10);

    %% Save figure
    exportgraphics(fig, 'results/frequency_spectrum.png', 'Resolution', 150);

end

% ---- Helper: single-sided FFT amplitude spectrum ----
function amp = getSpectrum(signal, N)
    Y   = fft(signal);
    amp = (2/N) * abs(Y(1:N/2));   % Scale and take positive half
end
