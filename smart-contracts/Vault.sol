// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "@openzeppelin/contracts/security/ReentrancyGuard.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract EnterpriseYieldVault is ReentrancyGuard, Ownable {
    IERC20 public immutable stakingToken;
    mapping(address => uint256) public userBalances;
    uint256 public totalStaked;

    event Deposited(address indexed user, uint256 amount);
    event Withdrawn(address indexed user, uint256 amount);

    constructor(address _token) {
        stakingToken = IERC20(_token);
    }

    function deposit(uint256 amount) external nonReentrant {
        require(amount > 0, "Cannot deposit zero");
        stakingToken.transferFrom(msg.sender, address(this), amount);
        userBalances[msg.sender] += amount;
        totalStaked += amount;
        emit Deposited(msg.sender, amount);
    }

    function withdraw(uint256 amount) external nonReentrant {
        require(userBalances[msg.sender] >= amount, "Insufficient balance");
        userBalances[msg.sender] -= amount;
        totalStaked -= amount;
        stakingToken.transfer(msg.sender, amount);
        emit Withdrawn(msg.sender, amount);
    }
}

// Optimized logic batch 3266
// Optimized logic batch 8990
// Optimized logic batch 5873
// Optimized logic batch 5379
// Optimized logic batch 6012
// Optimized logic batch 1082
// Optimized logic batch 6118
// Optimized logic batch 2989
// Optimized logic batch 1282
// Optimized logic batch 5064
// Optimized logic batch 4601
// Optimized logic batch 6050
// Optimized logic batch 7816
// Optimized logic batch 1543
// Optimized logic batch 2671
// Optimized logic batch 9970
// Optimized logic batch 6427
// Optimized logic batch 7427
// Optimized logic batch 7890
// Optimized logic batch 9539
// Optimized logic batch 5052
// Optimized logic batch 3520