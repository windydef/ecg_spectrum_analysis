# Spectrum Analysis

A Lazarus/Free Pascal GUI application for frequency spectrum analysis of biomedical signals using Discrete Fourier Transform (DFT), Fast Fourier Transform (FFT), and windowed segment extraction. Supports synthetic sinusoidal input and real physiological signals (ECG, respiration) sourced from PhysioNet.

---

## Background

This application was developed as a Biomedical Signal Processing (Pengolahan Sinyal Biomedik) assignment at the Department of Biomedical Engineering (S1 Teknik Biomedik), Faculty of Electrical Technology, Institut Teknologi Sepuluh Nopember (ITS) Surabaya, 2018.

Frequency-domain analysis is essential in biomedical signal processing. Converting a signal from the time domain to the frequency domain reveals its harmonic content — information that is difficult or impossible to extract from time-domain analysis alone. This application implements both DFT and FFT via the `dspinterface` library, and validates each transform by verifying that its inverse reconstructs the original signal exactly.

---

## Theory

### Discrete Fourier Transform (DFT)

The DFT converts a discrete time-domain signal `x[n]` into its frequency-domain representation `X[k]`:

```
X(k) = Σ x(n) · [cos(2πnk/N) − j·sin(2πnk/N)],   n = 0 to N-1
```

Where:
- `N` = total number of input samples
- `k` = frequency bin index (0, 1, ..., N−1)
- `n` = time-domain sample index

Magnitude spectrum:

```
|X(k)| = √(real² + imaginary²)
```

Frequency corresponding to bin k:

```
f = k · fs / N   (Hz)
```

DFT requires **N²** real multiplications to compute all N output bins, making it computationally expensive for large N.

### Inverse DFT (IDFT)

Reconstructs the time-domain signal from the frequency domain:

```
x(k) = (1/N) · Σ X(K) · e^(j2πkn/N),   k = 0 to N-1
```

### Fast Fourier Transform (FFT)

The FFT (Cooley-Tukey algorithm, 1965) computes the DFT more efficiently using a divide-and-conquer butterfly decomposition. It splits the N-point DFT into two N/2-point DFTs of even and odd samples recursively:

```
X(m) = Σ x[2n]·W_{N/2}^{nm} + W_N^m · Σ x[2n+1]·W_{N/2}^{nm}
```

FFT is most efficient when N is a power of 2. Computational complexity is reduced from O(N²) to O(N log₂N):

| N    | DFT (multiplications) | FFT  | Speedup |
|------|-----------------------|------|---------|
| 16   | 256                   | 64   | 4×      |
| 64   | 4,096                 | 384  | 10.67×  |
| 256  | 65,536                | 2,048| 32×     |
| 1024 | 1,048,576             | 10,240| 102.4× |

FFT iterations:

```
Iterations = (1/N) · log₂N
```

### Windowing for Signal Segmentation

Windowing here is used to **extract a specific segment** (e.g., one QRS complex) from a longer ECG recording — not for filter design. A window function is applied element-wise to the full signal, attenuating everything outside the region of interest. Window position and width are controlled interactively via TrackBars.

**Hanning window:**
```
w[n] = 0.5 − 0.5·cos(n·π / (sc/2))
```

**Hamming window:**
```
w[n] = 0.54 − 0.46·cos(n·π / (sc/2))
```

Where `sc` is the window width (scale) in samples. The windowed signal is then analyzed with DFT or FFT to obtain the frequency spectrum of that segment.

---

## Features

- **Manual signal generator**: composite sinusoid with two configurable components (A1, F1, A2, F2), configurable sample count and sample rate
- **External file loading**: PhysioNet-format ECG and respiration signals
  - ECG: standard 12-lead-style with channels (ECG, Lead V, etc.)
  - Respiration (MHG/MIF Waveform, Fantasia File): channels including Lead I, Lead II, Lead V, ART, PAP, CVP, P. Imp, CO2
- **Fourier Transform modes**: DFT or FFT (selectable via RadioButton)
- **Zero Padding**: FFT automatically pads input to the next power of 2 to reduce spectral leakage
- **Center-shifted spectrum display**: frequency axis runs from −fs/2 to +fs/2 (bilateral spectrum)
- **Inverse transform verification**: IDFT and IFFT reconstruct the original signal for correctness validation
- **Windowed segment extraction**: Hanning and Hamming windows, with interactive shift and scale controls via TrackBars
- **Spectrum display of windowed segment**: DFT/FFT applied to the extracted window for localized frequency analysis
- **Multi-channel signal display**: up to 8 selectable series in the input chart

---

## Prerequisites

| Requirement | Notes |
|---|---|
| [Lazarus IDE](https://www.lazarus-ide.org/) | Object Pascal / FPC |
| Free Pascal Compiler (FPC) | `{$mode objfpc}{$H+}` |
| **`dspinterface` library** | Required — provides `dft()` and `fft()` functions |
| TAChart component package | Ships with Lazarus by default |
| `math` unit | For `sqrt`, `sqr`, `cos`, `pi` |

> **Critical dependency**: DFT and FFT are not implemented from scratch. Both are called via the `dspinterface` library (`dft(data, inp)` and `fft(1, datazp, inp, mag1)`). This library must be present and linked for the project to compile. If you do not have `dspinterface`, the application will not build.

---

## Usage

### Manual Sinusoid Input

1. Select **Manual** under Input Signal
2. Set signal parameters:

| Field | Description |
|---|---|
| A1, F1 | Amplitude (V) and frequency (Hz) of sinusoid 1 |
| A2, F2 | Amplitude (V) and frequency (Hz) of sinusoid 2 |
| M | (optional noise parameter) |
| SD | Standard deviation of Gaussian noise |
| N | Number of samples |
| Fs | Sample rate (Hz) |

3. Click **SET** to generate and display the input signal

### External Signal Input

1. Select **From file** under Input Signal
2. Choose signal type: **ECG**, **MHG/MIF Waveform**, or **Fantasia File**
3. Click **OPEN FILE** to load the PhysioNet data file
4. Select the channel to analyze using the series checkboxes

### Spectrum Analysis

1. Select the signal to analyze: **ECG** or **Respiratory** under Choose Spectrum Signal
2. Select transform method: **DFT** or **FFT**
3. Click **Spectrum** to compute and display the frequency spectrum
4. Click **Inverse** to apply the inverse transform and verify signal reconstruction

### Windowed Segment Extraction

1. Select windowing mode: **Hanning**, **Hamming**, or **No Window**
2. Adjust **Shift** TrackBar to position the window along the signal (start sample)
3. Adjust **Scale** TrackBar to set the window width (number of samples)
4. Click **Spectrum** to analyze the windowed segment
5. Click **Inverse** to reconstruct the windowed segment from the spectrum

---

## Project Structure

```
.
├── unit1.pas       # Main form logic: DFT/FFT calls, windowing, signal display
├── unit1.frm       # Lazarus form definition (linked via {$R *.frm})
├── *.ctpr          # Lazarus project file
├── *.ctps          # Lazarus project file
├── *.ppr           # Lazarus project file
├── project1.exe    # Application
└── README.md
```

---

## Key Implementation Details

### DFT Center-Shifting

The raw DFT output spans `0` to `fs`, with the second half being the mirror of the first (for real signals). The application reorders the output to display `−fs/2` to `+fs/2`:

```pascal
index := round(data div 2);
for i := index to data do
  mag[i - index] := sqrt(sqr(re[i]) + sqr(im[i]));
for i := 0 to index do
  mag[i + index] := sqrt(sqr(re[i]) + sqr(im[i]));
```

### FFT Zero Padding

Input is zero-padded to the next power of 2 before calling the FFT:

```pascal
datazp := 1;
while (datazp <= data) do
  datazp := datazp * 2;
for i := data to datazp - 1 do
  inp[i] := 0;
hasilfft := fft(1, datazp, inp, mag1);
```

This ensures the butterfly algorithm operates at maximum efficiency and reduces spectral leakage from non-integer numbers of signal periods.

### Windowing Procedure (Hanning example)

```pascal
sc   := trackbar2.Position;   // window width
sh   := trackbar1.Position;   // window start (shift)
scale := sc div 2;
for n := 0 to sc do
  whan1[n] := 0.5 - (0.5 * cos(n * pi / scale));
for n := 0 to data - 1 do begin
  temp     := n - sh;
  whan11[n] := whan1[temp];
  whan[n]  := whan11[n] * inp[n];
end;
```

---

## Observed Results Summary

| Signal | Transform | Spectrum | Inverse Verified |
|--------|-----------|----------|-----------------|
| Sinusoid (10 Hz + 20 Hz) | DFT | Peaks at ±10 Hz, ±20 Hz | ✓ Identical to input |
| Sinusoid (10 Hz + 20 Hz) | FFT | Peaks at ±10 Hz, ±20 Hz | ✓ Identical to input |
| ECG (PhysioNet) | DFT | Low-amplitude broadband (~millivolt scale) | ✓ Identical to input |
| ECG (PhysioNet) | FFT | Identical to DFT result | ✓ Identical to input |
| Respiration (Fantasia) | DFT | Narrow low-frequency peak | ✓ Identical to input |
| Respiration (Fantasia) | FFT | Identical to DFT result | ✓ Identical to input |
| ECG — Hanning window (sc=265, sh=1104) | DFT + FFT | Single QRS segment spectrum | ✓ Matches windowed segment |
| ECG — Hamming window (sc=265, sh=1104) | DFT + FFT | Identical to Hanning result | ✓ Matches windowed segment |

DFT and FFT produce identical spectra. Hanning and Hamming windows produce identical spectra at equal width and shift — consistent with their similar morphology.

---

## References

- Cooley, J. & Tukey, J. (1965). *An Algorithm for the Machine Calculation of Complex Fourier Series*. Mathematics of Computation, pp. 297–301.
- Lyons, R. G. (1997). *Understanding Digital Signal Processing*. Prentice Hall PTR.

---

## Author

**Windy Deftia M**  
Created in: 2019

Biomedical Engineering  
Institut Teknologi Sepuluh Nopember (ITS)