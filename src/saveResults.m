% =========================================================
%  src/saveResults.m
%  Save processed signal data to the results/ folder
%
%  Saves a .mat file containing all four signals so that
%  you can reload them later without re-running main.m.
%
%  Inputs:
%    t      - Time vector
%    clean  - Original clean signal
%    noisy  - Noisy signal
%    ma     - Moving average filtered signal
%    gauss  - Gaussian filtered signal
% =========================================================

function saveResults(t, clean, noisy, ma, gauss)

    % Bundle everything into a struct
    results.time          = t;
    results.signal_clean  = clean;
    results.signal_noisy  = noisy;
    results.signal_ma     = ma;
    results.signal_gauss  = gauss;
    results.saved_at      = datestr(now, 'yyyy-mm-dd HH:MM:SS');

    % Save to results folder
    save('results/signals.mat', '-struct', 'results');

    fprintf('Signals saved to results/signals.mat\n');
    fprintf('Plots  saved to results/time_domain.png\n');
    fprintf('             and results/frequency_spectrum.png\n');

end
