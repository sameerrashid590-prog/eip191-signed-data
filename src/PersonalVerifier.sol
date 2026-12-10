// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {ECDSA} from "@openzeppelin/contracts/utils/cryptography/ECDSA.sol";
import {MessageHashUtils} from "@openzeppelin/contracts/utils/cryptography/MessageHashUtils.sol";
contract PersonalVerifier {
    function digest(bytes32 message) public pure returns (bytes32) {
        return MessageHashUtils.toEthSignedMessageHash(message);
    }
    function recover(bytes32 message, bytes calldata signature) external pure returns (address) {
        return ECDSA.recover(digest(message), signature);
    }
}
