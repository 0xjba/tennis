# TENNIS


This repository contains code for minting and managing `.ten` domains on the TEN network. 

It supports:
- Registering `.ten` domains on TEN natively
- Managing the name with a public resolver, allowing an owner or operator to set address records, text records, dns records, etc.
- ERC721 domain tokens

### OVERVIEW

Tennis is a core onchain building block that enables anyone to establish their identity on TEN by registering human-readable `.ten` domain names for their address(es). It is a fully onchain solution which leverages ENS infrastructure deployed on TEN.

### CONTRACT ADDRESSES

Contract addresses will be updated after deployment to TEN network.

> **Note:** L1 resolver components are included in the codebase for future cross-chain resolution functionality but are not part of the initial deployment.

## Functional Diagram

The system architecture can be functionally organized into two categories:
1. An ENS-like registry/registrar/resolver system deployed on TEN enabling `.ten` domains to be registered and managed.
2. An L1 resolver (kept in codebase for future use) enabling cross-chain resolution for the `.ten` TLD from Ethereum L1.

> **Note:** L1 resolver components are included in the codebase for future cross-chain resolution but are excluded from the initial deployment. 

### ARCHITECTURE

The core functionality of Tennis should look familiar to anyone that's looked under the hood at the [ENS contracts](https://github.com/ensdomains/ens-contracts/tree/staging). We implement a slimmed down fork of the ENS contracts adapted for the TEN network.

| Contract | Role | ENS Implementation | Tennis Implementation |
| -------- | ----- | ------------------ | --------------------- | 
| [Registry](https://docs.ens.domains/registry/ens) | Stores records of domains in a flat structure | [ENSRegistry.sol](https://github.com/ensdomains/ens-contracts/blob/staging/contracts/registry/ENSRegistry.sol) | [Registry.sol](src/L2/Registry.sol) |
| [TLDRegistrar](https://docs.ens.domains/registry/eth) | Tokenizes names, manages ownership and stores expiry | [BaseRegistrarImplementation.sol](https://github.com/ensdomains/ens-contracts/blob/staging/contracts/ethregistrar/BaseRegistrarImplementation.sol) | [TLDRegistrar.sol](src/L2/TLDRegistrar.sol) | 
| [ReverseRegistrar](https://docs.ens.domains/registry/reverse) | Manages the reverse lookup to allow the setting of "primary" names for an address | [ReverseRegistrar.sol](https://github.com/ensdomains/ens-contracts/blob/staging/contracts/reverseRegistrar/ReverseRegistrar.sol) | [ReverseRegistrar.sol](src/L2/ReverseRegistrar.sol) |
| [L1 Resolver](https://docs.ens.domains/resolvers/ccip-read) | Enables cross-chain, wildcard resolution from L1 (for future use) | [OffchainResolver.sol](https://github.com/ensdomains/offchain-resolver/blob/main/packages/contracts/contracts/OffchainResolver.sol) | [L1Resolver.sol](src/L1/L1Resolver.sol) | 
| [L2 Resolver](https://docs.ens.domains/resolvers/public) | A standard public resolver for storing records associated with namespaces | [PublicResolver.sol](https://github.com/ensdomains/ens-contracts/blob/staging/contracts/resolvers/PublicResolver.sol) | [L2Resolver.sol](src/L2/L2Resolver.sol) | 
| Registrar Controller | A permissioned contract which manages registration payment | [ETHRegistrarController.sol](https://github.com/ensdomains/ens-contracts/blob/staging/contracts/ethregistrar/ETHRegistrarController.sol) | [RegistrarController.sol](src/L2/RegistrarController.sol) |
| Stable Price Oracle | The source of pricing based on name length and duration of registration | [StablePriceOracle.sol](https://github.com/ensdomains/ens-contracts/blob/staging/contracts/ethregistrar/StablePriceOracle.sol) | [StablePriceOracle.sol](src/L2/StablePriceOracle.sol) |
| Exponential Premium Oracle | A Dutch auction pricing mechanism for fairly pricing names after expiry | [ExponentialPremiumPricingOracle.sol](https://github.com/ensdomains/ens-contracts/blob/staging/contracts/ethregistrar/ExponentialPremiumPriceOracle.sol) | [ExponentialPremiumPriceOracle.sol](src/L2/ExponentialPremiumPriceOracle.sol) | 

## Usage

### Build

```shell
$ forge build
```

### Test

```shell
$ forge test
```

### Format

```shell
$ forge fmt
```

### Gas Snapshots

```shell
$ forge snapshot
```

### Help

```shell
$ forge --help
$ anvil --help
$ cast --help
```
