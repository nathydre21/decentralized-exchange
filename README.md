# Decentralized Exchange (DEX)

> An automated market maker (AMM) based DEX for swapping ERC-20 tokens with liquidity pools.

## Overview

**Decentralized Exchange (DEX)** is a Web3 decentralized application built on Ethereum-compatible blockchains. This project leverages smart contracts to provide trustless, transparent, and decentralized functionality.

## Features

- AMM with x*y=k formula
- Liquidity provider rewards
- Slippage protection
- Multi-pool routing

## Architecture

```
decentralized-exchange/
├── contracts/           # Solidity smart contracts
│   └── DEXSwap.sol
├── frontend/            # Web3 frontend (HTML/JS)
│   └── index.html
├── scripts/             # Deployment & interaction scripts
│   └── deploy.js
├── test/                # Smart contract tests
│   └── DEXSwap.test.js
├── .gitignore
├── hardhat.config.js
├── package.json
└── README.md
```

## Tech Stack

| Layer | Technology |
|-------|-----------|
| Smart Contracts | Solidity ^0.8.20 |
| Development Framework | Hardhat |
| Frontend | HTML5, Ethers.js, Web3.js |
| Testing | Chai, Mocha |
| Network | Ethereum / EVM-compatible |

## Installation

```bash
git clone https://github.com/nathydre21/decentralized-exchange.git
cd decentralized-exchange
npm install
npx hardhat compile
npx hardhat test
```

## Smart Contract

The core contract `DEXSwap` is located in `contracts/DEXSwap.sol`.

## Deployment

```bash
npx hardhat run scripts/deploy.js --network localhost
npx hardhat run scripts/deploy.js --network goerli
```

## License

MIT License

## Links

- **Organization:** [nathydre21](https://github.com/nathydre21)
- **Repository:** [decentralized-exchange](https://github.com/nathydre21/decentralized-exchange)

---

Built for the decentralized future.
