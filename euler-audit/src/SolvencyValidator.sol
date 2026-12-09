
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract SolvencyValidator {

    uint256 public constant PRECISION = 1e18;
    uint256 public constant COLLATERAL_FACTOR = 80;

    function healthFactor(
        uint256 collateral,
        uint256 debt
    ) public pure returns (uint256) {

        if (debt == 0) {
            return type(uint256).max;
        }

        return collateral * COLLATERAL_FACTOR
            / 100 * PRECISION / debt;
    }

    function isSolvent(
        uint256 collateral,
        uint256 debt
    ) public pure returns (bool) {

        return healthFactor(collateral, debt)
            >= PRECISION;
    }

    function patchedReview(
        uint256 collateral,
        uint256 debt
    ) external pure returns (bool) {

        return isSolvent(collateral, debt);
    }
}
