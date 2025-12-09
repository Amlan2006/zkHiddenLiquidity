use dep::std::hash::pedersen_hash;

/// Computes a Pedersen hash of the inputs
/// This is used to create the commitment hash
pub fn compute_commitment(
    tick_lower: Field,
    tick_upper: Field,
    liquidity: Field,
    secret: Field,
) -> Field {
    let hash_inputs = [tick_lower, tick_upper, liquidity, secret];
    pedersen_hash(hash_inputs)
}

/// Validates that tick_lower < tick_upper
pub fn validate_tick_order(tick_lower: Field, tick_upper: Field) -> bool {
    tick_lower < tick_upper
}

/// Validates that tick values are within valid range
/// MIN_TICK = -887272, MAX_TICK = 887272
pub fn validate_tick_range(tick: Field) -> bool {
    let min_tick = -887272;
    let max_tick = 887272;
    
    tick >= min_tick && tick <= max_tick
}

