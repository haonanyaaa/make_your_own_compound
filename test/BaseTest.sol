// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.24;

import {Test, console} from "forge-std/Test.sol";
import {Counter} from "../src/Counter.sol";

abstract contract BaseTest is Test {
    address internal alice = address(0xA11CE);
    address internal bob = address(0xB0B);
    address internal admin = address(0xADA11);

    function setUp() public virtual {
        // Give accounts ETH for gas
        vm.deal(alice, 100 ether);
        vm.deal(bob, 100 ether);
        vm.deal(admin, 100 ether);
    }

    // ---------- helper ---------

    // move the block forward with "blocks" amount
    function _roll(uint256 blocks) internal {
        vm.roll(block.number + blocks);
    }

    // move the blockchain clock forward with "secs" amount
    function _warp(uint256 secs) internal {
        vm.warp(block.timestamp + secs);
    }
}
