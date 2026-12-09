
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "./LendingProtocol.sol";

contract Lender {

    LendingProtocol public immutable protocol;

    struct Request {
        uint256 id;
        uint256 collateral;
        uint256 debt;
    }

    constructor(LendingProtocol lendingProtocol) {
        protocol = lendingProtocol;
    }

    function generateRequests(
        address account,
        uint256 seed
    ) external view returns (
        Request[6] memory requests
    ) {

        (uint256 collateral, uint256 debt) =
            protocol.getPosition(account);

        for (uint256 i = 0; i < 6; i++) {

            uint256 randomValue = uint256(
                keccak256(abi.encode(seed, i))
            );

            requests[i] = Request({
                id: i + 1,
                collateral: randomValue % (collateral + 1),
                debt: debt
            });
        }
    }
}
