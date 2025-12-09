// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

// NOTE: import paths assume you installed uniswap v4 core/periphery into contracts/lib.
// For simple tests we don't actually call PoolManager; we're just showing hook structure.
import {BaseHook} from "uniswap-v4-core/BaseHook.sol";
import {Hooks} from "uniswap-v4-core/libraries/Hooks.sol";
import {IZKVerifier} from "../zk/IZKVerifier.sol";

/// @title ZKTickRangeHook - simple Uniswap-v4 style hook that verifies a ZK proof on beforeAddLiquidity
contract ZKTickRangeHook is BaseHook {
    IZKVerifier public verifier;

    event ProofAccepted(address indexed sender, bytes32 commitment, uint256 maskedLiquidity);

    constructor(address _poolManager, address _verifier) BaseHook(_poolManager) {
        verifier = IZKVerifier(_verifier);
    }

    /// @dev declare which hook callbacks this contract supports
    function getHookPermissions() public pure override returns (Hooks.Permissions memory perm) {
        perm.beforeAddLiquidity = true;
        perm.afterAddLiquidity = false;
        perm.beforeRemoveLiquidity = false;
        perm.afterRemoveLiquidity = false;
        perm.beforeSwap = false;
        perm.afterSwap = false;
    }

    /// @notice Called by PoolManager before liquidity is added.
    /// hookData ABI: abi.encode(bytes proof, uint256[] pubInputs)
    function beforeAddLiquidity(address sender, bytes calldata hookData) external override onlyPoolManager returns (bytes4) {
        (bytes memory proof, uint256[] memory pubInputs) = abi.decode(hookData, (bytes, uint256[]));
        bool ok = verifier.verifyProof(proof, pubInputs);
        require(ok, "INVALID_ZK_PROOF");

        // Example: pubInputs could be [commitment, maskedLiquidity]
        // store/update any state if desired (we keep API minimal here)
        bytes32 commitment = bytes32(pubInputs.length > 0 ? pubInputs[0] : 0);
        uint256 masked = pubInputs.length > 1 ? pubInputs[1] : 0;
        emit ProofAccepted(sender, commitment, masked);

        return BaseHook.beforeAddLiquidity.selector;
    }
}
