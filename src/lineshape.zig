pub fn scalarGeneralizedLogistic(
    xvar: f64,
    ampl: f64,
    xavg: f64,
    logm: f64,
    logk: f64,
    logc: f64,
) f64 {
    const m: f64 = @exp(logm);
    const s: f64 = @exp(logk - logm);
    const c: f64 = @exp(logc);
    return ampl * @exp(-m * math.log1p(@exp(s * (xvar - xavg)))) + c;
}

pub fn scalarAsymmetricLorentzian(
    xvar: f64,
    ampl: f64,
    xavg: f64,
    log_gamma_left: f64,
    log_gamma_right: f64,
) f64 {
    const gamma: f64 = @exp(if (xvar < xavg) log_gamma_left else log_gamma_right);
    return ampl / (1.0 + square((xvar - xavg) / gamma));
}

pub fn scalarGaussian(xvar: f64, xavg: f64, sigma: f64) f64 {
    return CONST_GAUSSIAN_NORM * @exp(-0.5 * square((xvar - xavg) / sigma)) / sigma;
}

pub fn scalarLorentzian(xvar: f64, xavg: f64, gamma: f64) f64 {
    return CONST_LORENTZIAN_NORM * gamma / (square(xvar - xavg) + square(gamma));
}

pub fn scalarPseudoVoigt(
    xvar: f64,
    ampl: f64,
    xavg: f64,
    log_sigma: f64,
    log_gamma: f64,
) f64 {
    const sigma: f64 = @exp(log_sigma);
    const gamma: f64 = @exp(log_gamma);

    // Gaussian and Lorentzian FWHM
    const fG: f64 = CONST_GAUSSIAN_FWHM * sigma;
    const fL: f64 = CONST_LORENTZIAN_FWHM * gamma;

    const fG2: f64 = fG * fG;
    const fG3: f64 = fG2 * fG;
    const fG4: f64 = fG3 * fG;
    const fG5: f64 = fG4 * fG;

    const fL2: f64 = fL * fL;
    const fL3: f64 = fL2 * fL;
    const fL4: f64 = fL3 * fL;
    const fL5: f64 = fL4 * fL;

    // Pseudo-Voigt total FWHM
    const f5: f64 =
        fG5 +
        2.69269 * fG4 * fL +
        2.42843 * fG3 * fL2 +
        4.47163 * fG2 * fL3 +
        0.07842 * fG * fL4 +
        fL5;

    const f: f64 = @exp(0.2 * @log(f5));

    // Lorentzian mixing fraction
    const r: f64 = fL / f;
    const r2: f64 = r * r;
    const r3: f64 = r2 * r;

    const eta: f64 = 1.36603 * r - 0.47719 * r2 + 0.11116 * r3;

    const sigma_eff: f64 = CONST_GAUSSIAN_FWHM_INV * f;
    const gamma_eff: f64 = CONST_LORENTZIAN_FWHM_INV * f;

    return ampl * (eta * scalarLorentzian(xvar, xavg, gamma_eff) +
        (1.0 - eta) * scalarGaussian(xvar, xavg, sigma_eff));
}

inline fn square(x: f64) f64 {
    return x * x;
}

const CONST_GAUSSIAN_NORM: comptime_float = 1.0 / @sqrt(2.0 * math.pi);
const CONST_LORENTZIAN_NORM: comptime_float = 1.0 / math.pi;
const CONST_GAUSSIAN_FWHM: comptime_float = 2.0 * @sqrt(2.0 * @log(2.0));
const CONST_LORENTZIAN_FWHM: comptime_float = 2.0;
const CONST_GAUSSIAN_FWHM_INV: comptime_float = 1.0 / CONST_GAUSSIAN_FWHM;
const CONST_LORENTZIAN_FWHM_INV: comptime_float = 0.5; // 1.0 / CONST_LORENTZIAN_FWHM

const std = @import("std");
const math = std.math;
const debug = std.debug;
