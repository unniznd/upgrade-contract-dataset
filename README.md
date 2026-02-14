# Smart-Contract Upgrade Verification Dataset

A synthetic dataset of 30 Solidity smart-contract upgrade pairs, each labeled with an upgrade-safety category and accompanied by a structured witness describing the observed behavior.

## Purpose

This dataset is designed for evaluating and benchmarking tools that verify the safety of proxy-based smart-contract upgrades. Each sample provides a v1/v2 contract pair that either demonstrates a specific class of upgrade vulnerability or represents a safe upgrade.

## Dataset Structure

```
.
├── dataset.csv                 # Index file referencing all 30 samples
└── data/
    ├── S001/
    │   ├── v1.sol              # Version 1 contract
    │   ├── v2.sol              # Version 2 contract
    │   └── witness.json        # Structured finding
    ├── S002/
    │   └── ...
    └── S030/
        └── ...
```

## Labels

The dataset contains 6 categories with 5 samples each:

| Label | Samples | Description |
|---|---|---|
| Storage Layout Compatibility | S001–S005 | Slot reordering, variable insertion between existing fields, type widening that breaks packed layout, and field swaps that silently corrupt state. |
| Function Selector Uniqueness | S006–S010 | New functions whose 4-byte selectors collide with existing implementation or proxy-admin selectors, causing ambiguous dispatch. |
| Initialization Uniqueness | S011–S015 | Missing or absent initialization guards on v2 initializers, duplicate initializer overloads, and unprotected configuration functions. |
| Delegatecall Integrity | S016–S020 | Removed access control on delegatecall, user-controlled delegatecall targets, fallback routing to msg.sender, and unguarded migration functions. |
| Access Control Monotonicity | S021–S025 | Removed modifiers, expanded permission sets, dropped parameter constraints, and eliminated whitelist checks. |
| Safe upgrade | S026–S030 | Correct append-only storage extension, preserved access control, and addition of side-effect-free view functions. |

## CSV Schema

The `dataset.csv` file uses the following schema:

```
id,v1_path,v2_path,witness_path,label
```

All paths are relative to the repository root.

## Witness Format

Each `witness.json` conforms to the following structure:

```json
{
  "contract": "ContractName",
  "message": "Human-readable description of the finding.",
  "slot": "0",
  "previousType": "uint256",
  "newType": "address",
  "severity": "Critical"
}
```

### Fields

| Field | Type | Required | Description |
|---|---|---|---|
| `contract` | string | yes | Name of the v2 contract under analysis. |
| `message` | string | yes | Human-readable description of the finding. |
| `slot` | string | no | Storage slot affected (present for storage layout issues). |
| `offset` | integer | no | Byte offset within a packed slot, if applicable. |
| `previousType` | string | no | Solidity type in v1 at the affected slot. |
| `newType` | string | no | Solidity type in v2 at the affected slot. |
| `severity` | string | yes | One of: `Low`, `Medium`, `High`, `Critical`. |

Optional fields are omitted when not applicable (e.g., access control findings omit `slot`/`previousType`/`newType`).

### Examples

**Storage layout violation** (S001):
```json
{
  "contract": "TokenV2",
  "message": "Storage slot 0 changed from uint256 (totalSupply) to address (owner); existing totalSupply data will be misinterpreted.",
  "slot": "0",
  "previousType": "uint256",
  "newType": "address",
  "severity": "Critical"
}
```

**Initialization guard missing** (S011):
```json
{
  "contract": "TreasuryV2",
  "message": "Function 'initializeV2' lacks an initialization guard; it can be called repeatedly to overwrite the guardian address.",
  "severity": "Critical"
}
```

**Safe upgrade** (S026):
```json
{
  "contract": "CounterV2",
  "message": "Upgrade is safe: storage layout preserved, new variable appended at end, access control unchanged.",
  "severity": "Low"
}
```

## Solidity Contracts

All contracts target `pragma solidity ^0.8.20`. They are minimal and self-contained — no external imports or dependencies are required. Each v1/v2 pair is designed to clearly demonstrate the upgrade scenario described by its label and witness.

## Severity Distribution

| Severity | Count | Typical labels |
|---|---|---|
| Critical | 15 | Storage Layout, Function Selector, Initialization, Delegatecall, Access Control |
| High | 8 | Storage Layout, Function Selector, Delegatecall, Access Control |
| Medium | 2 | Initialization, Access Control |
| Low | 5 | Safe upgrade |
