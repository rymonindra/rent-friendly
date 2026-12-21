# MySocial Web Security Lab

An intentionally vulnerable PHP/MySQL social network for learning common web attacks (SQL injection, XSS, CSRF) and their defenses.

> **Disclaimer:** This project is intentionally vulnerable and for educational use only. Run it only in a local or isolated environment. Never deploy it publicly, and never attack real systems or systems you do not own. See [SECURITY.md](SECURITY.md).

## Features

- Register, login, logout
- Create posts, comment, and like
- Search posts and view profiles
- Attacker-side helper pages in `attacker/` for lab exercises
- Standalone profile lab page in `standalone/`

## Development environment

Built and tested by the author on **Kali Linux** with the **Apache** web server, PHP, and MySQL/MariaDB.

## Prerequisites

- PHP 8.x
- MySQL or MariaDB

## Setup

1. Clone this repository.
2. Create a local database user:

   ```sql
   CREATE USER 'your_db_user'@'localhost' IDENTIFIED BY 'your_db_password';
   GRANT ALL PRIVILEGES ON cyber_lab.* TO 'your_db_user'@'localhost';
   FLUSH PRIVILEGES;
   ```

3. Import the tested schema and seed data:

   ```bash
   mysql -u your_db_user -p < schema.sql
   ```

4. Start the server with credentials in the environment (never commit real credentials):

   ```bash
   DB_USER=your_db_user DB_PASS=your_db_password php -S localhost:8000
   ```

5. Open `http://localhost:8000/login.php` and log in as `alice` / `change-me` (placeholder seed password — change it locally).

## Attack examples and defenses

Try these only against your own local lab.

- **SQL injection:** `' OR '1'='1` in a vulnerable login form. Defense: prepared statements with bound parameters.
- **XSS:** `<script>alert('XSS')</script>` in a post or profile field. Defense: escape output with `htmlspecialchars()`.
- **CSRF:** a forged form on an attacker page submitting with the victim's session. Defense: per-session CSRF tokens verified on the server.

## License

MIT — see [LICENSE](LICENSE).
