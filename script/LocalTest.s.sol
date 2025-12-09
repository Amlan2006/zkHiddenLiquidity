// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Script.sol";
import "../contracts/PrivateAMM.sol";
import "../contracts/verifier/NoirVerifier.sol";
import "../contracts/mocks/MockERC20.sol";

/**
 * @title LocalTestScript
 * @notice Script for local testing and demonstration
 * @dev Run with: forge script script/LocalTest.s.sol:LocalTestScript --fork-url http://localhost:8545
 */
contract LocalTestScript is Script {
    PrivateAMM public amm;
    NoirVerifier public verifier;
    MockERC20 public token0;
    MockERC20 public token1;
    
    function setUp() public {}
    
    function run() public {
        vm.startBroadcast();
        
        console.log("=== Deploying Test Contracts ===");
        
        // Deploy tokens
        console.log("Deploying MockERC20 tokens...");
        token0 = new MockERC20("Token0", "TKN0", 18, 1000000e18);
        token1 = new MockERC20("Token1", "TKN1", 18, 1000000e18);
        console.log("Token0 deployed at:", address(token0));
        console.log("Token1 deployed at:", address(token1));
        
        // Deploy verifier
        console.log("Deploying NoirVerifier...");
        verifier = new NoirVerifier();
        console.log("NoirVerifier deployed at:", address(verifier));
        
        // Deploy AMM
        console.log("Deploying PrivateAMM...");
        amm = new PrivateAMM(address(verifier));
        console.log("PrivateAMM deployed at:", address(amm));
        
        console.log("\n=== Deployment Complete ===");
        console.log("AMM Address:", address(amm));
        console.log("Verifier Address:", address(verifier));
        console.log("Token0 Address:", address(token0));
        console.log("Token1 Address:", address(token1));
        
        vm.stopBroadcast();
    }
}

