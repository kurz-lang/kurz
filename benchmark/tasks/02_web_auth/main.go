package main

import (
	"crypto/pbkdf2"
	"crypto/rand"
	"crypto/sha256"
	"crypto/subtle"
	"encoding/json"
	"log"
	"net/http"
	"strings"
	"sync"
)

type Login struct {
	Email    string `json:"email"`
	Password string `json:"password"`
}

type Saved struct {
	salt, hash []byte
}

var (
	mu        sync.Mutex
	passwords = map[string]Saved{}
	sessions  = map[string]string{}
)

func hashPassword(password string, salt []byte) []byte {
	hash, err := pbkdf2.Key(sha256.New, password, salt, 600000, 32)
	if err != nil {
		panic(err)
	}
	return hash
}

func writeJSON(w http.ResponseWriter, status int, value any) {
	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(status)
	json.NewEncoder(w).Encode(value)
}

func readLogin(w http.ResponseWriter, r *http.Request) (Login, bool) {
	var login Login
	err := json.NewDecoder(r.Body).Decode(&login)
	if err != nil || !strings.Contains(login.Email, "@") || len(login.Password) < 8 {
		http.Error(w, "invalid login", 422)
		return login, false
	}
	return login, true
}

func main() {
	http.HandleFunc("POST /register", func(w http.ResponseWriter, r *http.Request) {
		login, ok := readLogin(w, r)
		if !ok {
			return
		}
		salt := make([]byte, 16)
		rand.Read(salt)
		hash := hashPassword(login.Password, salt)
		mu.Lock()
		defer mu.Unlock()
		if _, exists := passwords[login.Email]; exists {
			http.Error(w, "already registered", 409)
			return
		}
		passwords[login.Email] = Saved{salt, hash}
		writeJSON(w, 201, map[string]string{"email": login.Email})
	})

	http.HandleFunc("POST /login", func(w http.ResponseWriter, r *http.Request) {
		login, ok := readLogin(w, r)
		if !ok {
			return
		}
		mu.Lock()
		saved := passwords[login.Email]
		mu.Unlock()
		if subtle.ConstantTimeCompare(hashPassword(login.Password, saved.salt), saved.hash) == 0 {
			http.Error(w, "unauthorized", 401)
			return
		}
		token := rand.Text()
		mu.Lock()
		sessions[token] = login.Email
		mu.Unlock()
		writeJSON(w, 200, map[string]string{"token": token})
	})

	http.HandleFunc("GET /me", func(w http.ResponseWriter, r *http.Request) {
		mu.Lock()
		email, ok := sessions[strings.TrimPrefix(r.Header.Get("Authorization"), "Bearer ")]
		mu.Unlock()
		if !ok {
			http.Error(w, "unauthorized", 401)
			return
		}
		writeJSON(w, 200, map[string]string{"email": email})
	})

	log.Fatal(http.ListenAndServe("127.0.0.1:8000", nil))
}
