---
name: sdlc-api-contract
description: Use when defining API contracts between frontend and backend. Ensures contract-first development with frozen contracts, mock servers, and contract tests.
---

# API Contract Design

Define and freeze API contracts before implementation, enabling parallel FE/BE development.

## When to Use

- New API endpoint needed
- Existing endpoint changing (breaking change)
- FE and BE teams working in parallel
- Need to freeze contract before implementation

## Contract-First Workflow

```
1. /sdlc-api-contract design <feature>
   → Draft contract from spec

2. Review with FE + BE leads
   → Iterate until agreed

3. /sdlc-api-contract freeze <contract-id>
   → Lock contract, generate types

4. FE uses mock server
   BE implements to contract
   → Parallel development

5. /sdlc-api-contract test <contract-id>
   → Contract tests verify both sides
```

## Contract Document Structure

```
docs/sdlc/contracts/
  <FEATURE>/
    _feature-api.md        # Overview of all endpoints
    POST-wallets-transfer.md
    GET-wallets-list.md
```

## Contract Template

```markdown
# API Contract: POST /wallets/transfer

Status: Draft | Frozen | Deprecated
Version: v1.0
Frozen Date: YYYY-MM-DD
Owner: Backend Lead
Related Spec: SPEC-TRF-02

## Endpoint

```
POST /api/v1/wallets/transfer
Content-Type: application/json
Authorization: Bearer <token>
```

## Request

### Schema

```typescript
interface TransferRequest {
  sourceWalletId: string;      // UUID format
  targetWalletId: string;      // UUID format
  amount: number;              // Positive integer, cents
  currency: 'VND' | 'USD';     // ISO 4217
  description?: string;        // Max 200 chars
  idempotencyKey: string;      // Client-generated UUID
}
```

### Validation Rules

- `sourceWalletId`: must exist, belong to user, have sufficient balance
- `targetWalletId`: must exist, can be same user or different
- `amount`: > 0, <= sourceWallet.balance, <= daily limit
- `currency`: must match both wallets
- `idempotencyKey`: required for preventing double-submit

### Example (Success Case)

```json
{
  "sourceWalletId": "550e8400-e29b-41d4-a716-446655440000",
  "targetWalletId": "6ba7b810-9dad-11d1-80b4-00c04fd430c8",
  "amount": 1000000,
  "currency": "VND",
  "description": "Pay rent",
  "idempotencyKey": "7c9e6679-7425-40de-944b-e07fc1f90ae7"
}
```

## Response

### Success (200 OK)

```typescript
interface TransferResponse {
  transactionId: string;       // Server-generated
  status: 'completed' | 'pending';
  amount: number;
  fee: number;                 // Always 0 for internal transfer
  sourceBalance: number;       // New balance after transfer
  timestamp: string;           // ISO 8601
}
```

```json
{
  "transactionId": "TXN-20261104-001234",
  "status": "completed",
  "amount": 1000000,
  "fee": 0,
  "sourceBalance": 5000000,
  "timestamp": "2026-11-04T10:30:00Z"
}
```

### Error Responses

#### 400 Bad Request — Invalid Input

```json
{
  "error": {
    "code": "INVALID_AMOUNT",
    "message": "Amount must be positive",
    "field": "amount"
  }
}
```

#### 403 Forbidden — Insufficient Balance

```json
{
  "error": {
    "code": "INSUFFICIENT_BALANCE",
    "message": "Balance 500000 is less than requested 1000000",
    "currentBalance": 500000,
    "requestedAmount": 1000000
  }
}
```

#### 404 Not Found — Wallet Not Exists

```json
{
  "error": {
    "code": "WALLET_NOT_FOUND",
    "message": "Target wallet not found",
    "walletId": "6ba7b810-9dad-11d1-80b4-00c04fd430c8"
  }
}
```

#### 409 Conflict — Duplicate Request

```json
{
  "error": {
    "code": "DUPLICATE_REQUEST",
    "message": "Request with this idempotency key already processed",
    "existingTransactionId": "TXN-20261104-001200"
  }
}
```

#### 429 Too Many Requests — Rate Limit

```json
{
  "error": {
    "code": "RATE_LIMIT_EXCEEDED",
    "message": "Too many transfer requests",
    "retryAfter": 60
  }
}
```

## Error Codes Reference

| Code | HTTP Status | Meaning | Recovery |
|------|-------------|---------|----------|
| `INVALID_AMOUNT` | 400 | Amount <= 0 or non-numeric | Fix amount |
| `INSUFFICIENT_BALANCE` | 403 | Not enough balance | Top up or reduce amount |
| `WALLET_NOT_FOUND` | 404 | Wallet doesn't exist | Check wallet ID |
| `SAME_WALLET` | 400 | Source = target | Choose different wallet |
| `CURRENCY_MISMATCH` | 400 | Wallets have different currency | Convert first |
| `DUPLICATE_REQUEST` | 409 | Idempotency key reused | Use existing transaction |
| `RATE_LIMIT_EXCEEDED` | 429 | Too many requests | Wait and retry |
| `DAILY_LIMIT_EXCEEDED` | 403 | Over daily transfer limit | Try tomorrow |

## Non-Functional Requirements

- **Latency:** p99 < 500ms
- **Availability:** 99.9% uptime
- **Idempotency:** Requests with same key within 24h return same result
- **Rate Limit:** 10 requests per minute per user
- **Audit:** All transfers logged with user ID, IP, timestamp

## Mock Data for Development

### Mock Server Endpoints

```bash
# Success case
POST /mock/v1/wallets/transfer
→ 200 OK with transactionId: MOCK-001

# Insufficient balance case
POST /mock/v1/wallets/transfer
Request: { amount: 9999999 }
→ 403 Forbidden with INSUFFICIENT_BALANCE

# Wallet not found case
POST /mock/v1/wallets/transfer
Request: { targetWalletId: "invalid-id" }
→ 404 Not Found with WALLET_NOT_FOUND
```

### Mock Scenarios

| Scenario | Request | Response |
|----------|---------|----------|
| Happy path | amount: 1000000 | 200 OK |
| Invalid amount | amount: -100 | 400 INVALID_AMOUNT |
| No balance | amount: 10000000 | 403 INSUFFICIENT_BALANCE |
| Wallet not found | targetWalletId: "fake-id" | 404 WALLET_NOT_FOUND |
| Duplicate | same idempotencyKey | 409 DUPLICATE_REQUEST |

## Contract Tests

### Frontend Contract Tests

```typescript
// FE contract test: verify FE sends correct request
describe('POST /wallets/transfer - FE contract', () => {
  it('sends all required fields', () => {
    const request = buildTransferRequest({
      sourceWalletId: 'uuid1',
      targetWalletId: 'uuid2',
      amount: 1000000,
      currency: 'VND',
      idempotencyKey: 'uuid3'
    });
    
    expect(request).toMatchSchema(TransferRequestSchema);
  });
  
  it('handles 403 insufficient balance', async () => {
    mockServer.post('/wallets/transfer').reply(403, {
      error: { code: 'INSUFFICIENT_BALANCE', currentBalance: 500000 }
    });
    
    const result = await transferMoney({ amount: 1000000 });
    expect(result.error).toBe('INSUFFICIENT_BALANCE');
    expect(showErrorMessage).toHaveBeenCalledWith('Insufficient balance');
  });
});
```

### Backend Contract Tests

```typescript
// BE contract test: verify BE returns correct response
describe('POST /wallets/transfer - BE contract', () => {
  it('returns 200 with transaction ID on success', async () => {
    const response = await request(app)
      .post('/api/v1/wallets/transfer')
      .send({ sourceWalletId: 'uuid1', amount: 1000000, ... });
    
    expect(response.status).toBe(200);
    expect(response.body).toMatchSchema(TransferResponseSchema);
    expect(response.body.transactionId).toMatch(/^TXN-/);
  });
  
  it('returns 403 when balance insufficient', async () => {
    // setup: wallet with balance 500000
    const response = await request(app)
      .post('/api/v1/wallets/transfer')
      .send({ amount: 1000000, ... });
    
    expect(response.status).toBe(403);
    expect(response.body.error.code).toBe('INSUFFICIENT_BALANCE');
    expect(response.body.error.currentBalance).toBe(500000);
  });
});
```

## Versioning Strategy

### Breaking Changes

These require new version (v2):
- Remove field
- Change field type
- Change validation rule (stricter)
- Change error code

### Non-Breaking Changes

These can stay in v1:
- Add optional field
- Add new error code
- Relax validation rule
- Add documentation

### Deprecation Process

1. Announce deprecation (90 days notice)
2. Add `Deprecated: true` to contract
3. Return `Warning` header in responses
4. Remove after grace period

## Freeze Checklist

Before freezing contract:

- [ ] FE Lead reviewed and approved
- [ ] BE Lead reviewed and approved
- [ ] All error cases documented
- [ ] Mock data provided
- [ ] Contract tests written (template)
- [ ] Non-functional requirements specified
- [ ] Versioning strategy clear

After freeze:

- [ ] Generate TypeScript types (FE + BE)
- [ ] Start mock server
- [ ] FE implements against mock
- [ ] BE implements against contract tests
- [ ] Integration test when both ready

## Example: Full Feature Contracts

```markdown
# Feature: Transfer Money — API Contracts

Version: v1.0
Frozen: 2026-11-04

## Endpoints

1. `POST /wallets/transfer` — Main transfer endpoint
2. `GET /wallets/{id}` — Get wallet details (for balance check)
3. `GET /transactions/{id}` — Get transaction status (for confirmation)

## Flow

```
FE                  BE
│                   │
├─POST /wallets/transfer──►
│                   │
│◄───200 OK────────┤
│   transactionId   │
│                   │
├─GET /transactions/{id}──►
│                   │
│◄───200 OK────────┤
│   status:completed│
```

## Shared Types

```typescript
type Currency = 'VND' | 'USD';
type WalletId = string; // UUID v4
type TransactionId = string; // TXN-YYYYMMDD-nnnnnn
```

## Change History

- v1.0 (2026-11-04): Initial version
```

## Integration with Other Skills

1. **During `/sdlc-page-spec`:**
   - Spec §7 Data contract references this API contract
   - Link: `See [POST /wallets/transfer](../contracts/POST-wallets-transfer.md)`

2. **During `/sdlc-break-tasks`:**
   - FE task: implement against mock server
   - BE task: implement against contract tests
   - Both tasks reference frozen contract

3. **During `/sdlc-verify`:**
   - Run contract tests (both FE + BE)
   - Verify FE sends correct request format
   - Verify BE returns correct response format

## Tools

### Generate TypeScript Types

```bash
# From contract markdown, generate:
# - types/contracts/TransferRequest.ts
# - types/contracts/TransferResponse.ts

npm run generate-contract-types
```

### Mock Server

```bash
# Start mock server on port 3001
npm run mock-server

# FE uses http://localhost:3001/mock/v1/...
```

### Contract Test Runner

```bash
# Run FE contract tests
npm run test:contract:fe

# Run BE contract tests
npm run test:contract:be
```

## Best Practices

1. **Freeze early** — before any implementation starts
2. **Include all error cases** — don't discover them during implementation
3. **Use real examples** — copy-paste JSON from contract to tests
4. **Version explicitly** — /v1/, /v2/ in URL
5. **Test both sides** — FE tests its requests, BE tests its responses
