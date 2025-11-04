// SPDX-License-Identifier: MIT
pragma solidity ^0.8.23;

import {Test} from "forge-std/Test.sol";
import {RegistrarController} from "src/L2/RegistrarController.sol";
import {IPriceOracle} from "src/L2/interface/IPriceOracle.sol";
import {TLDRegistrar} from "src/L2/TLDRegistrar.sol";
import {Registry} from "src/L2/Registry.sol";
import {IReverseRegistrar} from "src/L2/interface/IReverseRegistrar.sol";
import {ENS} from "ens-contracts/registry/ENS.sol";

import {MockTLDRegistrar} from "test/mocks/MockTLDRegistrar.sol";
import {MockReverseRegistrar} from "test/mocks/MockReverseRegistrar.sol";
import {MockNameWrapper} from "test/mocks/MockNameWrapper.sol";
import {MockPriceOracle} from "test/mocks/MockPriceOracle.sol";
import {MockPublicResolver} from "test/mocks/MockPublicResolver.sol";
import {TEN_NODE, REVERSE_NODE} from "src/util/Constants.sol";

import "forge-std/console.sol";

contract RegistrarControllerBase is Test {
    RegistrarController public controller;
    MockTLDRegistrar public base;
    MockReverseRegistrar public reverse;
    MockPriceOracle public prices;
    Registry public registry;
    MockPublicResolver public resolver;

    address owner = makeAddr("owner");
    address user = makeAddr("user");
    address payments = makeAddr("payments");

    bytes32 public rootNode = TEN_NODE;
    string public rootName = ".ten";
    string public name = "test";
    string public shortName = "t";
    bytes32 public nameLabel = keccak256(bytes(name));
    bytes32 public shortNameLabel = keccak256(bytes(shortName));

    uint256 duration = 365 days;

    uint256 deployTime = 1720000000; // July 3, 2024
    uint256 launchTime = 1720800000; // July 12, 2024

    function setUp() public {
        base = new MockTLDRegistrar();
        reverse = new MockReverseRegistrar();
        prices = new MockPriceOracle();
        registry = new Registry(owner);
        resolver = new MockPublicResolver();

        _establishNamespace();

        vm.warp(deployTime);
        vm.prank(owner);
        controller = new RegistrarController(
            TLDRegistrar(address(base)),
            IPriceOracle(address(prices)),
            IReverseRegistrar(address(reverse)),
            owner,
            rootNode,
            rootName,
            payments
        );
    }

    function test_controller_constructor() public view {
        assertEq(address(controller.prices()), address(prices));
        assertEq(address(controller.reverseRegistrar()), address(reverse));
        assertTrue(reverse.hasClaimed(owner));
        assertEq(controller.owner(), owner);
        assertEq(controller.rootNode(), rootNode);
        assertEq(keccak256(bytes(controller.rootName())), keccak256(bytes(rootName)));
    }

    function _establishNamespace() internal virtual {}

    function _getDefaultRegisterRequest() internal view virtual returns (RegistrarController.RegisterRequest memory) {
        return RegistrarController.RegisterRequest({
            name: name,
            owner: user,
            duration: duration,
            resolver: address(resolver),
            data: _getDefaultRegisterData(),
            reverseRecord: true
        });
    }

    function _getDefaultRegisterData() internal view virtual returns (bytes[] memory data) {
        data = new bytes[](1);
        data[0] = bytes(name);
    }
}
