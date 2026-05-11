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
