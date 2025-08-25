# Wedding Insurance & Event Protection System

A comprehensive blockchain-based wedding insurance and event protection platform built with Clarity smart contracts on the Stacks blockchain.

## Overview

This system provides complete coverage for wedding events through five interconnected smart contracts that handle vendor management, weather monitoring, cancellation processing, liability coverage, and photography protection.

## System Architecture

### Core Contracts

1. **Vendor Management Contract** (`vendor-management.clar`)
    - Vendor registration and verification
    - Contract creation and management
    - Performance tracking and ratings
    - Payment escrow functionality

2. **Weather Monitoring Contract** (`weather-monitoring.clar`)
    - Weather condition tracking
    - Force majeure event detection
    - Automated claim triggers
    - Risk assessment calculations

3. **Cancellation Processing Contract** (`cancellation-processing.clar`)
    - Cancellation request handling
    - Refund calculation and processing
    - Timeline-based penalty assessment
    - Multi-party approval workflows

4. **Liability Coverage Contract** (`liability-coverage.clar`)
    - Venue liability management
    - Vendor insurance verification
    - Claim processing and payouts
    - Coverage limit enforcement

5. **Photography Protection Contract** (`photography-protection.clar`)
    - Equipment insurance coverage
    - Digital asset protection
    - Delivery guarantee enforcement
    - Quality assurance mechanisms

## Key Features

- **Decentralized Insurance**: Blockchain-based coverage with transparent claim processing
- **Automated Payouts**: Smart contract-triggered refunds and compensation
- **Vendor Verification**: Comprehensive vendor screening and rating system
- **Weather Integration**: Real-time weather monitoring for outdoor events
- **Multi-Party Protection**: Coverage for couples, vendors, and venues
- **Transparent Processes**: All transactions and decisions recorded on-chain

## Data Structures

### Event Registration
- Event ID, date, venue, budget
- Couple information and contact details
- Vendor assignments and contracts
- Coverage types and limits

### Vendor Profiles
- Verification status and credentials
- Service categories and specializations
- Performance history and ratings
- Insurance and bonding information

### Claims Processing
- Claim types and severity levels
- Evidence submission and verification
- Approval workflows and timelines
- Payout calculations and distributions

## Usage Flow

1. **Event Registration**: Couples register their wedding event with basic details
2. **Vendor Selection**: Choose and verify vendors through the platform
3. **Coverage Setup**: Configure insurance coverage types and limits
4. **Monitoring**: System continuously monitors weather and vendor performance
5. **Claim Processing**: Automated or manual claim submission and processing
6. **Resolution**: Payouts, refunds, or alternative arrangements

## Security Features

- Multi-signature requirements for high-value transactions
- Time-locked contracts for cancellation periods
- Reputation-based vendor scoring
- Fraud detection and prevention mechanisms
- Transparent audit trails for all operations

## Testing

The system includes comprehensive test coverage using Vitest:
- Unit tests for each contract function
- Integration tests for cross-contract workflows
- Edge case testing for error conditions
- Performance testing for gas optimization

## Deployment

Configure your environment:
1. Install Clarinet CLI
2. Configure `Clarinet.toml` with contract settings
3. Deploy contracts in dependency order
4. Initialize system parameters and admin accounts

## Contributing

Please read PR-DETAILS.md for contribution guidelines and development standards.
