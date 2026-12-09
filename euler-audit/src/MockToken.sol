
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract MockToken {

    string public constant name = "Mock Token";
    string public constant symbol = "MOCK";

    address public immutable owner;

    mapping(address => uint256) public balanceOf;

    constructor() {
        owner = msg.sender;
    }

    function createWallet(
        address account,
        uint256 balance
    ) external {

        require(
            msg.sender == owner,
            "Acces neautorizat"
        );

        balanceOf[account] = balance;
    }
}
