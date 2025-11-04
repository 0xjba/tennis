// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.23;

import "forge-std/Script.sol";

import {IPriceOracle} from "src/L2/interface/IPriceOracle.sol";
import {TLDRegistrar} from "src/L2/TLDRegistrar.sol";
import {Registry} from "src/L2/Registry.sol";
import {IERC20} from "openzeppelin-contracts/contracts/token/ERC20/IERC20.sol";
import {IReverseRegistrar} from "src/L2/interface/IReverseRegistrar.sol";
import {RegistrarController} from "src/L2/RegistrarController.sol";
import {NameEncoder} from "ens-contracts/utils/NameEncoder.sol";

import "src/util/Constants.sol";

contract DeployRegistrarController is Script {
    function run() external {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        address deployerAddress = vm.addr(deployerPrivateKey);
        vm.startBroadcast(deployerPrivateKey);

        /// L2 Resolver constructor data
        address oracle = vm.envAddress("PRICE_ORACLE_ADDR");
        address reverse = vm.envAddress("REVERSE_REGISTRAR_ADDR"); // deployer-owned rev registrar
        address registrar = vm.envAddress("REGISTRAR_ADDR");
        (, bytes32 rootNode) = NameEncoder.dnsEncodeName("ten");
        string memory rootName = ".ten";

        RegistrarController controller = new RegistrarController(
            TLDRegistrar(registrar),
            IPriceOracle(oracle),
            IReverseRegistrar(reverse),
            deployerAddress,
            rootNode,
            rootName,
            deployerAddress
        );

        console.log("RegistrarController deployed to:");
        console.log(address(controller));

        vm.stopBroadcast();
    }
}
