package main

import (
	"gin-jwt-project/middleware"
	"gin-jwt-project/routes"

	"github.com/gin-contrib/cors"
	"github.com/gin-gonic/gin"
)

func main() {
	r := gin.Default()

	// allows CORS for specified origins, methods, headers, and credentials
	corsConfig := cors.Config{
		AllowOrigins:     []string{"http://localhost:8081", "http://localhost:8080"},
		AllowMethods:     []string{"GET", "POST", "PUT", "PATCH", "DELETE", "OPTIONS"},
		AllowHeaders:     []string{"Origin", "Content-Type", "Authorization", "X-Locale"},
		AllowCredentials: true,
	}
	r.Use(cors.New(corsConfig))

	///////////////////////// Routes /////////////////////////

	//////////////////////// public routes /////////////////////////
	// Simple ping route to test server
	r.GET("/ping", func(c *gin.Context) {
		c.JSON(200, gin.H{
			"message": "pong",
		})
	})

	// Login route using JWT body has username and password and generates a jwt tokeen in responce if the credentials are correct
	r.POST("/login", routes.Login)
	/////////////////////////////////////////////////////////

	//////////////////////// protected routes /////////////////////////
	// Protected routes using JWT middleware, header has to have valid jwt token in the format
	protected := r.Group("/api")
	protected.Use(middleware.AuthMiddleware())
	{
		protected.GET("/profile", func(c *gin.Context) {
			username, _ := c.Get("username")
			c.JSON(200, gin.H{"user": username})
		})
	}

	//////////////////////////////////////////////////////////////////

	/////////////////////////////////////////////////////////

	r.Run()
}
