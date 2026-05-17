% =========================================================
%  sample_data/generate_sample.m
%  Generate and save a sample noisy signal for demo purposes.
%  Run this script once to create sample_data/sample_signal.mat
% =========================================================

clc; clear;

Fs     = 1000;
T      = 1/Fs;
t      = 0:T:1-T;
clean  = sin(2*pi*5*t) + 0.5*sin(2*pi*20*t);
noisy  = clean + 0.8*randn(size(t));

save('sample_data/sample_signal.mat', 't', 'clean', 'noisy', 'Fs');
disp('Sample data saved to sample_data/sample_signal.mat');
