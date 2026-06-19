// = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = =
// Physical constants
// = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = =

const CONST_PLANCK_EV_VALUE: comptime_float = 4.135_667_696;
const CONST_LIGHT_SPEED_VALUE: comptime_float = 2.99_792_458;

const ELECTRONVOLT_FROM_NANOMETER_FACTOR: comptime_float =
    1e2 * CONST_PLANCK_EV_VALUE * CONST_LIGHT_SPEED_VALUE;
const MILLIELECTRONVOLT_FROM_MICROMETER_FACTOR: comptime_float =
    1e2 * CONST_PLANCK_EV_VALUE * CONST_LIGHT_SPEED_VALUE;

// = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = =
// Main conversions
// = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = =

pub inline fn electronvoltFromNanometer(wavelength: f64) f64 {
    return ELECTRONVOLT_FROM_NANOMETER_FACTOR / wavelength;
}

test "test eV from nm" {
    try testing.expectApproxEqAbs(1.239847, electronvoltFromNanometer(1e3), 1e-5);
}

pub inline fn millielectronvoltFromMicrometer(wavelength: f64) f64 {
    return MILLIELECTRONVOLT_FROM_MICROMETER_FACTOR / wavelength;
}

test "test meV from µm" {
    try testing.expectApproxEqAbs(1239.847, millielectronvoltFromMicrometer(1.0), 1e-2);
}

const std = @import("std");
const testing = std.testing;
