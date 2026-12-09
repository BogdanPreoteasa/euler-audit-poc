
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "./MockToken.sol";

contract LendingProtocol {

    MockToken public immutable token;

    address public immutable owner;

    uint256 private reserve = 10000;

    struct Position {
        uint256 collateral;
        uint256 debt;
    }

    mapping(address => Position) private positions;

    constructor(MockToken mockToken) {
        token = mockToken;
        owner = msg.sender;
    }

    function initializePosition(
        address account,
        uint256 collateral,
        uint256 debt
    ) external {

        require(
            msg.sender == owner,
            "Acces neautorizat"
        );

        positions[account] = Position(
            collateral,
            debt
        );
    }

    function getPosition(
        address account
    ) external view returns (
        uint256 collateral,
        uint256 debt
    ) {

        Position memory position = positions[account];

        return (
            position.collateral,
            position.debt
        );
    }

    function getReserve()
        external view returns (uint256)
    {
        return reserve;
    }

    function getWalletBalance(
        address account
    ) external view returns (uint256) {

        return token.balanceOf(account);
    }
}
