proc nucleotideCounts {strand} {
    set count [dict create "A" 0 "C" 0 "G" 0 "T" 0]
    while {$strand ne ""} {
        set curr_char [string index $strand 0]
        if {![regexp {[ACGT]} $curr_char]} {
            error "Invalid nucleotide in strand"
        }
        dict incr count $curr_char 1
        set strand [string range $strand 1 end]
    }
    return $count
}
