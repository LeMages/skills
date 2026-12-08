---
name: api
description: My API rules - separation between routes, business logic and SQL, and the common response and error format with retCode and retMsg. Use before creating, changing or calling an API route, a Tauri command or a service, and when handling errors between a backend and a frontend.
---

# APIs

An existing API keeps its structure and its format unless I ask to change them.

## Layers

A route function contains no business logic and no SQL. Each layer has its own folder, with one file per resource (`users`, `orders`):

| Folder | Role | Example for `POST /users` |
|---|---|---|
| `routes/` | Read and validate the request, call one function, build the response | `create_user_route` |
| `services/` | Apply the business rules, combine several operations, open transactions | `create_user`: refuse an email already used, then insert the user |
| `repositories/` | Run the SQL, and nothing else | `insert_user`, `find_user_by_email` |

- Calls go in one direction: `routes`, then `services`, then `repositories`. A layer never calls the one above it.
- A route may call a repository function directly when there is no rule to apply, such as a simple read. Never create a service function that only forwards a call.
- `services` and `repositories` know nothing about HTTP: no request, no status, no `retCode`. They return data or a typed error, converted to a response in one place.
- Give one repository function one query, and name it after what it does: `insert_user`, `list_orders_by_user`.
- Apply the same layers to Tauri commands, with `commands/` instead of `routes/`.

## Format

Every service I write answers in the same format, whatever its language. For an external API, convert its format at the boundary.

Success:

```json
{
  "retCode": 0,
  "retMsg": "OK",
  "result": { "id": "0198c0de-7c1a-7000-8000-000000000001" },
  "details": []
}
```

Error:

```json
{
  "retCode": 1001,
  "retMsg": "Invalid email address",
  "result": null,
  "details": [{ "field": "email", "reason": "invalid_format" }]
}
```

- Always send the four fields.
- `retCode`: `0` for a success, a code of the project for an error.
- `retMsg`: short English sentence for the developer. The frontend shows its own text, chosen from `retCode` and `reason`.
- `result`: the data, or `null`.
- `details`: one entry per invalid field, with all the errors at once. Empty when it does not apply.

## Codes

| Family | Meaning | HTTP status |
|---|---|---|
| `0` | Success | 200, 201 |
| `1xxx` | Invalid input | 400 |
| `2xxx` | Access refused | 401 not signed in, 403 not allowed, 429 too many requests |
| `3xxx` | State of the data | 404 not found, 409 conflict |
| `4xxx` | External service failure | 502 error, 503 unavailable, 504 timeout |
| `5xxx` | Internal error | 500 |

- Always send the matching HTTP status. Never answer 200 for an error.
- Define all the codes of a project in one file, as an enum, with their meaning. Use the first code of each family (`1000`, `2000`...) for its general case.
- Never change the meaning of a published code, and never reuse a removed one.
- When several services of a project talk to each other, they share the same list of codes.

## Backend

- Build responses and convert errors in one place, never in each route.
- Convert the errors of the framework too: invalid body, unknown route, wrong method, unexpected failure. No response may leave in another format.
- Never put an internal detail in `retMsg` or `details`: SQL, path, trace, secret. Log it instead.

## Client

- Decide from `retCode`, never from the text of `retMsg`.
- Put the reading of the format in one shared client, which returns `result` or raises a typed error with `retCode`, `retMsg` and `details`.
- Handle the cases without a valid response: network failure, timeout, unexpected content.
- When a service calls another one and it fails, log the code received and answer with a code of its own. Do not forward the response as it is.

## Other transports

- Tauri command: return `result` directly on success, and reject with `retCode`, `retMsg` and `details` on error.
- GraphQL: keep the standard `errors` format, and put `retCode` and `details` in `extensions`.

## Tests

- Test the business rules on the service functions, without HTTP.
- For each route, test one success and each error it can return, with its HTTP status and its `retCode`.
