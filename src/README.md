# Express Rate Limiter

Uses fixed-window, hardcoded window and limit.
Applies limit by user.

The user is identified by the `userId` request header.
State is kept in memory.
Assumes single process.

Allowed requests return the current UTC time as an ISO timestamp.

## Run

Install and start the server:

```sh
npm install
npm start
```

The server listens on port `3000` by default.
Set `PORT` env var for another port.

## Request Examples

Replace '3000' with your ${PORT}

```sh
curl -i -H 'userId: alice' http://localhost:3000/
```

Same users's sixth request inside timed window must fail:
It returns HTTP `429`:

```json
{"error":"Rate limit exceeded"}
```

The `userId` header:
- is required
- non-empty nor whitespace
- Missing or blank fails with HTTP `400`:

```json
{"error":"A non-blank userId header is required"}
```


## Test

Single full text bash, 
```sh
npm run test:curl
./scripts/test-all.sh
```
