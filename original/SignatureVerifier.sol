// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract SignatureVerifier {

    function verify(
        string memory message,
        bytes memory signature
    ) public pure returns (address) {

        require(signature.length == 65, "Invalid length");

        bytes32 messageHash = keccak256(
            abi.encodePacked(
                "\x19Ethereum Signed Message:\n",
                _length(message),
                message
            )
        );

        bytes32 r;
        bytes32 s;
        uint8 v;

        assembly {
            r := mload(add(signature, 32))
            s := mload(add(signature, 64))
            v := byte(0, mload(add(signature, 96)))
        }

        return ecrecover(messageHash, v, r, s);
    }

    function _length(
        string memory message
    ) internal pure returns (string memory) {
        uint256 n = bytes(message).length;

        if (n == 0) return "0";

        uint256 temp = n;
        uint256 digits;

        while (temp != 0) {
            digits++;
            temp /= 10;
        }

        bytes memory result = new bytes(digits);

        while (n != 0) {
            digits--;
            result[digits] = bytes1(
                uint8(48 + n % 10)
            );
            n /= 10;
        }

        return string(result);
    }
}
