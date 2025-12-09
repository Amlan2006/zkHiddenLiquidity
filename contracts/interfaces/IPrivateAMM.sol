// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title IPrivateAMM
 * @notice Interface for the ZK-enabled private liquidity AMM
 */
interface IPrivateAMM {
    /**
     * @notice Event emitted when liquidity is added
     * @param positionId The unique position identifier
     * @param owner The address that owns the position
     * @param commitment The commitment hash of the position
     */
    event LiquidityAdded(
        uint256 indexed positionId,
        address indexed owner,
        bytes32 indexed commitment
    );

    /**
     * @notice Event emitted when liquidity is removed
     * @param positionId The unique position identifier
     * @param owner The address that owned the position
     */
    event LiquidityRemoved(
        uint256 indexed positionId,
        address indexed owner
    );

    /**
     * @notice Add liquidity to the AMM with hidden parameters
     * @param commitment The commitment hash (tickLower, tickUpper, liquidity, secret)
     * @param proof The ZK proof proving knowledge of the position parameters
     * @return positionId The unique identifier for this liquidity position
     */
    function addLiquidity(bytes32 commitment, bytes calldata proof) external returns (uint256 positionId);

    /**
     * @notice Remove liquidity from the AMM
     * @param positionId The unique identifier of the position to remove
     * @param proof The ZK proof proving ownership and valid removal parameters
     */
    function removeLiquidity(uint256 positionId, bytes calldata proof) external;

    /**
     * @notice Get commitment for a given position
     * @param positionId The position identifier
     * @return commitment The commitment hash
     */
    function getCommitment(uint256 positionId) external view returns (bytes32 commitment);
}

