pragma solidity ^0.8.24;

import "solady/tokens/ERC20.sol";

contract ERC20Mock is ERC20 {
    string private _n;
    string private _s;
    uint8 private _d;

    constructor(string memory name_, string memory symbol_, uint8 decimals_) {
        _n = name_;
        _s = symbol_;
        _d = decimals_;
    }

    function name() public view override returns (string memory) {
        return _n;
    }

    function symbol() public view override returns (string memory) {
        return _s;
    }

    function decimals() public view override returns (uint8) {
        return _d;
    }

    function mint(address to, uint256 amount) external {
        _mint(to, amount);
    }
}
