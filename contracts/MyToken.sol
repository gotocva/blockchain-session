// SPDX-License-Identifier: MIT
pragma solidity ^0.8.35;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Burnable.sol";
import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Pausable.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

/**
 * @title MyToken
 * @notice A simple ERC-20 token with mint, burn, and pause capabilities.
 * @dev Built on OpenZeppelin v5. Owner can mint; holders can burn their own tokens.
 */
contract MyToken is ERC20, ERC20Burnable, ERC20Pausable, Ownable {
    // ─── Constants ────────────────────────────────────────────────────────────

    /// @notice Hard cap on total supply (100 million tokens).
    uint256 public constant MAX_SUPPLY = 100_000_000 * 10 ** 18;

    // ─── Events ───────────────────────────────────────────────────────────────

    /// @notice Emitted whenever new tokens are minted.
    event TokensMinted(address indexed to, uint256 amount);

    // ─── Constructor ──────────────────────────────────────────────────────────

    /**
     * @param initialOwner  Address that receives ownership (and initial supply).
     * @param initialSupply Tokens minted to initialOwner at deployment (in ether units).
     */
    constructor(
        address initialOwner,
        uint256 initialSupply
    ) ERC20("MyToken", "MTK") Ownable(initialOwner) {
        require(initialOwner != address(0), "MyToken: zero address owner");
        require(
            initialSupply * 10 ** decimals() <= MAX_SUPPLY,
            "MyToken: exceeds max supply"
        );

        if (initialSupply > 0) {
            _mint(initialOwner, initialSupply * 10 ** decimals());
            emit TokensMinted(initialOwner, initialSupply * 10 ** decimals());
        }
    }

    // ─── Owner Functions ──────────────────────────────────────────────────────

    /**
     * @notice Mint new tokens to `to`. Only callable by the owner.
     * @param to     Recipient address.
     * @param amount Amount in wei (smallest unit).
     */
    function mint(address to, uint256 amount) external onlyOwner {
        require(to != address(0), "MyToken: mint to zero address");
        require(totalSupply() + amount <= MAX_SUPPLY, "MyToken: cap exceeded");
        _mint(to, amount);
        emit TokensMinted(to, amount);
    }

    /**
     * @notice Pause all token transfers. Only callable by the owner.
     */
    function pause() external onlyOwner {
        _pause();
    }

    /**
     * @notice Unpause token transfers. Only callable by the owner.
     */
    function unpause() external onlyOwner {
        _unpause();
    }

    // ─── Internal Overrides ───────────────────────────────────────────────────

    /**
     * @dev Required override: ERC20 + ERC20Pausable both define _update.
     *      Pausable check runs first; if paused, all transfers revert.
     */
    function _update(
        address from,
        address to,
        uint256 value
    ) internal override(ERC20, ERC20Pausable) {
        super._update(from, to, value);
    }
    
}
