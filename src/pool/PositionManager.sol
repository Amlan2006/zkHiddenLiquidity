// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "../hooks/ZKTickRangeHook.sol";

/// @notice Small helper contract demonstrating how to pack hookData and call pool manager.
/// In production you'd call PoolManager.addLiquidity and pass hookData; here it's a helper for tests.
contract PositionManager {
    address public hook;

    constructor(address _hook) {
        hook = _hook;
    }

    /// @notice create hookData for addLiquidity: proof and public inputs array
    function encodeHookData(bytes calldata proof, uint256 commitment, uint256 maskedLiquidity) external pure returns (bytes memory) {
        uint256;
        pub[0] = commitment;
        pub[1] = maskedLiquidity;
        return abi.encode(proof, pub);
    }
}
