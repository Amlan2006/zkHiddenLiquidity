// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Script.sol";
import "../contracts/PrivateAMM.sol";
import "../contracts/verifier/NoirVerifier.sol";

/**
 * @title DeployScript
 * @notice Script to deploy the PrivateAMM system
 * @dev Run with: forge script script/Deploy.s.sol:DeployScript --rpc-url <RPC_URL> --broadcast
 */
contract DeployScript is Script {
    function setUp() public {}
    
    function run() public returns (PrivateAMM amm, NoirVerifier verifier) {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        vm.startBroadcast(deployerPrivateKey);
        
        console.log("Deploying NoirVerifier...");
        verifier = new NoirVerifier();
        console.log("NoirVerifier deployed at:", address(verifier));
        
        console.log("Deploying PrivateAMM...");
        amm = new PrivateAMM(address(verifier));
        console.log("PrivateAMM deployed at:", address(amm));
        
        vm.stopBroadcast();
        
        return (amm, verifier);
    }
}

