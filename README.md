# Express Fixed-Window Rate Limiter

This service allows each user a maximum of five requests in a fixed five-second window. The user is identified by the `userId` request header. By default, state is kept in memory and is intended for a single Node.js process.

## Run

Install the runtime dependencies and start the server:

```sh
npm install
npm start

# then run all tests at once (this starts own server)
./scripts/test-all.sh

# or theone you wish (this needs the server running, on another terminal)
./scripts-basic/test-allow5-1user.sh
./scripts-basic/test-blank-userid.sh
./scripts-basic/test-independent-users.sh
./scripts-basic/test-invalid-requests-no-quota.sh
./scripts-basic/test-missing-userid.sh
./scripts-basic/test-sixth-request.sh
./scripts-basic/test-window-reset.sh

```

The server listens on port `3000` by default. Set `PORT` to use another port.

## Request Examples

Allowed requests return the current UTC time as an ISO timestamp:

```sh
curl -i -H 'userId: alice' http://localhost:3000/
```


The sixth request by the same user during the five-second window returns HTTP `429`:

```json
{"error":"Rate limit exceeded"}
```

The `userId` header is required and must contain non-whitespace text.
Missing or blank values return HTTP `400`:

```json
{"error":"A non-blank userId header is required"}
```

## Test

As mentioned before: run all HTTP behavior cases with Bash and curl:

```sh
npm run test:curl
```

The aggregate command runs each case with a fresh temporary local server and stops it automatically.

But.., for single case testing:
The following are independent clear simple curl commands.

- Run the server: `npm run start`


Run an individual case directly from the project root:

```sh
./scripts/test-allow5-1user.sh
./scripts/test-independent-users.sh
./scripts/test-window-reset.sh
./scripts/test-missing-userid.sh
./scripts/test-blank-userid.sh
./scripts/test-sixth-request.sh
./scripts/test-invalid-requests-no-quota.sh
```

These cases cover five allowed requests for one user, independent users, fixed-window reset, missing and blank `userId`, sixth-request rejection, and invalid requests not consuming quota.

## Basic curl-only demonstrations

Start the server first:

```sh
npm start
```

Then run any standalone script from the project root. These scripts contain only `set -e` and direct `curl` commands; they do not source project helpers:

```sh
./scripts-basic/test-allow5-1user.sh
./scripts-basic/test-independent-users.sh
./scripts-basic/test-window-reset.sh
./scripts-basic/test-missing-userid.sh
./scripts-basic/test-blank-userid.sh
./scripts-basic/test-sixth-request.sh
./scripts-basic/test-invalid-requests-no-quota.sh
```

They use `PORT` when provided and default to port `3000`, matching the server:

```sh
PORT=4000 ./scripts-basic/test-sixth-request.sh
```
