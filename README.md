# Pharmaceutical Cost Transparency Smart Contract

A Move smart contract built on the Aptos blockchain that enables pharmaceutical companies to publish drug pricing information transparently, allowing public access to medication costs.

## 📋 Overview

This smart contract addresses the critical issue of pharmaceutical pricing transparency by providing a decentralized platform where:
- Pharmaceutical companies can publish and update drug prices
- Anyone can query drug pricing information from any registered company
- All pricing data is stored immutably on the blockchain
  ## Contract address
  **Devnet "0x41a6423217111f078669ddb9176caa7f9ac25ec8b4c48561159021712b815e43"**

  
  <img width="1712" height="780" alt="Transaction ss Aptos" src="https://github.com/user-attachments/assets/6aad0795-dbf6-4496-8f37-1d85a6387aea" />

  
## 🚀 Features

- **Transparent Pricing**: Public access to drug pricing information
- **Company Registry**: Each pharmaceutical company maintains their own pricing registry
- **Price Updates**: Companies can update drug prices as needed
- **Efficient Storage**: Uses Aptos Table for optimized key-value storage
- **Error Handling**: Proper validation for prices and drug existence

## 📁 Contract Structure

### Main Components

- **DrugPricing Struct**: Stores drug prices and total drug count for each company
- **initialize_pricing_registry()**: Sets up a pricing registry for a pharmaceutical company
- **publish_drug_price()**: Allows companies to add or update drug prices
- **get_drug_price()**: Enables public queries for drug prices

### Error Codes

- `E_DRUG_NOT_FOUND (1)`: Queried drug not found in the registry
- `E_INVALID_PRICE (2)`: Invalid price provided (must be > 0)

## 🛠️ Usage

### 1. Initialize Pricing Registry

```move
// Pharmaceutical company initializes their pricing system
initialize_pricing_registry(pharma_company_signer);
```

### 2. Publish Drug Prices

```move
// Add or update a drug price (price in cents)
publish_drug_price(
    pharma_company_signer,
    b"Aspirin",
    1250  // $12.50 in cents
);
```

### 3. Query Drug Prices

```move
// Get the price of a specific drug from a company
let price = get_drug_price(
    company_address,
    b"Aspirin"
);
```

## 🔧 Prerequisites

- Aptos CLI installed
- Move compiler
- Aptos testnet/mainnet account with sufficient gas

## 📦 Deployment

1. Clone this repository:
```bash
git clone <repository-url>
cd pharmaceutical-cost-transparency
```

2. Compile the contract:
```bash
aptos move compile
```

3. Deploy to testnet:
```bash
aptos move publish --profile testnet
```

## 🧪 Testing

Run the contract tests:
```bash
aptos move test
```

## 📊 Data Format

- **Drug Names**: Stored as `String` type
- **Prices**: Stored as `u64` in cents (e.g., $12.50 = 1250 cents)
- **Company Address**: Standard Aptos address format

## 🌟 Benefits

- **Transparency**: Public access to pharmaceutical pricing
- **Immutability**: Pricing history stored on blockchain
- **Decentralization**: No single point of control
- **Cost Efficiency**: Optimized storage using Aptos Tables
- **Real-time Updates**: Companies can update prices instantly





---

**Disclaimer**: This smart contract is for educational and transparency purposes. Always consult with legal and regulatory experts before deploying in production environments.
