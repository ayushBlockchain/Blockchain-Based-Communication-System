// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract Chat {
    uint256 public messageCount;

    struct Message {
        uint256 id;
        address sender;
        uint256 timestamp;
        string conversationId;
        string contentPointer;
    }

    mapping(string => uint256[]) private conversationMessages;
    mapping(uint256 => Message) private messages;

    event MessageSent(
        uint256 indexed id,
        string indexed conversationId,
        address indexed sender,
        uint256 timestamp,
        string contentPointer
    );

    function sendMessage(string calldata conversationId, string calldata contentPointer) external {
        require(bytes(conversationId).length > 0, "conversationId required");
        require(bytes(contentPointer).length > 0, "contentPointer required");

        messageCount++;
        uint256 id = messageCount;

        messages[id] = Message(id, msg.sender, block.timestamp, conversationId, contentPointer);
        conversationMessages[conversationId].push(id);

        emit MessageSent(id, conversationId, msg.sender, block.timestamp, contentPointer);
    }

    function getMessage(uint256 id) external view returns (Message memory) {
        require(id > 0 && id <= messageCount, "Invalid id");
        return messages[id];
    }

    function getMessageIdsByConversation(string calldata conversationId) external view returns (uint256[] memory) {
        return conversationMessages[conversationId];
    }
}
