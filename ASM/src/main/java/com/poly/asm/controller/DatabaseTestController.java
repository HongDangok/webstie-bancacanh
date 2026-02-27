package com.poly.asm.controller;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

import javax.sql.DataSource;
import java.sql.Connection;
import java.sql.DatabaseMetaData;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@RestController
public class DatabaseTestController {

    private static final Logger logger = LoggerFactory.getLogger(DatabaseTestController.class);

    @Autowired
    private DataSource dataSource;

    @GetMapping("/test-db-connection")
    public Map<String, Object> testDatabaseConnection() {
        Map<String, Object> result = new HashMap<>();
        
        try {
            // Test connection
            Connection connection = dataSource.getConnection();
            
            if (connection != null && !connection.isClosed()) {
                result.put("status", "SUCCESS");
                result.put("message", "Database connection successful!");
                
                // Get database metadata
                DatabaseMetaData metaData = connection.getMetaData();
                result.put("databaseProductName", metaData.getDatabaseProductName());
                result.put("databaseProductVersion", metaData.getDatabaseProductVersion());
                result.put("driverName", metaData.getDriverName());
                result.put("driverVersion", metaData.getDriverVersion());
                result.put("url", metaData.getURL());
                result.put("username", metaData.getUserName());
                
                // Get catalog (database name)
                result.put("catalog", connection.getCatalog());
                
                // Test query: Count tables
                ResultSet tables = metaData.getTables(null, null, null, new String[]{"TABLE"});
                int tableCount = 0;
                List<String> tableNames = new ArrayList<>();
                while (tables.next()) {
                    tableCount++;
                    tableNames.add(tables.getString("TABLE_NAME"));
                }
                result.put("tableCount", tableCount);
                result.put("tables", tableNames);
                
                // Test query: Select from Users table
                try {
                    ResultSet users = connection.createStatement().executeQuery("SELECT COUNT(*) as count FROM Users");
                    if (users.next()) {
                        result.put("usersCount", users.getInt("count"));
                    }
                } catch (Exception e) {
                    result.put("usersCount", "Error: " + e.getMessage());
                }
                
                connection.close();
                logger.info("Database connection test successful");
            } else {
                result.put("status", "FAILED");
                result.put("message", "Connection is null or closed");
                logger.error("Database connection is null or closed");
            }
            
        } catch (Exception e) {
            result.put("status", "FAILED");
            result.put("message", "Database connection failed: " + e.getMessage());
            result.put("error", e.getClass().getName());
            logger.error("Database connection test failed: {}", e.getMessage(), e);
        }
        
        return result;
    }
}

