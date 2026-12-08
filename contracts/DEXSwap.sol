// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "@openzeppelin/contracts/security/ReentrancyGuard.sol";

/// @title Decentralized Exchange (DEX)
/// @notice AMM-based DEX using x*y=k constant product formula
contract DEXSwap is ReentrancyGuard {
    IERC20 public tokenA;
    IERC20 public tokenB;
    uint256 public reserveA;
    uint256 public reserveB;
    uint256 public totalLiquidity;
    uint256 public constant FEE = 300;
    uint256 public constant FEE_DENOMINATOR = 100000;
    mapping(address => uint256) public liquidity;

    event LiquidityAdded(address indexed provider, uint256 amountA, uint256 amountB, uint256 lptokens);
    event LiquidityRemoved(address indexed provider, uint256 amountA, uint256 amountB, uint256 lptokens);
    event Swapped(address indexed user, address tokenIn, uint256 amountIn, address tokenOut, uint256 amountOut);

    constructor(address _tokenA, address _tokenB) {
        tokenA = IERC20(_tokenA);
        tokenB = IERC20(_tokenB);
    }

    function addLiquidity(uint256 amountA, uint256 amountB) external nonReentrant returns (uint256) {
        require(amountA > 0 && amountB > 0, "Zero amount");
        tokenA.transferFrom(msg.sender, address(this), amountA);
        tokenB.transferFrom(msg.sender, address(this), amountB);
        uint256 lpTokens;
        if (totalLiquidity == 0) { lpTokens = sqrt(amountA * amountB); }
        else { lpTokens = min((amountA * totalLiquidity) / reserveA, (amountB * totalLiquidity) / reserveB); }
        require(lpTokens > 0, "Insufficient liquidity minted");
        liquidity[msg.sender] += lpTokens;
        totalLiquidity += lpTokens;
        reserveA += amountA;
        reserveB += amountB;
        emit LiquidityAdded(msg.sender, amountA, amountB, lpTokens);
        return lpTokens;
    }

    function removeLiquidity(uint256 lpTokens) external nonReentrant returns (uint256, uint256) {
        require(liquidity[msg.sender] >= lpTokens, "Insufficient LP tokens");
        uint256 amountA = (lpTokens * reserveA) / totalLiquidity;
        uint256 amountB = (lpTokens * reserveB) / totalLiquidity;
        liquidity[msg.sender] -= lpTokens;
        totalLiquidity -= lpTokens;
        reserveA -= amountA;
        reserveB -= amountB;
        tokenA.transfer(msg.sender, amountA);
        tokenB.transfer(msg.sender, amountB);
        emit LiquidityRemoved(msg.sender, amountA, amountB, lpTokens);
        return (amountA, amountB);
    }

    function swapAforB(uint256 amountIn) external nonReentrant returns (uint256) {
        require(amountIn > 0, "Zero amount");
        tokenA.transferFrom(msg.sender, address(this), amountIn);
        uint256 amountInWithFee = (amountIn * (FEE_DENOMINATOR - FEE)) / FEE_DENOMINATOR;
        uint256 amountOut = (amountInWithFee * reserveB) / (reserveA + amountInWithFee);
        require(amountOut > 0, "Insufficient output");
        tokenB.transfer(msg.sender, amountOut);
        reserveA += amountIn;
        reserveB -= amountOut;
        emit Swapped(msg.sender, address(tokenA), amountIn, address(tokenB), amountOut);
        return amountOut;
    }

    function swapBforA(uint256 amountIn) external nonReentrant returns (uint256) {
        require(amountIn > 0, "Zero amount");
        tokenB.transferFrom(msg.sender, address(this), amountIn);
        uint256 amountInWithFee = (amountIn * (FEE_DENOMINATOR - FEE)) / FEE_DENOMINATOR;
        uint256 amountOut = (amountInWithFee * reserveA) / (reserveB + amountInWithFee);
        require(amountOut > 0, "Insufficient output");
        tokenA.transfer(msg.sender, amountOut);
        reserveB += amountIn;
        reserveA -= amountOut;
        emit Swapped(msg.sender, address(tokenB), amountIn, address(tokenA), amountOut);
        return amountOut;
    }

    function getAmountOut(uint256 amountIn, uint256 reserveIn, uint256 reserveOut) public pure returns (uint256) {
        uint256 amountInWithFee = (amountIn * (FEE_DENOMINATOR - FEE)) / FEE_DENOMINATOR;
        return (amountInWithFee * reserveOut) / (reserveIn + amountInWithFee);
    }

    function sqrt(uint256 y) internal pure returns (uint256 z) {
        if (y > 3) { z = y; uint256 x = y / 2 + 1; while (x < z) { z = x; x = (y / x + x) / 2; } }
        else if (y != 0) { z = 1; }
    }

    function min(uint256 a, uint256 b) internal pure returns (uint256) { return a < b ? a : b; }
}
