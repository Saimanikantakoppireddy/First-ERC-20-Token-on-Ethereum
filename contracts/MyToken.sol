// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// -------------------------------------------------------------
// Simple ERC-20 Token Implementation for Learning Purposes
// -------------------------------------------------------------
contract MyToken {
    // ---------------------------------------------------------
    // Token Metadata
    // ---------------------------------------------------------
    string public name = "MyToken";      // Token Name
    string public symbol = "MTK";        // Token Symbol
    uint8 public decimals = 18;          // Standard decimals
    uint256 public totalSupply;          // Total supply of tokens

    // ---------------------------------------------------------
    // Balances and Allowances
    // ---------------------------------------------------------
    // address => balance
    mapping(address => uint256) public balanceOf;

    // owner => (spender => amount)
    mapping(address => mapping(address => uint256)) public allowance;

    // ---------------------------------------------------------
    // Events (Required by ERC-20 Standard)
    // ---------------------------------------------------------
    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);

    // ---------------------------------------------------------
    // Constructor - Mints Total Supply to Deployer
    // ---------------------------------------------------------
    constructor(uint256 _totalSupply) {
        totalSupply = _totalSupply;

        // Assign all tokens to the contract creator
        balanceOf[msg.sender] = _totalSupply;

        // Emit a transfer event from zero address (minting)
        emit Transfer(address(0), msg.sender, _totalSupply);
    }

    // ---------------------------------------------------------
    // Transfer tokens to another address
    // ---------------------------------------------------------
    function transfer(address _to, uint256 _value) public returns (bool success) {
        require(_to != address(0), "Cannot transfer to zero address");
        require(balanceOf[msg.sender] >= _value, "Insufficient balance");

        // Update balances
        balanceOf[msg.sender] -= _value;
        balanceOf[_to] += _value;

        // Emit event
        emit Transfer(msg.sender, _to, _value);

        return true;
    }

    // ---------------------------------------------------------
    // Approve a spender to spend tokens on your behalf
    // ---------------------------------------------------------
    function approve(address _spender, uint256 _value) public returns (bool success) {
        require(_spender != address(0), "Cannot approve zero address");

        allowance[msg.sender][_spender] = _value;

        // Emit event
        emit Approval(msg.sender, _spender, _value);

        return true;
    }

    // ---------------------------------------------------------
    // Transfer tokens using allowance mechanism
    // ---------------------------------------------------------
    function transferFrom(address _from, address _to, uint256 _value)
        public
        returns (bool success)
    {
        require(_to != address(0), "Cannot transfer to zero address");
        require(balanceOf[_from] >= _value, "Insufficient balance");
        require(allowance[_from][msg.sender] >= _value, "Insufficient allowance");

        // Update balances & allowances
        balanceOf[_from] -= _value;
        balanceOf[_to] += _value;
        allowance[_from][msg.sender] -= _value;

        // Emit event
        emit Transfer(_from, _to, _value);

        return true;
    }

    // ---------------------------------------------------------
    // Optional Helper Functions
    // ---------------------------------------------------------
    function getTotalSupply() public view returns (uint256) {
        return totalSupply;
    }

    function getTokenInfo()
        public
        view
        returns (string memory, string memory, uint8, uint256)
    {
        return (name, symbol, decimals, totalSupply);
    }
}