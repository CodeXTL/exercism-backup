proc eggCount {number} {
    set num_eggs 0
    while {$number > 0} {
        incr num_eggs [expr {$number & 1}]
        set number [expr {$number >> 1}]
    }
    return $num_eggs
}
