# Implement the procedures for Freelancer Rates below.
#
# Practice working with Tcl numbers: braced `expr {...}` for integer and
# floating-point arithmetic, math functions (`ceil`, `floor`, `int`), and
# `incr` for updating integer counts in place.

# 1. dayRate hourlyRate
#    Return the daily rate for 8 billable hours as a floating-point number.
proc dayRate {hourlyRate} {
    # multiply $hourlyRate by 8.0 inside a braced `expr`
    set billableHours 8.0
    return [expr {$hourlyRate * $billableHours}]
}

# 2. applyDiscount beforeDiscount discount
#    Apply a percentage discount (e.g., 10 or 10.5) to `beforeDiscount` and
#    return the discounted floating-point price.
proc applyDiscount {beforeDiscount discount} {
    # compute the discounted price using floating-point arithmetic in `expr`
    set percentRemain [expr {(100.0 - $discount)/100.0}]
    return [expr {$beforeDiscount * $percentRemain}]
}

# 3. monthlyRate hourlyRate discount
#    Calculate the discounted rate for a 22-day month, rounded up to the
#    nearest whole integer.
proc monthlyRate {hourlyRate discount} {
    # combine `dayRate`, `applyDiscount`, `ceil`, and `int`
    set billableHours 8.0
    set billableDays 22.0
    set monthlyTotal [expr {$hourlyRate * $billableHours * $billableDays}]
    set percentRemain [expr {(100.0 - $discount)/100.0}]
    return [expr {int(ceil($monthlyTotal * $percentRemain))}]
}

# 4. daysInBudget budget hourlyRate discount
#    Calculate how many complete workdays fit within `budget` at the
#    discounted daily rate, rounded down to the nearest whole integer.
proc daysInBudget {budget hourlyRate discount} {
    # divide $budget by the discounted daily rate, then round down with `floor` and `int`
    set billableHours 8.0
    set dailyTotal [expr {$hourlyRate * $billableHours}]
    set percentRemain [expr {(100.0 - $discount)/100.0}]
    set discountedDailyTotal [expr {$dailyTotal * $percentRemain}]
    return [expr {int(floor($budget / $discountedDailyTotal))}]
}

# 5. adjustBillableDays days delta
#    Adjust an integer `days` count by `delta` (positive or negative) using
#    `incr` and return the updated integer count.
proc adjustBillableDays {days delta} {
    # update `days` in place with `incr`
    return [incr days $delta]
}
