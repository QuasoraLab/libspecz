const std = @import("std");
const math = std.math;
const debug = std.debug;
const testing = std.testing;

fn pow10(order: usize) u64 {
    var int: u64 = 1;
    for (0..order) |_| int *= 10;
    return int;
}

fn intFromDecimalDigits(digits: []u8, order: usize) u64 {
    var int: u64 = 0;
    var ind: usize = 0;

    while (ind <= order) : (ind += 1) {
        int = int * 10 + digits[ind];
    }

    return int;
}

test "Find largest valid fractional bits" {
    const frac_decimal_digits: comptime_int = 3;

    const int_of_decimal_digits: u64 = intFromDecimalDigits(
        @constCast(&PIO2_DIGITS),
        frac_decimal_digits,
    );
    debug.print(
        "int_of_decimal_digits =\n    {any}\n",
        .{int_of_decimal_digits},
    );

    const frac_decimal_order: u64 = pow10(frac_decimal_digits);
    debug.print("frac_decimal_order =\n    {any}\n", .{frac_decimal_order});

    var frac_bits: u64 = 0;
    var var_p_lo: ?u64 = null;
    var var_p_hi: ?u64 = null;

    while (true) : (frac_bits += 1) {
        const shift: u6 = @intCast(frac_bits);

        const lo: u64 = (int_of_decimal_digits << shift) / frac_decimal_order;
        const hi: u64 = (((int_of_decimal_digits + 1) << shift) - 1) / frac_decimal_order;

        if (lo == hi) {
            var_p_lo = lo;
            var_p_hi = hi;
            debug.print(
                "lo, hi (B = {d: >2}) = {d: >4}, {d: >4}\n",
                .{ shift, lo, hi },
            );
        } else {
            debug.print(
                "lo, hi (B = {d: >2}) = {d: >4}, {d: >4} --> unsafe\n",
                .{ shift, lo, hi },
            );
            break;
        }
    }

    debug.print(
        "the largest fractional bits =\n    {any}\n",
        .{frac_bits},
    );
}

const PIO2_DIGITS: [128]u8 = .{
    1, 5, 7, 0, 7, 9, 6, 3, 2, 6, 7, 9, 4, 8, 9, 6,
    6, 1, 9, 2, 3, 1, 3, 2, 1, 6, 9, 1, 6, 3, 9, 7,
    5, 1, 4, 4, 2, 0, 9, 8, 5, 8, 4, 6, 9, 9, 6, 8,
    7, 5, 5, 2, 9, 1, 0, 4, 8, 7, 4, 7, 2, 2, 9, 6,
    1, 5, 3, 9, 0, 8, 2, 0, 3, 1, 4, 3, 1, 0, 4, 4,
    9, 9, 3, 1, 4, 0, 1, 7, 4, 1, 2, 6, 7, 1, 0, 5,
    8, 5, 3, 3, 9, 9, 1, 0, 7, 4, 0, 4, 3, 2, 5, 6,
    6, 4, 1, 1, 5, 3, 3, 2, 3, 5, 4, 6, 9, 2, 2, 3,
};

test "Check PIO2_DIGITS" {
    var gen: u512 = 0;
    for (PIO2_DIGITS) |digit| {
        gen = gen * 10 + digit;
    }

    try testing.expectEqual(
        15707963267948966192313216916397514420985846996875529104874722961539082031431044993140174126710585339910740432566411533235469223,
        gen,
    );

    return error.SkipZigTest;
}
