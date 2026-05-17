# 🔊 Signal Noise Removal System — MATLAB

[![MATLAB](https://img.shields.io/badge/MATLAB-R2021a%2B-orange?logo=mathworks&logoColor=white)](https://www.mathworks.com/)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Stars](https://img.shields.io/github/stars/YOUR_USERNAME/signal-noise-removal?style=social)](.)
[![Status](https://img.shields.io/badge/status-active-brightgreen)]()

> A clean, beginner-friendly MATLAB project that demonstrates how to remove noise from signals using a **Moving Average Filter** and a **Gaussian Filter** — with beautiful dark-themed visualisations.

---

## 📸 Output Preview

| Time Domain | Frequency Spectrum |
|:-----------:|:-----------------:|
| ![Time Domain](results/time_domain.png) | ![Spectrum](results/frequency_spectrum.png) |

---

## 🧠 What This Project Does

1. **Generates** a clean composite sine wave signal (5 Hz + 20 Hz)
2. **Corrupts** it with Gaussian white noise
3. **Removes** the noise using two different filters:
   - 📊 **Moving Average Filter** — simple and effective
   - 🔔 **Gaussian Filter** — smooth and weighted
4. **Compares** filter quality using SNR (Signal-to-Noise Ratio) in dB
5. **Visualises** both time-domain and frequency-domain results
6. **Saves** all outputs to the `results/` folder

---

## 📁 Project Structure

```
signal-noise-removal/
│
├── main.m                        ← Run this file to start
├── README.md
├── LICENSE
│
├── src/
│   ├── movingAvgFilter.m         ← Moving average filter
│   ├── gaussianFilter.m          ← Gaussian (weighted) filter
│   ├── calcSNR.m                 ← SNR calculator
│   ├── plotResults.m             ← Time-domain plots
│   ├── plotSpectrum.m            ← FFT frequency plots
│   └── saveResults.m             ← Save outputs
│
├── sample_data/
│   └── generate_sample.m         ← Generate demo data
│
├── results/                      ← Auto-generated outputs
│   ├── time_domain.png
│   ├── frequency_spectrum.png
│   └── signals.mat
│
└── images/                       ← Screenshots for README
```

---

## 🚀 How to Run

### Requirements
- MATLAB R2021a or newer  
- No additional toolboxes needed — uses **only built-in functions**

### Steps

```matlab
% 1. Open MATLAB
% 2. Navigate to the project folder
cd path/to/signal-noise-removal

% 3. Add src/ to the path
addpath('src')

% 4. Run the main script
main
```

That's it! Plots will appear and results will be saved in `results/`.

---

## 📊 Sample Console Output

```
==========================================
  Signal Noise Removal — Results
==========================================
  SNR (Noisy Signal)        :   1.52 dB
  SNR (Moving Avg Filter)   :  11.34 dB
  SNR (Gaussian Filter)     :  13.78 dB
==========================================
```

> Higher SNR = better noise removal. 🎯

---

## 💡 Concepts Explained

| Term | Meaning |
|------|---------|
| **Signal** | A wave that carries information (e.g., audio, ECG) |
| **Noise** | Random unwanted disturbance added to the signal |
| **SNR (dB)** | How much stronger the signal is compared to noise |
| **FFT** | Converts a time-domain signal into frequency components |
| **Moving Average** | Replaces each point with the average of its neighbours |
| **Gaussian Filter** | Weighted average — centre samples get more weight |

---

## 🔧 Customisation

Open `main.m` and tweak these variables:

```matlab
noise_level = 0.8;    % ← Increase for more noise
window_size = 15;     % ← Larger = smoother moving average
sigma       = 3;      % ← Larger = smoother Gaussian filter
f1          = 5;      % ← Change signal frequencies
f2          = 20;
```

---

## 📚 Learning Resources

- [MATLAB FFT Documentation](https://www.mathworks.com/help/matlab/ref/fft.html)
- [Signal-to-Noise Ratio — Wikipedia](https://en.wikipedia.org/wiki/Signal-to-noise_ratio)
- [Gaussian Filter — Wikipedia](https://en.wikipedia.org/wiki/Gaussian_filter)

---

## 👤 Author

**M.A. Sayeed**  
Electrical & Telecommunication Engineering  

[![GitHub](https://img.shields.io/badge/GitHub-YOUR__USERNAME-181717?logo=github)](https://github.com/YOUR_USERNAME)

---

## 📄 License

This project is licensed under the **MIT License** — see [LICENSE](LICENSE) for details.

---

<p align="center">⭐ If you found this helpful, please give it a star!</p>
