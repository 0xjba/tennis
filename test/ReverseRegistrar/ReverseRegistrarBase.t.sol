//SPDX-License-Identifier: MIT
pragma solidity ^0.8.23;

import {Test} from "forge-std/Test.sol";
import {ReverseRegistrar} from "src/L2/ReverseRegistrar.sol";
import {Registry} from "src/L2/Registry.sol";
import {ENS} from "ens-contracts/registry/ENS.sol";
import {REVERSE_NODE, TEN_REVERSE_NODE} from "src/util/Constants.sol";

contract ReverseRegistrarBase is Test {
    address public owner = makeAddr("owner");
    address public user = makeAddr("user");
    address public controller = makeAddr("controller");

    Registry public registry;
    ReverseRegistrar public reverse;

    function setUp() public {
        registry = new Registry(owner);
        reverse = new ReverseRegistrar(ENS(address(registry)), owner, TEN_REVERSE_NODE);
        vm.prank(owner);
        reverse.setControllerApproval(controller, true);
        _registrySetup();
    }

    function _registrySetup() internal virtual {
        // establish the .ten namespace
        bytes32 tenLabel = keccak256("ten");
        vm.prank(owner);
        registry.setSubnodeOwner(0x0, tenLabel, owner);

        // establish the TEN reverse namespace
        vm.prank(owner);
        registry.setSubnodeOwner(0x0, keccak256("reverse"), owner);
        vm.prank(owner);
        registry.setSubnodeOwner(REVERSE_NODE, keccak256("TBD"), address(reverse)); // TODO: Update with TEN chain ID
    }

    function test_constructor() public view {
        assertTrue(reverse.owner() == owner);
        assertTrue(address(reverse.registry()) == address(registry));
        assertTrue(reverse.controllers(controller));
    }
}
