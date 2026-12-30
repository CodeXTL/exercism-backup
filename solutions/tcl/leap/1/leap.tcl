#!/usr/bin/env tclsh

proc isLeapYear {year} {
    set is_div_by_4     [expr {$year % 4 == 0}]
    set is_div_by_100   [expr {$year % 100 == 0}]
    set is_div_by_400   [expr {$year % 400 == 0}]
    return [expr {
        ($is_div_by_4 && !$is_div_by_100) || $is_div_by_400
    }]
}
