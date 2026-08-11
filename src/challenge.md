Backend Assignment – Express Rate
Limiter
Objective
Build a simple rate-limiting middleware using Node.js and Express.
Problem Statement
Create an Express middleware that limits the number of requests a user can make based on the
userId provided in the request headers.
Requirements
● Read the userId from the request headers.
● Each user should be allowed a maximum of 5 requests within a fixed 5-second
window.
● If a user exceeds the limit, return the following response:
None
{
"error": "Rate limit exceeded"
}
with HTTP status code 429 (Too Many Requests).
● If the request is allowed, return the current date and time.
Example response:
None
{
"currentDateTime": "2026-07-29T12:30:15.123Z"
}
● After every 5-second window, the request count for that user should reset completely.
Constraints
● Do not use any third-party rate-limiting libraries (e.g., express-rate-limit).
● Use in-memory storage only. No database or Redis is required. ● Assume the
application runs as a single Node.js process.
Evaluation Criteria
Your solution will be evaluated based on:
● Correctness of the rate-limiting logic
● Code quality and readability
● Proper use of Express middleware
● Handling of edge cases
● Clean project structure
Submission
Please submit:
● The complete source code.
● Example curl request to test the solution.

