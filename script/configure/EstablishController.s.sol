// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.23;

import "forge-std/Script.sol";
import {TLDRegistrar} from "src/L2/TLDRegistrar.sol";
import {ReverseRegistrar} from "src/L2/ReverseRegistrar.sol";

contract EstablishController is Script {
    function run() external {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        vm.startBroadcast(deployerPrivateKey);

        address registrar = vm.envAddress("REGISTRAR_ADDR");
        address controller = vm.envAddress("REGISTRAR_CONTROLLER_ADDR");
        TLDRegistrar(registrar).addController(controller);

        address reverse = vm.envAddress("REVERSE_REGISTRAR_ADDR");
        ReverseRegistrar(reverse).setControllerApproval(controller, true);
        vm.stopBroadcast();
    }
}
