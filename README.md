# TrustGate

TrustGate is a decentralized crowdfunding platform implemented via a smart contract (`TrustFund.sol`). It allows users to create fundraising campaigns with a set goal and deadline. The platform ensures trust and transparency by utilizing a milestone-based payout system, where funds are released in predefined phases upon successful proof and review, reducing the risk of fraud or mismanagement.

## Features

- **Campaign Creation**: Users can create campaigns with detailed stories, contact information, goals, and deadlines.
- **Donation System**: Supporters can donate Ether to campaigns easily during the active fundraising phase.
- **Milestone-Based Payouts**: Raised funds are distributed in 4 equal milestones (25% each) ensuring that the campaign creators meet their obligations.
- **Review and Dispute Mechanisms**: Implements a review period where donors can dispute proofs submitted by campaign owners before funds are released.
- **Transparency**: All milestones, transaction history, and proofs are verifiable on the blockchain.

## Getting Started

This project is built using Hardhat.

### Prerequisites

- Node.js
- npm or yarn

### Installation

1. Install dependencies:
   ```bash
   npm install
   ```

2. Compile the smart contracts:
   ```bash
   npx hardhat compile
   ```

3. Run tests:
   ```bash
   npx hardhat test
   ```

## Contract Details

The main contract `TrustFund` tracks:
- Campaign basic info (Owner, Title, Story, Goal, etc.)
- Milestone status (Payout percentage, proofs, disputes, paid status)
- Individual donor contributions

Written in Solidity `^0.8.20`.
