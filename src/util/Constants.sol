// SPDX-License-Identifier: MIT
pragma solidity ^0.8.23;

// @param ETH_NODE The node hash of "eth"
bytes32 constant ETH_NODE = 0x93cdeb708b7545dc668eb9280176169d1c33cfd8ed6f04690a0bcc88a93fc4ae;
// @param TEN_NODE The node hash of "ten"
bytes32 constant TEN_NODE = 0xcfc5d8f9e0f01b58904508b31ecb6aac587804c783c1a800092e8063c37ebb6c;
// @param REVERSE_NODE The node hash of "reverse"
bytes32 constant REVERSE_NODE = 0xa097f6721ce401e757d1223a763fef49b8b5f90bb18567ddb86fd205dff71d34;
// @param ADDR_REVERSE_NODE The node hash of "addr.reverse"
bytes32 constant ADDR_REVERSE_NODE = 0x91d1777781884d03a6757a803996e38de2a42967fb37eeaca72729271025a9e2;
// @param TEN_REVERSE_NODE The ENSIP-19 compliant ten-specific reverse node hash
// Note: Update with TEN chain ID when known (format: "{chainId}.reverse")
bytes32 constant TEN_REVERSE_NODE = 0x08d9b0993eb8c4da57c37a4b84a6e384c2623114ff4e9370ed51c9b8935109ba;
// @param GRACE_PERIOD the grace period for expired names
uint256 constant GRACE_PERIOD = 90 days;
// @param TEN_NAME The dnsName of "ten" returned by NameEncoder.dnsEncode("ten")
bytes constant TEN_NAME = hex"0374656e00";
