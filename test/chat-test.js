const { expect } = require("chai");
const { ethers } = require("hardhat");

describe("Chat", function () {
  let Chat, chat, owner, user1;

  beforeEach(async () => {
    [owner, user1] = await ethers.getSigners();
    Chat = await ethers.getContractFactory("Chat");
    chat = await Chat.deploy();
    await chat.deployed();
  });

  it("should send and retrieve a message successfully", async function () {
    const convId = "conversation1";
    const pointer = "ipfs://QmExampleCID";

    await chat.connect(user1).sendMessage(convId, pointer);

    const ids = await chat.getMessageIdsByConversation(convId);
    expect(ids.length).to.equal(1);

    const msg = await chat.getMessage(ids[0]);
    expect(msg.sender).to.equal(user1.address);
    expect(msg.contentPointer).to.equal(pointer);
  });
});
