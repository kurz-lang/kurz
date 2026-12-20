package main

import (
	"database/sql"
	"errors"
	"fmt"
	"log"

	_ "modernc.org/sqlite"
)

const schema = `
	CREATE TABLE IF NOT EXISTS accounts (
		id INTEGER PRIMARY KEY, owner TEXT NOT NULL, balance INTEGER NOT NULL DEFAULT 0);
	CREATE TABLE IF NOT EXISTS entries (
		account INTEGER NOT NULL REFERENCES accounts(id), amount INTEGER NOT NULL, note TEXT NOT NULL);`

type Bank struct{ db *sql.DB }

func (b Bank) Open(owner string) (int64, error) {
	result, err := b.db.Exec("INSERT INTO accounts (owner) VALUES (?)", owner)
	if err != nil {
		return 0, err
	}
	return result.LastInsertId()
}

type Entry struct {
	account, amount int64
	note            string
}

// move records all entries, or none of them if any fails.
func (b Bank) move(amount int64, entries ...Entry) error {
	if amount <= 0 {
		return errors.New("amount must be positive")
	}
	tx, err := b.db.Begin()
	if err != nil {
		return err
	}
	defer tx.Rollback()
	for _, e := range entries {
		var balance int64
		err := tx.QueryRow("UPDATE accounts SET balance = balance + ? WHERE id = ? RETURNING balance", e.amount, e.account).Scan(&balance)
		if errors.Is(err, sql.ErrNoRows) {
			return fmt.Errorf("no account %d", e.account)
		}
		if err != nil {
			return err
		}
		if balance < 0 {
			return errors.New("not enough money")
		}
		if _, err := tx.Exec("INSERT INTO entries VALUES (?, ?, ?)", e.account, e.amount, e.note); err != nil {
			return err
		}
	}
	return tx.Commit()
}

func (b Bank) Deposit(account, amount int64) error {
	return b.move(amount, Entry{account, amount, "deposit"})
}

func (b Bank) Withdraw(account, amount int64) error {
	return b.move(amount, Entry{account, -amount, "withdrawal"})
}

func (b Bank) Transfer(source, target, amount int64) error {
	return b.move(amount,
		Entry{source, -amount, fmt.Sprintf("to account %d", target)},
		Entry{target, amount, fmt.Sprintf("from account %d", source)})
}

func (b Bank) Print(account int64) error {
	var owner string
	var balance int64
	if err := b.db.QueryRow("SELECT owner, balance FROM accounts WHERE id = ?", account).Scan(&owner, &balance); err != nil {
		return err
	}
	fmt.Printf("%s %.2f\n", owner, float64(balance)/100)
	rows, err := b.db.Query("SELECT amount, note FROM entries WHERE account = ? ORDER BY rowid", account)
	if err != nil {
		return err
	}
	defer rows.Close()
	for rows.Next() {
		var amount int64
		var note string
		if err := rows.Scan(&amount, &note); err != nil {
			return err
		}
		fmt.Printf("  %+.2f %s\n", float64(amount)/100, note)
	}
	return rows.Err()
}

func main() {
	db, err := sql.Open("sqlite", "bank.db")
	if err != nil {
		log.Fatal(err)
	}
	defer db.Close()
	if _, err := db.Exec(schema); err != nil {
		log.Fatal(err)
	}
	bank := Bank{db}
	ana, err := bank.Open("Ana")
	if err != nil {
		log.Fatal(err)
	}
	bo, err := bank.Open("Bo")
	if err != nil {
		log.Fatal(err)
	}
	if err := errors.Join(bank.Deposit(ana, 10000), bank.Withdraw(ana, 2550), bank.Transfer(ana, bo, 3000)); err != nil {
		log.Fatal(err)
	}
	for _, err := range []error{bank.Withdraw(bo, 5000), bank.Transfer(ana, 9, 100), bank.Deposit(ana, -500)} {
		if err != nil {
			fmt.Println("error:", err)
		}
	}
	if err := errors.Join(bank.Print(ana), bank.Print(bo)); err != nil {
		log.Fatal(err)
	}
}
