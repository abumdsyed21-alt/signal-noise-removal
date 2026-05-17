% =========================================================
%  src/movingAvgFilter.m
%  Moving Average Filter
%
%  How it works:
%    For each sample, replace it with the average of its
%    neighbours within the window. This smooths out rapid
%    fluctuations (high-frequency noise).
%
%  Inputs:
%    signal      - 1D noisy input signal (row or column vector)
%    window_size - Number of samples to average (odd number recommended)
%
%  Output:
%    filtered    - Smoothed output signal (same size as input)
% =========================================================

function filtered = movingAvgFilter(signal, window_size)

    N        = length(signal);
    filtered = zeros(1, N);    % Pre-allocate output
    half_win = floor(window_size / 2);

    for i = 1:N
        % Clamp indices so we don't go out of bounds
        idx_start = max(1,   i - half_win);
        idx_end   = min(N,   i + half_win);

        % Average the samples inside the window
        filtered(i) = mean(signal(idx_start:idx_end));
    end

end
