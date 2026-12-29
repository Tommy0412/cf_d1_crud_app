CREATE TABLE IF NOT EXISTS users_database (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  email TEXT NOT NULL
);

-- Optionally insert sample data
INSERT INTO users_database (name, email) VALUES ('Alice', 'alice@example.com');
INSERT INTO users_database (name, email) VALUES ('Bob', 'bob@example.com');
