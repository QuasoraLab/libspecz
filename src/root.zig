// = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = =
// Regressions
// = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = =

const Linear = @import("./Linear.zig");

export fn jl_linear_regression(
    jl_pvec: [*]f64,
    jl_xarr: [*]f64,
    jl_yarr: [*]f64,
    jl_size: usize,
) void {
    const param: Linear.RegressionEstimate = Linear.regress(
        jl_xarr[0..jl_size],
        jl_yarr[0..jl_size],
    );

    jl_pvec[0] = param.a;
    jl_pvec[1] = param.b;
}

// = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = =
// Conversions
// = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = =

const energy = @import("./conversion/energy.zig");

export fn jl_electronvolt_from_nanometer(wavelength: f64) f64 {
    return energy.electronvoltFromNanometer(wavelength);
}

export fn jl_millielectronvolt_from_micrometer(wavelength: f64) f64 {
    return energy.millielectronvoltFromMicrometer(wavelength);
}

const arpes = @import("./conversion/arpes.zig");

export fn jl_momentum_from_angle(
    angle_deg: f64,
    energy_ev: f64,
    work_function_ev: f64,
) f64 {
    return arpes.momentumFromAngle(
        angle_deg,
        energy_ev,
        work_function_ev,
    );
}

export fn jl_angle_from_momentum(
    momentum_inv_angstrom: f64,
    energy_ev: f64,
    work_function_ev: f64,
) f64 {
    return arpes.angleFromMomentum(
        momentum_inv_angstrom,
        energy_ev,
        work_function_ev,
    );
}

export fn jl_energy_from_momentum(
    momentum_inv_angstrom: f64,
    effective_mass: f64,
    offset_ev: f64,
) f64 {
    return arpes.energyFromMomentum(
        momentum_inv_angstrom,
        effective_mass,
        offset_ev,
    );
}

// = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = =
// Line Shapes
// = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = =

const lineshape = @import("./lineshape.zig");

const GeneralizedLogistic = extern struct {
    ampl: f64,
    xavg: f64,
    logm: f64,
    logk: f64,
    logc: f64,
};

const AsymmetricLorentzian = extern struct {
    ampl: f64,
    xavg: f64,
    log_gamma_left: f64,
    log_gamma_right: f64,
};

const Gaussian = extern struct {
    xavg: f64,
    sigma: f64,
};

const Lorentzian = extern struct {
    xavg: f64,
    gamma: f64,
};

const PseudoVoigt = extern struct {
    ampl: f64,
    xavg: f64,
    log_sigma: f64,
    log_gamma: f64,
};

export fn jl_scalar_generalized_logistic(x: f64, p: GeneralizedLogistic) f64 {
    return lineshape.scalarGeneralizedLogistic(x, p.ampl, p.xavg, p.logm, p.logk, p.logc);
}

export fn jl_scalar_asymmetric_lorentzian(x: f64, p: AsymmetricLorentzian) f64 {
    return lineshape.scalarAsymmetricLorentzian(
        x,
        p.ampl,
        p.xavg,
        p.log_gamma_left,
        p.log_gamma_right,
    );
}

export fn jl_scalar_gaussian(x: f64, p: Gaussian) f64 {
    return lineshape.scalarGaussian(
        x,
        p.xavg,
        p.sigma,
    );
}

export fn jl_scalar_lorentzian(x: f64, p: Lorentzian) f64 {
    return lineshape.scalarLorentzian(
        x,
        p.xavg,
        p.gamma,
    );
}

export fn jl_scalar_pseudo_voigt(x: f64, p: PseudoVoigt) f64 {
    return lineshape.scalarPseudoVoigt(
        x,
        p.ampl,
        p.xavg,
        p.log_sigma,
        p.log_gamma,
    );
}
