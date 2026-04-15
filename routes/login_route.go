package routes

import (
	"gin-jwt-project/middleware"

	"github.com/gin-gonic/gin"
)

func Login(c *gin.Context) {
	var user struct {
		Username string `json:"username"`
		Password string `json:"password"`
	}

	if err := c.BindJSON(&user); err != nil {
		c.JSON(400, gin.H{"error": "Invalid request"})
		return
	}

	// Dummy check (replace with DB)
	if user.Username != "admin" || user.Password != "1234" {
		c.JSON(401, gin.H{"error": "Unauthorized"})
		return
	}

	token, _ := middleware.GenerateJWT(user.Username)

	c.JSON(200, gin.H{
		"token": token,
	})
}
