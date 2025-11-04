// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.23;

import "forge-std/Script.sol";
import {Registry} from "src/L2/Registry.sol";
import "src/util/Constants.sol";

contract EstablishNamespace is Script {
    function run() external {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        address deployerAddress = vm.addr(deployerPrivateKey);
        vm.startBroadcast(deployerPrivateKey);

        address ensAddress = vm.envAddress("REGISTRY_ADDR"); // deployer-owned registry
        Registry registry = Registry(ensAddress);
        address registrar = vm.envAddress("REGISTRAR_ADDR");

        // establish the .ten namespace
        bytes32 tenLabel = keccak256("ten");
        registry.setSubnodeOwner(0x0, tenLabel, registrar); // registrar must own TLD

        vm.stopBroadcast();
    }
}
