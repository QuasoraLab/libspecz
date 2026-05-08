pub const RegressionEstimate = struct {
    a: f64, // y-intercept
    b: f64, // slope
};

pub fn regress(x: []f64, y: []f64) RegressionEstimate {
    var s: f64 = 0.0;
    var sx: f64 = 0.0;
    var sy: f64 = 0.0;
    var sxx: f64 = 0.0;
    var sxy: f64 = 0.0;

    for (x, y) |xval, yval| {
        s += 1.0;
        sx += xval;
        sy += yval;
        sxx += xval * xval;
        sxy += xval * yval;
    }

    const d: f64 = s * sxx - sx * sx;

    return .{
        .a = (sxx * sy - sxy * sx) / d,
        .b = (s * sxy - sx * sy) / d,
    };
}

test "Simple Linear Regression" {
    // Ref: https://en.wikipedia.org/wiki/Simple_linear_regression#Numerical_example
    const xarr = [_]f64{
        1.47, 1.50, 1.52, 1.55, 1.57, 1.60, 1.63, 1.65,
        1.68, 1.70, 1.73, 1.75, 1.78, 1.80, 1.83,
    };
    const yarr = [_]f64{
        52.21, 53.12, 54.48, 55.84, 57.20, 58.57, 59.93, 61.29,
        63.11, 64.47, 66.28, 68.10, 69.92, 72.19, 74.46,
    };

    const param: RegressionEstimate = regress(
        @constCast(&xarr),
        @constCast(&yarr),
    );

    try testing.expectApproxEqAbs(-39.062, param.a, 1e-3);
    try testing.expectApproxEqAbs(61.272, param.b, 1e-3);
}

const std = @import("std");
const testing = std.testing;
