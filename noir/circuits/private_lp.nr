use dep::std::hash::pedersen_hash;

/// ZK Circuit for Private Liquidity Position
/// 
/// This circuit proves knowledge of:
/// - tick_lower: Lower tick bound of the liquidity position
/// - tick_upper: Upper tick bound of the liquidity position
/// - liquidity: Amount of liquidity
/// - secret: Secret value to prevent brute forcing
///
/// Without revealing these values, the circuit outputs:
/// - commitment: Pedersen hash of all inputs
///
/// Constraints:
/// - tick_lower < tick_upper
/// - Both ticks are within valid range [-887272, 887272]
/// - Liquidity must be positive (nonzero)

fn main(
    // Private inputs (witnesses)
    tick_lower: Field,
    tick_upper: Field,
    liquidity: Field,
    secret: Field,
    // Public output
    commitment: pub Field,
) {
    // Convert ticks to integers for comparison
    // Noir requires explicit casting for Field comparisons
    let tick_lower_int = tick_lower as i64;
    let tick_upper_int = tick_upper as i64;
    
    // Constraint 1: tick_lower must be less than tick_upper
    assert(tick_lower_int < tick_upper_int);
    
    // Constraint 2: Validate tick_lower is within valid range
    // MIN_TICK = -887272, MAX_TICK = 887272
    let min_tick: i64 = -887272;
    let max_tick: i64 = 887272;
    
    assert(tick_lower_int >= min_tick);
    assert(tick_lower_int <= max_tick);
    
    // Constraint 3: Validate tick_upper is within valid range
    assert(tick_upper_int >= min_tick);
    assert(tick_upper_int <= max_tick);
    
    // Constraint 4: Liquidity must be positive (nonzero)
    assert(liquidity != 0);
    
    // Compute commitment hash using Pedersen hash
    // Noir uses array syntax for hash inputs
    let hash_inputs = [tick_lower, tick_upper, liquidity, secret];
    let computed_commitment = pedersen_hash(hash_inputs);
    
    // Constraint 5: The provided commitment must match the computed hash
    assert(commitment == computed_commitment);
}
