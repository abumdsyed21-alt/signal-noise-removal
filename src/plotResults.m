% =========================================================
%  src/plotResults.m
%  Time-Domain Plot — Clean, Noisy, and Filtered Signals
%
%  Inputs:
%    t            - Time vector
%    clean        - Original clean signal
%    noisy        - Signal with added noise
%    ma           - Moving average filtered signal
%    gauss        - Gaussian filtered signal
%    snr_noisy    - SNR of noisy signal (dB)
%    snr_ma       - SNR after moving average filter (dB)
%    snr_gauss    - SNR after Gaussian filter (dB)
% =========================================================

function plotResults(t, clean, noisy, ma, gauss, snr_noisy, snr_ma, snr_gauss)

    %% Define a nice colour palette
    c_clean = [0.20, 0.63, 0.17];   % Green  — clean
    c_noisy = [0.85, 0.33, 0.10];   % Orange — noisy
    c_ma    = [0.12, 0.47, 0.71];   % Blue   — moving average
    c_gauss = [0.58, 0.15, 0.68];   % Purple — Gaussian

    fig = figure('Name', 'Signal Noise Removal — Time Domain', ...
                 'NumberTitle', 'off', ...
                 'Color', [0.12 0.12 0.15], ...
                 'Position', [80 80 1200 820]);

    %% --- Subplot 1: Clean Signal ---
    ax1 = subplot(4,1,1);
    plot(t, clean, 'Color', c_clean, 'LineWidth', 1.8);
    title(ax1, '① Clean Signal (Ground Truth)', ...
          'Color','w', 'FontSize', 12, 'FontWeight', 'bold');
    ylabel('Amplitude', 'Color', [0.8 0.8 0.8]);
    styleAxis(ax1);

    %% --- Subplot 2: Noisy Signal ---
    ax2 = subplot(4,1,2);
    plot(t, noisy, 'Color', c_noisy, 'LineWidth', 0.9, 'Alpha', 0.7);
    title(ax2, sprintf('② Noisy Signal  |  SNR = %.1f dB', snr_noisy), ...
          'Color','w', 'FontSize', 12, 'FontWeight', 'bold');
    ylabel('Amplitude', 'Color', [0.8 0.8 0.8]);
    styleAxis(ax2);

    %% --- Subplot 3: Moving Average Filtered ---
    ax3 = subplot(4,1,3);
    plot(t, noisy, 'Color', [c_noisy 0.25], 'LineWidth', 0.8);   % faint noise
    hold on;
    plot(t, ma, 'Color', c_ma, 'LineWidth', 2.0);
    hold off;
    title(ax3, sprintf('③ Moving Average Filter  |  SNR = %.1f dB', snr_ma), ...
          'Color','w', 'FontSize', 12, 'FontWeight', 'bold');
    ylabel('Amplitude', 'Color', [0.8 0.8 0.8]);
    legend({'Noisy','Filtered'}, 'TextColor','w', 'Color','none', ...
           'EdgeColor','none', 'Location','northeast');
    styleAxis(ax3);

    %% --- Subplot 4: Gaussian Filtered ---
    ax4 = subplot(4,1,4);
    plot(t, noisy, 'Color', [c_noisy 0.25], 'LineWidth', 0.8);   % faint noise
    hold on;
    plot(t, gauss, 'Color', c_gauss, 'LineWidth', 2.0);
    hold off;
    title(ax4, sprintf('④ Gaussian Filter  |  SNR = %.1f dB', snr_gauss), ...
          'Color','w', 'FontSize', 12, 'FontWeight', 'bold');
    xlabel('Time (s)', 'Color', [0.8 0.8 0.8]);
    ylabel('Amplitude', 'Color', [0.8 0.8 0.8]);
    legend({'Noisy','Filtered'}, 'TextColor','w', 'Color','none', ...
           'EdgeColor','none', 'Location','northeast');
    styleAxis(ax4);

    %% Link x-axes so panning is synchronised
    linkaxes([ax1 ax2 ax3 ax4], 'x');

    %% Save figure
    exportgraphics(fig, 'results/time_domain.png', 'Resolution', 150);

end

% ---- Helper: apply dark theme to an axis ----
function styleAxis(ax)
    set(ax, 'Color',         [0.08 0.08 0.11], ...
            'XColor',        [0.6  0.6  0.6 ], ...
            'YColor',        [0.6  0.6  0.6 ], ...
            'GridColor',     [0.3  0.3  0.3 ], ...
            'XGrid',         'on',             ...
            'YGrid',         'on',             ...
            'FontSize',      9);
end
