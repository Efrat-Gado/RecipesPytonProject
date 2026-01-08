


USE master;
GO
CREATE DATABASE Recipes COLLATE hebrew_100_ci_as;
GO
USE Recipes ;
GO


CREATE TABLE categories (
    id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(100) NOT NULL UNIQUE
);
GO

CREATE TABLE recipes (
    id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(200) NOT NULL,
    description NVARCHAR(MAX),
    ingredients NVARCHAR(MAX) NOT NULL,
    instructions NVARCHAR(MAX) NOT NULL,
    prep_time_minutes INT,
    servings INT,
    image_url NVARCHAR(500),
    category_id INT,
    created_at DATETIME DEFAULT GETDATE(),
    CONSTRAINT FK_Recipes_Categories
        FOREIGN KEY (category_id) REFERENCES categories(id)
);
GO


