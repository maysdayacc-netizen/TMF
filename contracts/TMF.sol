
// SPDX-License-Identifier: MIT
// Compatible with OpenZeppelin Contracts ^5.5.0
pragma solidity ^0.8.27;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract TMF is ERC20, ERC20Permit, Ownable {
    constructor() 
        ERC20("TMF Token", "TMF") 
        ERC20Permit("TMF Token")   // Must match ERC20 name
        Ownable(msg.sender) 
    {
        // Fixed total supply: 1,000,000,000 TMF (1 Billion)
        _mint(msg.sender, 1_000_000_000 * 10 ** decimals());
    }
}