# Snell's Law – Optical Refraction

A MATLAB-based simulation of light propagation at a planar dielectric interface, demonstrating Snell's law, reflection, refraction, and Fresnel equations for TE and TM polarizations.

## Overview

This project investigates the behavior of monochromatic light at the interface between two homogeneous, isotropic, lossless dielectric media.

The simulation calculates the angles of reflection and refraction, evaluates the Fresnel reflection and transmission coefficients, and examines the dependence of reflectance and transmittance on the angle of incidence.

The current configuration considers light propagating from air into glass.

## Physical Model

The simulation is based on the following assumptions:

- Monochromatic incident light.
- Two homogeneous and isotropic dielectric media.
- Non-magnetic materials.
- Lossless optical media.
- Planar interface between the two media.
- Geometrical optics approximation.

## Theoretical Background

### 1. Snell's Law

The relationship between the incident and refracted angles is governed by Snell's law:

$$
n_1\sin\theta_1=n_2\sin\theta_2
$$

where $n_1$ and $n_2$ are the refractive indices of the incident and transmitted media, respectively.

The reflection angle is equal to the angle of incidence:

$$
\theta_r=\theta_1
$$

The critical angle, when light propagates from a higher-index medium to a lower-index medium, is given by:

$$
\theta_c=\sin^{-1}\left(\frac{n_2}{n_1}\right)
$$

for $n_1>n_2$.

### 2. Fresnel Equations

The Fresnel equations describe the reflection and transmission of electromagnetic waves at a dielectric interface.

For TE (s-polarized) light, the reflection coefficient is:

$$
r_{TE}=
\frac{n_1\cos\theta_1-n_2\cos\theta_2}
{n_1\cos\theta_1+n_2\cos\theta_2}
$$

For TM (p-polarized) light:

$$
r_{TM}=
\frac{n_2\cos\theta_1-n_1\cos\theta_2}
{n_2\cos\theta_1+n_1\cos\theta_2}
$$

The reflectance is calculated as:

$$
R_{TE}=|r_{TE}|^2
$$

$$
R_{TM}=|r_{TM}|^2
$$

### 3. Transmittance

The transmission coefficients for TE and TM polarizations are:

$$
t_{TE}=
\frac{2n_1\cos\theta_1}
{n_1\cos\theta_1+n_2\cos\theta_2}
$$

$$
t_{TM}=
\frac{2n_1\cos\theta_1}
{n_2\cos\theta_1+n_1\cos\theta_2}
$$

The corresponding power transmittances are:

$$
T_{TE}=
\frac{n_2\cos\theta_2}{n_1\cos\theta_1}
|t_{TE}|^2
$$

$$
T_{TM}=
\frac{n_2\cos\theta_2}{n_1\cos\theta_1}
|t_{TM}|^2
$$

For lossless dielectric media, energy conservation requires:

$$
R+T=1
$$

### 4. Brewster's Angle

For TM polarization, the reflectance vanishes at the Brewster angle:

$$
\theta_B=\tan^{-1}\left(\frac{n_2}{n_1}\right)
$$

At this angle:

$$
R_{TM}=0
$$

and, for lossless media:

$$
T_{TM}=1
$$

## Simulation Parameters

The default simulation parameters are:

| $$Parameter$$ | $$Value$$ |
|---|---:|
| $$Incident\ medium$$ | $$Air$$ |
| $$Transmitted\ medium$$ | $$Glass$$ |
| $$Refractive\ index\ (n_1)$$ | $$1.00$$ |
| $$Refractive\ index\ (n_2)$$ | $$1.50$$ |
| $$Incident\ angle$$ | $$45^\circ$$ |
| $$Number\ of\ angular\ sampling\ points$$ | $$500$$ |

## Simulation Results

### 01. Ray Diagram

Visualizes the incident, reflected, and refracted rays at the dielectric interface, including the corresponding angles and refractive indices.

<p align="center">
  <img src="Results/01_Ray_Diagram.png" width="400">
</p>

### 02. Refraction Angle vs. Incident Angle

Shows the angular dependence of the refracted beam according to Snell's law. The dashed line represents the reference condition $\theta_2=\theta_1$.


<p align="center">
  <img src="Results/02_Refraction_Angle.png" width="400">
</p>

### 03. Fresnel Reflectance and Transmittance

Presents the angular dependence of reflectance and transmittance for TE and TM polarizations.

The TM reflectance reaches zero at the Brewster angle, while the corresponding transmittance reaches unity.


<p align="center">
  <img src="Results/03_Fresnel_Coefficients.png" width="400">
</p>

## Numerisal Results

For the default configuration ($n_1=1.00$, $n_2=1.50$, and $\theta_1=45^\circ$), the simulation produces:

| $$Quantity$$ | $$Numerical\ Value$$ |
|---|---:|
| $$Refraction\ angle$$ | $$28.1255^\circ$$ |
| $$Reflection\ angle$$ | $$45.0000^\circ$$ |
| $$TE\ reflectance$$ | $$0.092013$$ |
| $$TM\ reflectance$$ | $$0.008466$$ |
| $$TE\ transmittance$$ | $$0.907987$$ |
| $$TM\ transmittance$$ | $$0.991534$$ |
| $$Brewster\ angle$$ | $$56.3099^\circ$$ |

The energy conservation errors are approximately:

- TE polarization: $2.22\times10^{-16}$
- TM polarization: $0.00$

These results confirm numerical consistency with the Fresnel equations and energy conservation.

## Project Structure

```text
Snells-Law-Optical-Refraction/
│
├── Snells_Law_Optical_Refraction.m
│
├── Results/
│   ├── 01_Ray_Diagram.png
│   ├── 02_Refraction_Angle.png
│   └── 03_Fresnel_Coefficients.png
│
└── README.md
```

## How to Run

1. Clone or download this repository.
2. Open MATLAB.
3. Navigate to the project directory.
4. Run the following script:

```matlab
Snells_Law_Optical_Refraction
```

The simulation automatically performs the calculations, generates three figures, and exports them at 300 DPI into the `Results` directory.

## Requirements

- MATLAB
- MATLAB graphics and numerical computing functionality
- `exportgraphics` support for figure export

## Author

**Douman**  
PhD Student in Photonics  
University of Tabriz

**Research Interests:** Photonic Crystals, Nonlinear Optics, Excitonic Physics, and Scientific Computing.

## References

Saleh, B. E. A., and Teich, M. C., *Fundamentals of Photonics*, 3rd Edition, Wiley, 2019.

The theoretical formulation of Snell's law, Fresnel equations, Brewster's angle, and total internal reflection is based on standard electromagnetic optics relations presented in this reference.

## License

This project is intended for educational and scientific computing purposes.
