package handler

import (
	"gin-jwt-project/database"
	"gin-jwt-project/models"
	"net/http"

	"github.com/gin-gonic/gin"
)

func CreateItem(c *gin.Context) {

	// Define a struct to bind the incoming JSON data
	var req models.Product

	// Read JSON body
	if err := c.ShouldBindJSON(&req); err != nil {
		c.JSON(400, gin.H{"error": err.Error()})
		return
	}

	// Store in variables
	productName := req.ProductName
	category := req.Category
	price := req.Price
	stock := req.Stock

	//insert into database logic here
	query := `
	INSERT INTO products (product_name, category, price, stock)
	VALUES ($1, $2, $3, $4)
	`
	// Execute the query with the variables and handle errors
	_, err := database.DB.Exec(query, productName, category, price, stock)
	if err != nil {
		c.JSON(500, gin.H{"error": err.Error()})
		return
	}

	// Use variables in response confirmation
	c.JSON(200, gin.H{
		"product_name": productName,
		"category":     category,
		"price":        price,
		"stock":        stock,
	})
	c.JSON(http.StatusOK, gin.H{"message": "Item created"})
}

func GetItem(c *gin.Context) {
	c.JSON(http.StatusOK, gin.H{"message": "Item retrieved"})
}

func UpdateItem(c *gin.Context) {
	c.JSON(http.StatusOK, gin.H{"message": "Item updated"})
}

func DeleteItem(c *gin.Context) {
	c.JSON(http.StatusOK, gin.H{"message": "Item deleted"})
}
