# MATLAB – FM and AM Modulation

MATLAB experiments demonstrating Frequency Modulation (FM) and multiplication-based Amplitude Modulation (AM), with high-sampled reference screenshots and separately generated low-sampled output visualizations.

## Repository Contents

```text
MATLAB-FM-AM-Modulation/
├── README.md
├── FM_Modulation/
│   └── FM_Modulation.m
├── AM_Modulation/
│   └── AM_Modulation.m
└── Images/
    ├── High_Sampled/
    │   ├── FM_High_Sampled_Output.png
    │   └── AM_High_Sampled_Output.png
    └── Low_Sampled/
        ├── FM_Low_Sampled_Output.png
        └── AM_Low_Sampled_Output.png
```

## 1. Frequency Modulation (FM)

The instantaneous phase of the carrier is varied by the message signal, while the signal amplitude remains constant.

### Parameters

| Parameter | Value |
|---|---:|
| Message frequency | 8 Hz |
| Carrier frequency | 50 Hz |
| FM modulation index | 2.6 |
| Duration | 1 second |
| High-sampled time step | 0.0001 s (10,001 samples) |
| Low-sampled time step | 0.001 s (1,001 samples) |

Equation:

`s(t) = sin(2*pi*fc*t + m*sin(2*pi*fm*t))`

### High-sampled output
![FM high-sampled output](Images/High_Sampled/FM_High_Sampled_Output.png)

### Low-sampled output
![FM low-sampled output](Images/Low_Sampled/FM_Low_Sampled_Output.png)

## 2. Amplitude Modulation (AM)

The supplied MATLAB experiment multiplies the message and carrier signals directly:

`y[n] = MesSig[n] * CariSig[n]`

This is multiplication-based modulation, specifically a Double Sideband Suppressed Carrier (DSB-SC) form, rather than conventional AM with a carrier offset.

### Parameters

| Parameter | Value |
|---|---:|
| Message amplitude | 4 |
| Carrier amplitude | 5 |
| Message frequency | 100 Hz |
| Carrier frequency | 1000 Hz |
| High-sampled sampling frequency | 5000 Hz |
| High-sampled sample count | 1000 |
| Low-sampled sampling frequency | 2500 Hz |
| Low-sampled sample count | 500 |

The amplitude ratio calculated in the MATLAB script is `Am/Ac = 4/5 = 0.8`. In this multiplication-based implementation, that ratio is not used as the conventional AM envelope modulation index.

### High-sampled output
![AM high-sampled output](Images/High_Sampled/AM_High_Sampled_Output.png)

### Low-sampled output
![AM low-sampled output](Images/Low_Sampled/AM_Low_Sampled_Output.png)

## How to Run

1. Open MATLAB.
2. Open `FM_Modulation/FM_Modulation.m` or `AM_Modulation/AM_Modulation.m`.
3. Run the script to generate its three waveform plots.

## Tools and Concepts

- MATLAB
- Sinusoidal signal generation
- Frequency Modulation
- Amplitude/product modulation
- Signal visualization
- Sampling and waveform resolution

## Author

**Engr. Amna Zaheer**  
Electrical Engineering | RF & Microwave Engineering | Electronic Warfare | DSP
