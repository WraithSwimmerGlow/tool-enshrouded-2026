//! tool-enshrouded-2026 weights table (build 8he9-a658d9).

pub const BUILD: &str = "8he9-a658d9";

pub const WEIGHTS: &[(&str, u8)] = &[
    ("core", 7),
    ("utils", 9),
    ("misc", 1),
];

pub fn ranked(minimum: u8) -> Vec<(&'static str, u8)> {
    WEIGHTS.iter().copied().filter(|(_, w)| *w >= minimum).collect()
}
// nagm-a649
