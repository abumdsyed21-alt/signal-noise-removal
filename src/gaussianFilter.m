% =========================================================
%  src/gaussianFilter.m
%  Gaussian (Weighted Smoothing) Filter
%
%  How it works:
%    Uses a bell-shaped (Gaussian) kernel to give more weight
%    to samples near the centre of the window and less weight
%    to samples at the edges. Produces a smoother result than
%    a plain moving average.
%
%  Inputs:
%    signal - 1D noisy input signal (row or column vector)
%    sigma  - Standard deviation that controls the smoothing strength
%             (larger sigma = more smoothing)
%
%  Output:
%    filtered - Smoothed output signal (same size as input)
% =========================================================

function filtered = gaussianFilter(signal, sigma)

    % Build a Gaussian kernel of length = 6*sigma (captures 99.7% of area)
    half_len = ceil(3 * sigma);
    x        = -half_len : half_len;          % Symmetric index range
    kernel   = exp(-x.^2 / (2 * sigma^2));   % Gaussian formula
    kernel   = kernel / sum(kernel);           % Normalise so weights sum to 1

    % Convolve signal with kernel (same length output)
    filtered = conv(signal, kernel, 'same');

end
