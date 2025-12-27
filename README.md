# Authorization-Governed Vault System

## Overview
This project implements a secure vault that allows ETH withdrawals only when an
off-chain authorization is validated on-chain.

## Architecture
- AuthorizationManager: validates and consumes authorizations
- SecureVault: holds funds and executes withdrawals

## How to Run
```bash
docker-compose up --build