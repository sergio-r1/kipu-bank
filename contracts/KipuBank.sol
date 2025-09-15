// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;


contract KipuBank {
    
    // Errors
    error DepositExceedsBankCap(uint256 attempted, uint256 remainingCap);
    error WithdrawalExceedsLimit(uint256 requested, uint256 limit);
    error InsufficientBalance(uint256 requested, uint256 available);

    // Events
    event Deposited(address indexed user, uint256 amount);
    event Withdrawn(address indexed user, uint256 amount);

    // Immutable & Constant Variables
    uint256 public immutable withdrawalLimit;
    uint256 public immutable bankCap;

    // Storage Variables
    uint256 public totalDeposits;
    
    mapping(address => uint256) private balances;
    
    uint256 public depositCount;
    uint256 public withdrawalCount;

    // Constructor
    constructor(uint256 _withdrawalLimit, uint256 _bankCap) {
        withdrawalLimit = _withdrawalLimit;
        bankCap = _bankCap;
    }

    // Modifiers
    modifier withinBankCap(uint256 amount) {
        if (totalDeposits + amount > bankCap) {
            revert DepositExceedsBankCap(amount, bankCap - totalDeposits);
        }
        _;
    }

    // External Functions
    function deposit() external payable withinBankCap(msg.value) {
        balances[msg.sender] += msg.value;
        totalDeposits += msg.value;
        depositCount++;

        emit Deposited(msg.sender, msg.value);
    }

    function withdraw(uint256 amount) external {
        if (amount > withdrawalLimit) {
            revert WithdrawalExceedsLimit(amount, withdrawalLimit);
        }
        if (amount > balances[msg.sender]) {
            revert InsufficientBalance(amount, balances[msg.sender]);
        }

        // Checks passed - update state before transferring
        balances[msg.sender] -= amount;
        totalDeposits -= amount;
        withdrawalCount++;

        // Interaction (safe transfer)
        _safeTransfer(payable(msg.sender), amount);

        emit Withdrawn(msg.sender, amount);
    }

    function getMyBalance() external view returns (uint256) {
        return balances[msg.sender];
    }

    // Private Functions
    function _safeTransfer(address payable recipient, uint256 amount) private {
        (bool success, ) = recipient.call{value: amount}("");
        require(success, "Transfer failed");
    }
}
