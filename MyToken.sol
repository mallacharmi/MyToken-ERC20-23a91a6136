// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/// @title MyToken - Minimal ERC-20 implementation for learning
/// @notice Implements basic ERC-20 features: metadata, totalSupply, balance tracking, transfer, approve, transferFrom, and events
contract MyToken {

    // -----------------------------
    // 1. Token Metadata
    // -----------------------------
    string public name = "MyToken";
    string public symbol = "MTK";
    uint8 public decimals = 18;

    // -----------------------------
    // 2. Total Supply
    // -----------------------------
    uint256 public totalSupply;

    // -----------------------------
    // 3. Balance Mapping
    // -----------------------------
    mapping(address => uint256) public balanceOf;

    // -----------------------------
    // 4. Allowance Mapping (owner -> spender -> amount)
    // -----------------------------
    mapping(address => mapping(address => uint256)) public allowance;

    // -----------------------------
    // 5. Events
    // -----------------------------
    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);

    // -----------------------------
    // 6. Constructor
    // -----------------------------
    /// @dev Constructor mints `_totalSupply` (in token base units) to deployer.
    /// @param _totalSupply Total supply in the smallest units (e.g., include decimals if you want 1e18 per token)
    constructor(uint256 _totalSupply) {
        totalSupply = _totalSupply;
        balanceOf[msg.sender] = _totalSupply;
        emit Transfer(address(0), msg.sender, _totalSupply); // mint event
    }

    // -----------------------------
    // 7. transfer()
    // -----------------------------
    /// @notice Transfer `_value` tokens from caller to `_to`
    function transfer(address _to, uint256 _value) public returns (bool success) {
        require(_to != address(0), "Cannot transfer to zero address");
        require(balanceOf[msg.sender] >= _value, "Insufficient balance");

        balanceOf[msg.sender] -= _value;
        balanceOf[_to] += _value;

        emit Transfer(msg.sender, _to, _value);
        return true;
    }

    // -----------------------------
    // 8. approve()
    // -----------------------------
    /// @notice Approve `_spender` to spend `_value` on caller's behalf
    function approve(address _spender, uint256 _value) public returns (bool success) {
        require(_spender != address(0), "Cannot approve zero address");

        allowance[msg.sender][_spender] = _value;
        emit Approval(msg.sender, _spender, _value);
        return true;
    }

    // -----------------------------
    // 9. transferFrom()
    // -----------------------------
    /// @notice Transfer `_value` tokens from `_from` to `_to` using allowance mechanism
    function transferFrom(address _from, address _to, uint256 _value) public returns (bool success) {
        require(_to != address(0), "Cannot transfer to zero address");
        require(_from != address(0), "Cannot transfer from zero address");
        require(balanceOf[_from] >= _value, "Insufficient balance");
        require(allowance[_from][msg.sender] >= _value, "Insufficient allowance");

        // Checks-effects (update balances and allowances)
        balanceOf[_from] -= _value;
        balanceOf[_to] += _value;
        allowance[_from][msg.sender] -= _value;

        emit Transfer(_from, _to, _value);
        return true;
    }

    // -----------------------------
    // 10. Helper Functions
    // -----------------------------
    /// @notice Returns total supply (explicit helper)
    function getTotalSupply() public view returns (uint256) {
        return totalSupply;
    }

    /// @notice Returns name, symbol, decimals, totalSupply in one call
    function getTokenInfo() public view returns (
        string memory,
        string memory,
        uint8,
        uint256
    ) {
        return (name, symbol, decimals, totalSupply);
    }
}
