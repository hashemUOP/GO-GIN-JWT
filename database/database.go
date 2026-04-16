package database

import (
	"database/sql"
	"fmt"
	"log"
	"os"

	// The underscore imports the driver anonymously so it registers with database/sql
	_ "github.com/lib/pq"
)

// Global variable to hold the database connection.
// This MUST be uppercase so other packages (like your handlers) can access it.
var DB *sql.DB

func ConnectDB() *sql.DB {
	// Build the connection string using environment variables
	connStr := fmt.Sprintf(
		"host=%s port=%s user=%s password=%s dbname=%s sslmode=disable",
		os.Getenv("DB_HOST"),
		os.Getenv("DB_PORT"),
		os.Getenv("DB_USER"),
		os.Getenv("DB_PASSWORD"),
		os.Getenv("DB_NAME"),
	)

	// 1. Declare the local error variable FIRST
	var err error

	// 2. THE FIX: Use '=' (not ':=') to assign the connection directly
	// to the global exported 'DB' variable declared at the top of the file.
	DB, err = sql.Open("postgres", connStr)
	if err != nil {
		log.Fatal("Failed to open database connection: ", err)
	}

	// 3. Ping the database to verify the connection is actually alive
	err = DB.Ping()
	if err != nil {
		log.Fatal("Cannot connect to DB: ", err)
	}

	fmt.Println("Connected to Postgres ✅")

	return DB
}
