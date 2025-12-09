// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title IVerifier
 * @notice Interface for ZK proof verification
 * @dev Implemented by Noir-generated verifier contracts
 */
interface IVerifier {
    /**
     * @notice Verifies a ZK proof with given public inputs
     * @param proof The ZK proof bytes
     * @param publicInputs The public inputs for verification (e.g., commitment)
     * @return true if proof is valid, false otherwise
     */
    function verify(bytes calldata proof, bytes calldata publicInputs) external returns (bool);
}

