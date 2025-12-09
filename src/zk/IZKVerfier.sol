// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

interface IZKVerifier {
    /// @notice verify a serialized proof + public inputs
    /// @param proof serialized proof bytes (format depends on prover)
    /// @param pubInputs public inputs expected by verifier
    /// @return true if proof verifies
    function verifyProof(bytes calldata proof, uint256[] calldata pubInputs) external view returns (bool);
}
