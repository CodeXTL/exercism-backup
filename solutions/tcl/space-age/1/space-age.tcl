
const EARTH_SEC_PER_YR  31_557_600

const EARTH_TO_MERCURY  [expr {1/0.2408467}]
const EARTH_TO_VENUS    [expr {1/0.61519726}]
const EARTH_TO_MARS     [expr {1/1.8808158}]
const EARTH_TO_EARTH    1.0
const EARTH_TO_JUPITER  [expr {1/11.862615}]
const EARTH_TO_SATURN   [expr {1/29.447498}]
const EARTH_TO_URANUS   [expr {1/84.016846}]
const EARTH_TO_NEPTUNE  [expr {1/164.79132}]

proc onEarth {seconds} {
    return [expr {1.0 * $seconds / $::EARTH_SEC_PER_YR}]
}

proc onMercury {seconds} {
    return [expr {1.0 * [onEarth $seconds] * $::EARTH_TO_MERCURY}]
}

proc onVenus {seconds} {
    return [expr {1.0 * [onEarth $seconds] * $::EARTH_TO_VENUS}]    
}

proc onMars {seconds} {
    return [expr {1.0 * [onEarth $seconds] * $::EARTH_TO_MARS}]    
}

proc onJupiter {seconds} {
    return [expr {1.0 * [onEarth $seconds] * $::EARTH_TO_JUPITER}]    
}

proc onSaturn {seconds} {
    return [expr {1.0 * [onEarth $seconds] * $::EARTH_TO_SATURN}]
}

proc onUranus {seconds} {
    return [expr {1.0 * [onEarth $seconds] * $::EARTH_TO_URANUS}]
}
proc onNeptune {seconds} {
    return [expr {1.0 * [onEarth $seconds] * $::EARTH_TO_NEPTUNE}]
}

proc onSun {seconds} {
    error "not a planet"
}

# extra credit: generate the procedures programmatically
proc computeYears {seconds planet} {
    set onEarthYears [expr {1.0 * $seconds / $::EARTH_SEC_PER_YR}]
    return [expr {1.0 * $onEarthYears * [set ::EARTH_TO_[string toupper $planet]]}]
}