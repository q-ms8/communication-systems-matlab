# 📡 Communication Systems — MATLAB Simulations

![MATLAB](https://img.shields.io/badge/MATLAB-R2024a-0076A8?logo=mathworks&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-brightgreen)
![Simulations](https://img.shields.io/badge/Simulations-11-blue)
![Status](https://img.shields.io/badge/Status-Active-success)

A comprehensive collection of MATLAB simulations covering fundamental digital communication system concepts — from modulation and source coding to signal filtering and information theory.

---

## ✨ Features

- 📻 **Analog & Digital Modulation** — PAM, PWM, QAM with realistic channel effects
- 🔢 **Source Coding** — PCM encoding/decoding, quantization, TDM multiplexing
- 🎚️ **Signal Filtering** — Lowpass, bandpass, and highpass filter design and analysis
- 📐 **Information Theory** — Shannon sampling theorem visualization on real images
- 📊 **Rich Visualizations** — Time domain, frequency domain, constellation diagrams

---

## 📁 Project Structure

```
communication-systems-matlab/
├── modulation/
│   ├── pam_modulation_demodulation.m    # PAM with AWGN channel + lowpass recovery
│   ├── pam_butterworth_filter.m         # PAM with rectangular pulses + Butterworth filter
│   ├── pwm_modulation_demodulation.m    # PWM generation + moving-average demodulation
│   ├── pwm_demodulation_comparison.m    # PWM variant with original vs recovered comparison
│   └── qam_16_constellation.m           # 16-QAM with AWGN noise + scatter plot
│
├── coding/
│   ├── pcm_encoding_decoding.m          # Full PCM pipeline: sample → quantize → encode → decode
│   ├── pcm_quantization_demo.m          # PCM with adjustable bit resolution (user input)
│   └── pcm_tdm_multiplexing.m           # 2-channel PCM with Time Division Multiplexing
│
├── filtering/
│   ├── signal_filtering_lpf_bpf_hpf.m   # LP, BP, HP filtering of composite signal + FFT
│   └── signal_filtering_basic.m          # Basic signal filtering demonstration
│
└── theory/
    └── shannon_sampling_image.m          # Nyquist sampling theorem applied to image reconstruction
```

---

## 🚀 Getting Started

### Prerequisites

- MATLAB R2020a or later
- Signal Processing Toolbox
- Communications Toolbox (for QAM)

### How to Run

1. Clone this repository:
   ```bash
   git clone https://github.com/q-ms8/communication-systems-matlab.git
   ```
2. Open MATLAB and navigate to the project folder
3. Run any script directly — each file is self-contained:
   ```matlab
   >> run('modulation/pam_modulation_demodulation.m')
   ```

---

## 📻 Modulation Scripts

| Script | Description | Key Concepts |
|--------|-------------|--------------|
| `pam_modulation_demodulation.m` | Full PAM system with AWGN channel and lowpass demodulation | PAM, AWGN, SNR, lowpass filter |
| `pam_butterworth_filter.m` | PAM using rectangular pulse trains with Butterworth filter recovery | Pulse shaping, Butterworth design |
| `pwm_modulation_demodulation.m` | PWM with sawtooth carrier and moving-average demodulation | PWM, sawtooth wave, filtering |
| `pwm_demodulation_comparison.m` | PWM with side-by-side original vs recovered signal | Signal comparison, demodulation |
| `qam_16_constellation.m` | 16-QAM modulation through AWGN channel | QAM, constellation diagram, AWGN |

## 🔢 Source Coding Scripts

| Script | Description | Key Concepts |
|--------|-------------|--------------|
| `pcm_encoding_decoding.m` | Complete PCM: sampling → quantization → binary encoding → reconstruction | PCM, quantization, binary coding |
| `pcm_quantization_demo.m` | Interactive PCM with user-defined bit resolution | Quantization levels, `de2bi`/`bi2de` |
| `pcm_tdm_multiplexing.m` | 2-channel PCM-TDM: multiplex → transmit → demultiplex → reconstruct | TDM, multiplexing, channel separation |

## 🎚️ Filtering Scripts

| Script | Description | Key Concepts |
|--------|-------------|--------------|
| `signal_filtering_lpf_bpf_hpf.m` | Composite signal filtered with LP (<40 Hz), BP (70–120 Hz), HP (>120 Hz) | Filter design, FFT, frequency separation |
| `signal_filtering_basic.m` | Basic filtering demonstration | `lowpass()`, `highpass()`, `bandpass()` |

## 📐 Theory Scripts

| Script | Description | Key Concepts |
|--------|-------------|--------------|
| `shannon_sampling_image.m` | Sampling theorem on images — downsample and reconstruct with interpolation | Nyquist theorem, MSE, image processing |

---

## 📊 Sample Outputs

Each script generates publication-quality plots including:
- 🕐 Time-domain waveforms (original, modulated, demodulated)
- 📈 Frequency spectrum (single-sided and two-sided FFT)
- 🎯 Constellation diagrams (QAM)
- 🔄 Before/after filtering comparisons
- 📉 Quantization error analysis

---

## 📝 License

This project is licensed under the MIT License — see the [LICENSE](LICENSE) file for details.
