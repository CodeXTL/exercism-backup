proc heyBob {input} {
    set trimmed_input [string trim $input]

    set is_empty    [expr {$trimmed_input eq ""}]
    if {$is_empty} {
        return "Fine. Be that way!"
    }

    set is_question [regexp {\? *$} $input]
    set is_yelling  [expr {
        [regexp {[[:upper:]]} $trimmed_input] && 
        ![regexp {[[:lower:]]} $trimmed_input]
    }]

    if {$is_question && $is_yelling} {
        return "Calm down, I know what I'm doing!"
    } elseif {$is_question} {
        return "Sure."
    } elseif {$is_yelling} {
        return "Whoa, chill out!"
    } else {
        return "Whatever."
    }
}
