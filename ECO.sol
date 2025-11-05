
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/*
 * ECO Token
 * - Fixed supply: 1,000,000,000 * 10^18
 * - decimals(): 18 (default in OZ ERC20)
 * - No mint() function -> total supply immutable after construction
 * - Burnable by holders (burn, burnFrom)
 * - No owner/admin functions
 */

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Burnable.sol";

contract ECO is ERC20, ERC20Burnable {
    // Total supply: 1,000,000,000 * 10^18
    uint256 public constant TOTAL_SUPPLY = 1_000_000_000 * 10 ** 18;

    /// @notice Constructor mints the entire supply to `initialRecipient` (immutable after deploy)
    /// @param initialRecipient address that will receive the full initial supply (use multisig)
    constructor(address initialRecipient) ERC20("ECO", "ECO") {
        require(initialRecipient != address(0), "ECO: zero address");
        _mint(initialRecipient, TOTAL_SUPPLY);
    }
}
