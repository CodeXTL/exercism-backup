proc isIsogram {input} {
    set counts [dict create]
    foreach char [split [string toupper $input] ""] {
        if {[dict exists $counts $char]} {
            return 0
        }
        if {[regexp {[A-Z]} $char]} {
            dict incr counts $char 1
        }
    }
    return 1
}
