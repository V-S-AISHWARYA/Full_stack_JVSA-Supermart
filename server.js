const express = require('express');
const mysql = require('mysql2');
const path = require('path');
const app = express();
const PORT = process.env.PORT || 5000;

// ================= 1. MIDDLEWARE CONFIGURATION =================
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

// Serve all static frontend UI files (index.html, styles.css, app.js)
app.use(express.static(path.join(__dirname, 'public')));

// ================= 2. DATABASE CONNECTION POOL =================
const db = mysql.createPool({
    host: 'localhost',
    user: 'root',
    password: 'jesus252525', // ⚠️ Replace with your actual MySQL Workbench password
    database: 'jvsa_supermart',
    waitForConnections: true,
    connectionLimit: 10,
    queueLimit: 0
});

// Verify connection status on startup
db.getConnection((err, connection) => {
    if (err) {
        console.error("❌ MySQL Connection Failed! Ensure your MySQL80 Service is started via services.msc.");
        console.error("Error Detail:", err.message);
    } else {
        console.log("✅ Successfully connected to MySQL Database: jvsa_supermart (Port 3306)");
        connection.release();
    }
});

// ================= 3. USER AUTHENTICATION API ENDPOINTS =================

// User Login Route
app.post('/api/auth/login', (req, res) => {
    const { email, password } = req.body;
    
    const query = "SELECT * FROM users WHERE email = ? AND password = ?";
    db.query(query, [email, password], (err, results) => {
        if (err) {
            console.error("Login Query Error:", err);
            return res.status(500).json({ success: false, message: "Database server error." });
        }
        
        if (results.length > 0) {
            res.json({
                success: true,
                name: results[0].name,
                email: results[0].email
            });
        } else {
            res.status(401).json({ success: false, message: "Invalid email or matching password." });
        }
    });
});

// User Registration Route
app.post('/api/auth/register', (req, res) => {
    const { name, email, password } = req.body;
    
    const checkUser = "SELECT email FROM users WHERE email = ?";
    db.query(checkUser, [email], (err, results) => {
        if (err) return res.status(500).json({ success: false, message: "Error looking up account history." });
        
        if (results.length > 0) {
            return res.status(400).json({ success: false, message: "Email is already registered." });
        }
        
        const insertQuery = "INSERT INTO users (name, email, password, role) VALUES (?, ?, ?, 'User')";
        db.query(insertQuery, [name, email, password], (err, result) => {
            if (err) {
                console.error("Registration Entry Error:", err);
                return res.status(500).json({ success: false, message: "Failed to create user record." });
            }
            res.json({ success: true, message: "Account setup complete!" });
        });
    });
});

// ================= 4. PRODUCT CATALOG ENDPOINT =================
app.get('/api/products', (req, res) => {
    db.query("SELECT * FROM products", (err, results) => {
        if (err) {
            console.error("Error fetching items table catalog:", err);
            return res.status(500).json({ error: "Could not fetch store directory." });
        }
        res.json(results);
    });
});

// ================= 5. ROBUST FIX: ORDER CHECKOUT TRANSACTION ROUTE =================
app.post('/api/payment/checkout', (req, res) => {
    const { email, items, amountPaid } = req.body;

    // A. Generate Unique Invoice Strings
    const transactionId = 'TXN-' + Math.random().toString(36).substr(2, 9).toUpperCase();
    const deliveryTime = '10 Mins';
    const itemsJson = JSON.stringify(items);

    // B. CRITICAL NaN CLEANING SYSTEM
    let cleanAmount = 0;
    if (amountPaid) {
        // Strip out currency marks (₹, $, spaces, strings)
        const numericString = String(amountPaid).replace(/[^0-9.]/g, '');
        cleanAmount = parseFloat(numericString);
    }

    // C. Fallback fallback counter calculation loop if text formatting drops numbers
    if (isNaN(cleanAmount) || cleanAmount <= 0) {
        console.warn("⚠️ Received amount yielded NaN/Invalid value. Re-calculating sum from inventory tracking array properties...");
        cleanAmount = items.reduce((sum, item) => sum + (parseFloat(item.price) * parseInt(item.quantity)), 0);
    }

    // D. Safe execution array parameters mapping layout
    const sqlQuery = `INSERT INTO orders (user_email, transaction_id, total_amount, items_json) VALUES (?, ?, ?, ?)`;
    
    db.query(sqlQuery, [email, transactionId, cleanAmount, itemsJson], (err, result) => {
        if (err) {
            console.error("❌ SQL Checkout Insertion Crash Traced Line 106:", err);
            return res.status(500).json({ success: false, message: "Order storage processing failed.", sqlError: err.message });
        }
        
        // Return clear parameters match layout mapping tracking keys for client alert boxes
        res.json({
            success: true,
            transactionId: transactionId,
            deliveryTime: deliveryTime
        });
    });
});

// ================= 6. LIVE USER HISTORY LOGGING ROUTE =================
app.get('/api/orders/:email', (req, res) => {
    const customerEmail = req.params.email;
    const query = "SELECT * FROM orders WHERE user_email = ? ORDER BY order_date DESC";
    
    db.query(query, [customerEmail], (err, results) => {
        if (err) {
            console.error("Error parsing invoices list metrics:", err);
            return res.status(500).json({ error: "Failed to search history schemas." });
        }
        res.json(results);
    });
});

// Start listening for layout updates
app.listen(PORT, () => {
    console.log(`🚀 JVSA Supermart Running Node Engine on: http://localhost:${PORT}`);
});