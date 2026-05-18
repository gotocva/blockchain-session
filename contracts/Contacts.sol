// SPDX-License-Identifier: MIT
pragma solidity ^0.8.35;

/**
 * @title MyContact
 * @notice Stores a name string and emits an event whenever it changes.
 */
contract MyContact {
    // ─── State ────────────────────────────────────────────────────────────────

    string private name;

    // ─── Events ───────────────────────────────────────────────────────────────

    /**
     * @notice Emitted when the stored name is updated.
     * @param oldName The name before the update.
     * @param newName The name after the update.
     */
    event NAME_CHANGED(string oldName, string newName);

    // ─── Constructor ──────────────────────────────────────────────────────────

    constructor(string memory _name) {
        name = _name;
    }

    // ─── Functions ────────────────────────────────────────────────────────────

    /**
     * @notice Update the stored name.
     * @param _name The new name to set.
     */
    function setName(string memory _name) public {
        string memory oldName = name;
        name = _name;
        emit NAME_CHANGED(oldName, _name);
    }

    /**
     * @notice Return the current stored name.
     */
    function getName() public view returns (string memory) {
        return name;
    }
}
