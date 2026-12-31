proc nucleotideCounts {strand} {
    set counts [dict create "A" 0 "C" 0 "G" 0 "T" 0]
    while {$strand ne ""} {
        set curr_char [string index $strand 0]
        if {[dict exists $counts $curr_char]} {
            dict incr counts $curr_char 1 
        } else {
            error "Invalid nucleotide in strand"
        }
        set strand [string range $strand 1 end]
    }
    return $counts
}
