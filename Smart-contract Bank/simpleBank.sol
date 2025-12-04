// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract SimpleBank {

    // Mapping to store balances of each customer
    mapping(address => uint) private balances;

    // Event (optional, useful for Remix logs)
    event Deposit(address account, uint amount);
    event Withdraw(address account, uint amount);

    // Deposit money into your account
    function deposit() public payable {
        require(msg.value > 0, "Amount must be greater than 0");
        balances[msg.sender] += msg.value;

        emit Deposit(msg.sender, msg.value);
    }

    // Withdraw money from your account
    function withdraw(uint amount) public {
        require(amount > 0, "Amount must be greater than 0");
        require(balances[msg.sender] >= amount, "Insufficient balance");

        balances[msg.sender] -= amount;
        payable(msg.sender).transfer(amount);

        emit Withdraw(msg.sender, amount);
    }

    // Check your balance
    function getBalance() public view returns (uint) {
        return balances[msg.sender];
    }
}
