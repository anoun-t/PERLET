
const express = require('express');
const Database = require('better-sqlite3');
const path = require('path');

const app = express();
const PORT = process.env.PORT || 3000;

// Connect to the SQLite database
const db = new Database(
    path.join(__dirname, 'Database', 'catalogue.db')
);

// Enable foreign key checking
db.pragma('foreign_keys = ON');

// Allow the server to receive JSON
app.use(express.json());

// Display the website files
app.use(express.static(path.join(__dirname, 'public')));

// Get all products from the database
app.get('/api/products', (req, res) => {

    try {
        const products = db.prepare(`
            SELECT
                Products.product_id AS id,
                Products.title,
                Categories.category_name AS category,
                Products.price,
                Products.image
            FROM Products
            JOIN Categories
            ON Products.category_id = Categories.category_id
            ORDER BY Products.product_id
        `).all();

        res.json(products);

    } catch (error) {
        console.error(error);
        res.status(500).json({
            error: 'Unable to retrieve products'
        });
    }
});

// Start the server

// Save a customer order
app.post('/api/orders', (req, res) => {

    try {

        const {
            customer,
            shipping,
            paymentMethod,
            items
        } = req.body;

        // Basic validation
        if (
            !customer?.name ||
            !customer?.email ||
            !shipping?.address ||
            !shipping?.city ||
            !shipping?.postcode ||
            !shipping?.country ||
            !Array.isArray(items) ||
            items.length === 0
        ) {
            return res.status(400).json({
                error: 'Please provide all required order details'
            });
        }

        // Look up current product prices in the database
        const getProduct = db.prepare(`
            SELECT product_id, price
            FROM Products
            WHERE product_id = ?
        `);

        let total = 0;
        const orderItems = [];

        for (const item of items) {

            const product = getProduct.get(item.id);

            if (!product || !Number.isInteger(item.quantity) ||
                item.quantity < 1) {
                return res.status(400).json({
                    error: 'Invalid product or quantity'
                });
            }

            total += product.price * item.quantity;

            orderItems.push({
                productId: product.product_id,
                quantity: item.quantity,
                price: product.price
            });
        }

        // Save order and its items as one transaction
        const saveOrder = db.transaction(() => {

            const orderResult = db.prepare(`
                INSERT INTO Orders (
                    customer_name,
                    customer_email,
                    customer_phone,
                    shipping_address,
                    city,
                    postcode,
                    country,
                    payment_method,
                    total
                )
                VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)
            `).run(
                customer.name,
                customer.email,
                customer.phone || '',
                shipping.address,
                shipping.city,
                shipping.postcode,
                shipping.country,
                paymentMethod,
                total
            );

            const orderId = Number(orderResult.lastInsertRowid);

            const insertItem = db.prepare(`
                INSERT INTO OrderItems (
                    order_id,
                    product_id,
                    quantity,
                    unit_price
                )
                VALUES (?, ?, ?, ?)
            `);

            for (const item of orderItems) {
                insertItem.run(
                    orderId,
                    item.productId,
                    item.quantity,
                    item.price
                );
            }

            return orderId;
        });

        const orderId = saveOrder();

        res.status(201).json({
            message: 'Order saved successfully',
            orderId,
            total: Number(total.toFixed(2))
        });

    } catch (error) {

        console.error('Order saving error:', error);

        res.status(500).json({
            error: 'Unable to save order'
        });
    }
});

app.listen(PORT, () => {
    console.log(`PERLET server running at http://localhost:${PORT}`);
});

