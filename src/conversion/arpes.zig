// = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = =
// Physical constants
//
// These are the same scaled mantissas as in the Julia implementation.
// With this convention:
//
//   energy      : eV
//   momentum    : Å^{-1}
//   angle       : degree
//   meff        : effective mass in units of electron mass (dimensionless)
//
// The omitted SI powers combine with the meter-to-angstrom conversion.
// = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = =

const CONST_ELECTRON_MASS_VALUE: comptime_float = 9.109_383_7139;
const CONST_REDUCED_PLANCK_EV_VALUE: comptime_float = 6.582_119_569;
const CONST_ELEMENTARY_CHARGE_VALUE: comptime_float = 1.602_176_634;

const MOMENTUM_FROM_ANGLE_FACTOR: comptime_float =
    @sqrt(2.0 * CONST_ELECTRON_MASS_VALUE / CONST_ELEMENTARY_CHARGE_VALUE) /
    CONST_REDUCED_PLANCK_EV_VALUE;

const ANGLE_FROM_MOMENTUM_FACTOR: comptime_float =
    CONST_REDUCED_PLANCK_EV_VALUE *
    @sqrt(0.5 * CONST_ELEMENTARY_CHARGE_VALUE / CONST_ELECTRON_MASS_VALUE);

const ENERGY_FROM_MOMENTUM_FACTOR: comptime_float =
    0.5 *
    (CONST_REDUCED_PLANCK_EV_VALUE * CONST_REDUCED_PLANCK_EV_VALUE) *
    CONST_ELEMENTARY_CHARGE_VALUE /
    CONST_ELECTRON_MASS_VALUE;

test "conversion factors" {
    try testing.expectApproxEqAbs(
        @as(f64, 0.5123167223558074),
        MOMENTUM_FROM_ANGLE_FACTOR,
        1e-15,
    );
    try testing.expectApproxEqAbs(
        @as(f64, 1.9519175470237595),
        ANGLE_FROM_MOMENTUM_FACTOR,
        1e-15,
    );
    try testing.expectApproxEqAbs(
        @as(f64, 3.8099821103792504),
        ENERGY_FROM_MOMENTUM_FACTOR,
        1e-15,
    );
    try testing.expectApproxEqAbs(
        @as(f64, 1.0),
        MOMENTUM_FROM_ANGLE_FACTOR * ANGLE_FROM_MOMENTUM_FACTOR,
        1e-15,
    );
}

// = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = =
// Main conversions
// = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = =

pub fn momentumFromAngle(
    angle_deg: f64,
    energy_ev: f64,
    work_function_ev: f64,
) f64 {
    return MOMENTUM_FROM_ANGLE_FACTOR *
        @sqrt(energy_ev - work_function_ev) * @sin(math.degreesToRadians(angle_deg));
}

pub fn angleFromMomentum(
    momentum_inv_angstrom: f64,
    energy_ev: f64,
    work_function_ev: f64,
) f64 {
    return math.radiansToDegrees(math.asin(ANGLE_FROM_MOMENTUM_FACTOR *
        momentum_inv_angstrom / @sqrt(energy_ev - work_function_ev)));
}

test "angle momentum round trip" {
    const angle_deg: f64 = 12.3;
    const energy_ev: f64 = 5.8;
    const work_function_ev: f64 = 4.401;

    const momentum_inv_angstrom: f64 = momentumFromAngle(angle_deg, energy_ev, work_function_ev);
    try testing.expectApproxEqAbs(0.12908891301270634, momentum_inv_angstrom, 1e-15);

    const angle_recovered: f64 = angleFromMomentum(momentum_inv_angstrom, energy_ev, work_function_ev);
    try testing.expectApproxEqAbs(angle_deg, angle_recovered, 1e-15);
}

pub fn energyFromMomentum(
    momentum_inv_angstrom: f64,
    effective_mass: f64,
    offset_ev: f64,
) f64 {
    return offset_ev +
        ENERGY_FROM_MOMENTUM_FACTOR *
            (momentum_inv_angstrom * momentum_inv_angstrom) / effective_mass;
}

test "energy from momentum" {
    const momentum_inv_angstrom: f64 = 0.1;
    const effective_mass: f64 = 1.5;
    const offset_ev: f64 = 5.2;

    const energy: f64 = energyFromMomentum(momentum_inv_angstrom, effective_mass, offset_ev);
    try testing.expectApproxEqAbs(5.2253998807358615, energy, 1e-15);
}

const std = @import("std");
const math = std.math;
const testing = std.testing;
