proc heyBob {input} {
    set is_question [regexp {\? *$} $input]

    set has_chars   [regexp {[A-Z]} $input]
    set is_all_caps [expr {$input == [string toupper $input]}]
    set is_yelling  [expr {$has_chars && $is_all_caps}]
    
    set is_empty    [expr {[string trim $input] eq ""}]
    
    if {!$is_empty && $is_question && $is_yelling} {
        return "Calm down, I know what I'm doing!"
    } elseif {!$is_empty && $is_question} {
        return "Sure."
    } elseif {!$is_empty && $is_yelling} {
        return "Whoa, chill out!"
    } elseif {$is_empty} {
        return "Fine. Be that way!"
    } else {
        return "Whatever."
    }
}
