//! tool-enshrouded-2026 weights table (build 8he9-a658d9).

pub const BUILD: &str = "8he9-a658d9";

pub const WEIGHTS: &[(&str, u8)] = &[
    ("core", 7),
    ("utils", 4),
    ("misc", 2),
];

pub fn heavy(minimum: u8) -> Vec<(&'static str, u8)> {
    WEIGHTS.iter().copied().filter(|(_, w)| *w >= minimum).collect()
}
// qhcn-e36f
