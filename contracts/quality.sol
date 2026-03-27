// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract QualityContract {

    address public owner;

    constructor() {
        owner = msg.sender;
    }

    // Structure to store item quality details
    struct Item {
        uint256 id;
        string name;
        string description;
        bool isApproved;
        address inspector;
    }

    mapping(uint256 => Item) public items;
    uint256 public itemCount;

    // Events
    event ItemAdded(uint256 id, string name);
    event ItemInspected(uint256 id, bool status, address inspector);

    // Modifier for owner
    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner allowed");
        _;
    }

    // Add new item
    function addItem(string memory _name, string memory _description) public onlyOwner {
        itemCount++;
        items[itemCount] = Item(itemCount, _name, _description, false, address(0));
        emit ItemAdded(itemCount, _name);
    }

    // Inspect and approve/reject item
    function inspectItem(uint256 _id, bool _status) public {
        require(_id > 0 && _id <= itemCount, "Invalid ID");

        items[_id].isApproved = _status;
        items[_id].inspector = msg.sender;

        emit ItemInspected(_id, _status, msg.sender);
    }

    // Get item details
    function getItem(uint256 _id) public view returns (
        uint256, string memory, string memory, bool, address
    ) {
        Item memory item = items[_id];
        return (
            item.id,
            item.name,
            item.description,
            item.isApproved,
            item.inspector
        );
    }
}