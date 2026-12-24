# Kurz Split-Bill

Made a full-stack restaurant bill-splitter, group expense tracker, and personal budget manager built entirely in [Kurz](https://github.com/TheAbdullahSaleem/kurz) a compiled, readable programming language created by [Jolly Mewton](https://hackclub.enterprise.slack.com/team/U0BNBETF1D2).

### Description:

Kurz Split-Bill helps friends and groups split restaurant bills, track shared outings, and manage category spending limits without messy spreadsheets. Users can create accounts with hashed passwords and session cookies, log shared bills with automatic restaurant tax and tip calculations, view simplified "who pays whom" transfer instructions, set spending caps with visual progress bars, save recurring restaurant presets, toggle between Light and Dark Mode, view spending analytics, and export full expense reports as CSV files—all backed by SQLite and built-in unit tests.

### Features:

* **Restaurant Tax & Tip Splitter:** Automatically calculates GST/sales tax, tip/service charges, and equal per-person shares when logging a restaurant bill.
* **Smart Debt Simplification:** Converts raw net balances into the minimum number of direct person-to-person transfer steps (`Ali -> Shayan`).
* **Group & Category Budgets:** Set spending limits per category (`Restaurant`, `Cafes`, `Trip`) with live progress bars and `ON TRACK`, `NEAR LIMIT`, and `OVER BUDGET` status badges.
* **Quick Bill Presets:** Save frequent restaurant outings with preset subtotals, tax %, tip %, and member lists to log recurring bills in one click.
* **Spending Analytics & CSV Export:** Dedicated `/analytics` dashboard showing total spending, average bill size, top payers, and category breakdowns, plus one-click CSV report downloads (`/export/csv`) and a JSON balances API (`/api/balances`).
* **Authentication & Light/Dark Mode:** Secure signup/login using `hash_password` and HTTP-only session cookies, plus a persistent Light/Dark theme toggle stored via cookies.
* **Built-In Unit Tests:** Includes `kurz test` suites across `models.kurz`, `settlements.kurz`, `budgets.kurz`, `receipts.kurz`, `analytics.kurz`, and `templates.kurz`.
* **Polished UI Animations & Responsive layout:** Features staggered card enterance animations, button micro-interactions, hover row highlights, and a unified footer accross all pages.

### Project Structure:

* `main.kurz` — HTTP server (`serve(8000, ...)`), route handlers, and database index setup
* `models.kurz` — `User` and `Expense` SQLite models, member parsing, and net balance calculations
* `auth.kurz` — Signup, login, logout, session cookie verification, and Light/Dark theme toggle
* `settlements.kurz` — Greedy debt-simplification algorithm for minimum payment transfers
* `budgets.kurz` — Category spending limits, usage percentages, and warning thresholds
* `receipts.kurz` — Restaurant tax/tip breakdown calculator and RFC-compliant CSV exporter
* `analytics.kurz` — Category summaries, top payers ranking, and average bill statistics
* `templates.kurz` — Reusable restaurant/outing bill presets
* `views.kurz` — Responsive server-rendered HTML/CSS templates for Dark and Light themes

### Technologies:

Kurz Language, SQLite, HTML, CSS, Git, VS Code, Kairos and Hackatime for time tracking for code

### How to run the project:

1. **Install Kurz:**
   * **VS Code (Recommended):** Install the **Kurz Language** extension (`Mewton1.kurz-lang`), open the Command Palette (`Ctrl+Shift+P`), and run **`Kurz: Get the Newest Version`**.
   * **Or via Terminal:** Clone [TheAbdullahSaleem/kurz](https://github.com) and run `.\setup.cmd` (Windows) or `./setup.sh` (Linux/macOS).
2. **Run the Unit Tests:**
   ```bash
   kurz test models.kurz
   kurz test settlements.kurz
   kurz test budgets.kurz
   kurz test receipts.kurz
   kurz test analytics.kurz
   kurz test templates.kurz
   ```
3. **Start the Web Server:**
   * Open `main.kurz` in VS Code and click **▷ Run Kurz File**, or run `kurz run main.kurz` in your terminal.
   * Open **`http://localhost:8000`** in your browser, create an account, and start splitting bills.

### Images:

Dashboard (Dark Mode):

![Dashboard Dark Mode](lightmode.png)

Dashboard (Light Mode):

![Dashboard Light Mode](darkmode.png)

Analytics:

![Analytics](analytics.png)

Log In & Create Account:

![Login and Create Account](login-createaccount.png)


