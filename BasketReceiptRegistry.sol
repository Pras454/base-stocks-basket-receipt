// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title BasketReceiptRegistry
/// @notice Anchors hashes of off-chain agent rebalance plans on Base.
///         Stores no funds, executes no trades, holds no user assets.
///         A receipt proves what the agent saw and proposed — before any
///         signature is ever requested from the user.
contract BasketReceiptRegistry {
    struct Receipt {
        address agent;
        bytes32 planHash;
        uint64 anchoredAt;
        bool marketWasOpen;
    }

    Receipt[] public receipts;
    mapping(bytes32 => uint256) public receiptIdOf; // planHash -> id + 1

    event ReceiptAnchored(uint256 indexed id, address indexed agent, bytes32 planHash, bool marketWasOpen);

    function anchor(bytes32 planHash, bool marketWasOpen) external returns (uint256 id) {
        require(planHash != bytes32(0), "empty hash");
        require(receiptIdOf[planHash] == 0, "already anchored");
        id = receipts.length;
        receipts.push(Receipt(msg.sender, planHash, uint64(block.timestamp), marketWasOpen));
        receiptIdOf[planHash] = id + 1;
        emit ReceiptAnchored(id, msg.sender, planHash, marketWasOpen);
    }

    function verify(bytes32 planHash) external view returns (bool exists, uint256 id) {
        uint256 v = receiptIdOf[planHash];
        return (v != 0, v == 0 ? 0 : v - 1);
    }

    function count() external view returns (uint256) {
        return receipts.length;
    }
}
