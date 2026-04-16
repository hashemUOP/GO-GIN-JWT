package main

import (
	"log"

	"gin-jwt-project/database"
	"gin-jwt-project/handler"
	"gin-jwt-project/middleware"
	"gin-jwt-project/routes"

	"github.com/joho/godotenv"

	"github.com/gin-contrib/cors"
	"github.com/gin-gonic/gin"
)

func main() {

	// Load environment variables first
	err := godotenv.Load()
	if err != nil {
		log.Println("No .env file found")
	}

	// Initialize the database connection
	db := database.ConnectDB()
	defer db.Close()

	// Initialize the Gin router
	r := gin.Default()

	// CORS config
	corsConfig := cors.Config{
		AllowAllOrigins:  true,
		AllowMethods:     []string{"GET", "POST", "PUT", "PATCH", "DELETE", "OPTIONS"},
		AllowHeaders:     []string{"Origin", "Content-Type", "Authorization", "X-Locale"},
		AllowCredentials: true,
	}

	r.Use(cors.New(corsConfig))

	//////////////////////// public routes /////////////////////////

	r.GET("/ping", func(c *gin.Context) {
		c.JSON(200, gin.H{
			"message": "pong",
		})
	})

	r.POST("/login", routes.Login)

	//////////////////////// protected routes /////////////////////////

	protected := r.Group("/api")
	protected.Use(middleware.AuthMiddleware())
	{
		protected.GET("/profile", func(c *gin.Context) {
			username, _ := c.Get("username")
			c.JSON(200, gin.H{"user": username})
		})

		//products crud
		protected.POST("/products", handler.CreateItem)
		protected.GET("/products/:id", handler.GetItem)
		protected.PUT("/products/:id", handler.UpdateItem)
		protected.DELETE("/products/:id", handler.DeleteItem)

	}

	r.Run(":8080")
}
