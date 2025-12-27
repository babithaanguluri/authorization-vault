// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract AuthorizationManager {
    mapping(bytes32 => bool) public used;

    address public signer;

    constructor(address _signer) {
        signer = _signer;
    }

    function verifyAuthorization(
        address vault,
        address recipient,
        uint256 amount,
        uint256 chainId,
        bytes32 nonce,
        bytes calldata signature
    ) external returns (bool) {
        bytes32 authHash = keccak256(
            abi.encodePacked(vault, recipient, amount, chainId, nonce)
        );

        require(!used[authHash], "Authorization already used");

        bytes32 ethHash = keccak256(
            abi.encodePacked("\x19Ethereum Signed Message:\n32", authHash)
        );

        (bytes32 r, bytes32 s, uint8 v) = split(signature);
        address recovered = ecrecover(ethHash, v, r, s);

        require(recovered == signer, "Invalid signature");

        used[authHash] = true;
        return true;
    }

    function split(bytes memory sig)
        internal
        pure
        returns (bytes32 r, bytes32 s, uint8 v)
    {
        assembly {
            r := mload(add(sig, 32))
            s := mload(add(sig, 64))
            v := byte(0, mload(add(sig, 96)))
        }
    }
}