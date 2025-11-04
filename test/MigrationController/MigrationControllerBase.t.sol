//SPDX-License-Identifier: MIT
pragma solidity ^0.8.23;

import {MigrationController} from "src/L2/MigrationController.sol";
import {MockAddrResolver} from "test/mocks/MockAddrResolver.sol";
import {NameEncoder} from "ens-contracts/utils/NameEncoder.sol";
import {Registry} from "src/L2/Registry.sol";
import {Test} from "forge-std/Test.sol";

import {TEN_NODE, REVERSE_NODE, TEN_REVERSE_NODE, TEN_NAME} from "src/util/Constants.sol";

contract MigrationControllerBase is Test {
    MigrationController migrationController;
    Registry registry;
    MockAddrResolver resolver;

    uint256 constant TEN_COINTYPE = 0x80002105; // TODO: Update with actual TEN network coin type
    bytes32 constant ROOT_NODE = bytes32(0);

    address owner = makeAddr("owner");
    address alice = makeAddr("alice");

    string aliceName = "alice";
    string fullAliceName = "alice.ten";
    bytes32 aliceNode;
    bytes32 aliceLabel;

    function setUp() public {
        aliceLabel = keccak256(bytes(aliceName));
        (, aliceNode) = NameEncoder.dnsEncodeName(fullAliceName);

        registry = new Registry(owner);

        resolver = new MockAddrResolver();
        _establishNamespace();

        migrationController = new MigrationController(registry, TEN_COINTYPE, address(resolver), owner);
    }

    function _establishNamespace() internal {
        // establish .ten namespace and assign ownership of ten to the owner
        bytes32 tenLabel = keccak256("ten");
        vm.startPrank(owner);
        registry.setSubnodeOwner(ROOT_NODE, tenLabel, owner);
        vm.stopPrank();
    }

    // alice.ten to alice with resolver.
    function _setupAliceNode() internal {
        vm.prank(owner);
        registry.setSubnodeRecord(TEN_NODE, aliceLabel, alice, address(resolver), 0);
    }

    function _createAddrResolverRecord() internal {
        vm.prank(alice);
        resolver.setAddr(aliceNode, alice);
    }

    function _createTenAddrResolverRecord() internal {
        vm.prank(alice);
        resolver.setAddr(aliceNode, TEN_COINTYPE, addressToBytes(alice));
    }

    function _getNodesArray() internal view returns (bytes32[] memory) {
        bytes32[] memory nodes = new bytes32[](1);
        nodes[0] = aliceNode;
        return nodes;
    }

    function bytesToAddress(bytes memory b) internal pure returns (address payable a) {
        require(b.length == 20);
        assembly {
            a := div(mload(add(b, 32)), exp(256, 12))
        }
    }

    function addressToBytes(address a) internal pure returns (bytes memory b) {
        b = new bytes(20);
        assembly {
            mstore(add(b, 32), mul(a, exp(256, 12)))
        }
    }
}
