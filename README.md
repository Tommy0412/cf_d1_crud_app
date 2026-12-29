# Cloudflare D1 CRUD App

## Setup Instructions

Follow these steps to deploy and run the application:

### 1. Create a Cloudflare D1 database

Create a new D1 database in the Cloudflare dashboard or via Wrangler:

```bash
npx wrangler d1 create users_database
```

### 2. Import the database schema

Import the database structure from `migrations/users_database.sql`:

```bash
npx wrangler d1 execute users_database --remote --file=migrations/users_database.sql
```

### 3. Change the authorization token

Open `src/index.js` at line 47 and replace the token with your own:

```javascript
const validToken = "Bearer 000000000000000000000000000"; // Replace with your actual token
```

### 4. Configure wrangler.toml

Open `wrangler.toml` and insert your D1 database details:

```toml
name = "crud-app"
main = "src/index.js"
compatibility_date = "2024-09-09"

[[ d1_databases ]]
binding = "D1_DB"
database_name = "users_database"
database_id = "YOUR_DATABASE_ID"
```

Replace `YOUR_DATABASE_ID` with the ID returned when you created the database.

### 5. Publish the worker

Deploy your worker to Cloudflare:

```bash
npx wrangler deploy
```

### 6. Run locally


To run the project locally:

```bash
npm run dev
```