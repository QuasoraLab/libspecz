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

const Linear = @import("./Linear.zig");
