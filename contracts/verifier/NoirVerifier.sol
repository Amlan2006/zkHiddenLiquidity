// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "../interfaces/IVerifier.sol";

/**
 * @title NoirVerifier
 * @notice Placeholder verifier - manually integrate generated verifier when available
 * @dev To generate verifier:
 *      1. Use noir-verifier or similar tool with your compiled ACIR
 *      2. Or use Aztec's barretenberg or other verifier generators
 *      3. Integrate the generated contract and adapt verify() function
 */
contract NoirVerifier is IVerifier {
    function verify(bytes calldata, bytes calldata) external pure override returns (bool) {
        // Placeholder: Always returns false
        // Replace with actual verifier logic from generated contract
        return false;
    }
}
