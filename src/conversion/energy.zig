// = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = =
// Physical constants
// = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = =

const CONST_PLANCK_EV_VALUE: comptime_float = 4.135_667_696;
const CONST_LIGHT_SPEED_VALUE: comptime_float = 2.99_792_458;

const ELECTRONVOLT_FROM_NANOMETER_FACTOR: comptime_float =
    1e2 * CONST_PLANCK_EV_VALUE * CONST_LIGHT_SPEED_VALUE;

// = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = =
// Main conversions
// = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = =

pub inline fn electronvoltFromNanometer(wavelength: f64) f64 {
    return ELECTRONVOLT_FROM_NANOMETER_FACTOR / wavelength;
}

test "test" {
    try testing.expectApproxEqAbs(1.239847, electronvoltFromNanometer(1e3), 1e-5);
}

const std = @import("std");
const testing = std.testing;
