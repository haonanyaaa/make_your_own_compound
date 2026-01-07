pragma solidity ^0.8.24;

import "./BaseTest.sol";
import "../src/mocks/ERC20Mock.sol";

contract SanityTest is BaseTest {
    ERC20Mock internal usdc;

    function setUp() public override {
        super.setUp();
        usdc = new ERC20Mock("USD Coin", "USDC", 6);
    }

    function testMintMockToken() public {
        usdc.mint(alice, 1_000_000e6);
        assertEq(usdc.balanceOf(alice), 1_000_000e6);
    }
}
