package main

import (
	"database/sql"
	"encoding/json"
	"errors"
	"log"
	"net/http"

	_ "modernc.org/sqlite"
)

type User struct {
	ID   int64  `json:"id"`
	Name string `json:"name"`
	Age  int    `json:"age"`
}

func writeJSON(w http.ResponseWriter, status int, value any) {
	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(status)
	json.NewEncoder(w).Encode(value)
}

func main() {
	db, err := sql.Open("sqlite", "users.db")
	if err != nil {
		log.Fatal(err)
	}
	if _, err := db.Exec("CREATE TABLE IF NOT EXISTS users (id INTEGER PRIMARY KEY, name TEXT NOT NULL, age INTEGER NOT NULL)"); err != nil {
		log.Fatal(err)
	}

	http.HandleFunc("GET /users", func(w http.ResponseWriter, r *http.Request) {
		rows, err := db.Query("SELECT id, name, age FROM users")
		if err != nil {
			http.Error(w, err.Error(), 500)
			return
		}
		defer rows.Close()
		users := []User{}
		for rows.Next() {
			var u User
			if err := rows.Scan(&u.ID, &u.Name, &u.Age); err != nil {
				http.Error(w, err.Error(), 500)
				return
			}
			users = append(users, u)
		}
		writeJSON(w, 200, users)
	})

	http.HandleFunc("POST /users", func(w http.ResponseWriter, r *http.Request) {
		var u User
		if err := json.NewDecoder(r.Body).Decode(&u); err != nil || u.Name == "" || u.Age < 0 || u.Age > 150 {
			http.Error(w, "invalid user", 422)
			return
		}
		result, err := db.Exec("INSERT INTO users (name, age) VALUES (?, ?)", u.Name, u.Age)
		if err != nil {
			http.Error(w, err.Error(), 500)
			return
		}
		u.ID, _ = result.LastInsertId()
		writeJSON(w, 201, u)
	})

	http.HandleFunc("GET /users/{id}", func(w http.ResponseWriter, r *http.Request) {
		var u User
		err := db.QueryRow("SELECT id, name, age FROM users WHERE id = ?", r.PathValue("id")).Scan(&u.ID, &u.Name, &u.Age)
		if errors.Is(err, sql.ErrNoRows) {
			http.NotFound(w, r)
			return
		}
		if err != nil {
			http.Error(w, err.Error(), 500)
			return
		}
		writeJSON(w, 200, u)
	})

	http.HandleFunc("DELETE /users/{id}", func(w http.ResponseWriter, r *http.Request) {
		result, err := db.Exec("DELETE FROM users WHERE id = ?", r.PathValue("id"))
		if err != nil {
			http.Error(w, err.Error(), 500)
			return
		}
		if n, _ := result.RowsAffected(); n == 0 {
			http.NotFound(w, r)
			return
		}
		w.WriteHeader(204)
	})

	log.Fatal(http.ListenAndServe("127.0.0.1:8000", nil))
}
