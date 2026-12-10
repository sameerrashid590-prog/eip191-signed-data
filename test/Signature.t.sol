// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
import {PersonalVerifier} from "../src/PersonalVerifier.sol";
interface SignVm {
    function addr(uint256) external returns (address);
    function sign(uint256, bytes32) external returns (uint8,bytes32,bytes32);
}
contract SignatureTest {
    SignVm constant vm = SignVm(address(uint160(uint256(keccak256("hevm cheat code")))));
    // A fixed dummy signing key used only inside the local test.
    uint256 constant TEST_KEY = 12345;
    function testSignature() public {
        PersonalVerifier verifier = new PersonalVerifier();
        bytes32 message = keccak256("Bootcamp attendance");
        (uint8 v, bytes32 r, bytes32 s) = vm.sign(TEST_KEY, verifier.digest(message));
        require(verifier.recover(message, abi.encodePacked(r,s,v)) == vm.addr(TEST_KEY));
    }
}
