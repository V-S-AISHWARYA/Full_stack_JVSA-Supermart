CREATE DATABASE IF NOT EXISTS jvsa_supermart;
USE jvsa_supermart;
DROP TABLE IF EXISTS users;
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,        
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(20) DEFAULT 'User'
);

INSERT INTO users (name, email, password, role) VALUES 
('Sukumaran', 'sukumaranadvt@gmail.com', '12345', 'User');

DROP TABLE IF EXISTS orders;

CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_email VARCHAR(100) NOT NULL,
    transaction_id VARCHAR(50) NOT NULL UNIQUE,
    total_amount DECIMAL(10, 2) NOT NULL,
    items_json TEXT NOT NULL,          -- Stores an array of checkout objects (including quantities & item image URLs)
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS products;

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10, 2) NOT NULL,
    image_url VARCHAR(500)
);

INSERT INTO products (name, category, price, image_url) VALUES
-- ================= FRUITS (Prices in ₹) =================
('Fresh Organic Bananas (Pack of 6)', 'Fruits', 60.00, 'https://images.unsplash.com/photo-1571771894821-ce9b6c11b08e?w=500&auto=format&fit=crop&q=60'),
('Crunchy Gala Apples (Pack of 4)', 'Fruits', 140.00, 'https://images.unsplash.com/photo-1560806887-1e4cd0b6cbd6?w=500&auto=format&fit=crop&q=60'),
('Alphonso Mangoes (Pack of 2)', 'Fruits', 180.00, 'https://images.unsplash.com/photo-1553279768-865429fa0078?w=500&auto=format&fit=crop&q=60'),
('Fresh Strawberries (250g Box)', 'Fruits', 95.00, 'https://images.unsplash.com/photo-1464965911861-746a04b4bca6?w=500&auto=format&fit=crop&q=60'),
('Seedless Black Grapes (500g)', 'Fruits', 110.00, 'https://plus.unsplash.com/premium_photo-1675727579600-b2656a265c15?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTN8fGJsYWNrJTIwZ3JhcGVzfGVufDB8fDB8fHww'),
('Sweet Blueberries (125g Pack)', 'Fruits', 249.00, 'https://images.unsplash.com/photo-1601004890684-d8cbf643f5f2?w=500&auto=format&fit=crop&q=60'),
('Fresh Kiwi Fruit (Pack of 3)', 'Fruits', 80.00, 'https://images.unsplash.com/photo-1585059895524-72359e06133a?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8M3x8a2l3aXxlbnwwfHwwfHx8MA%3D%3D'),
('Juicy Valencia Oranges (1kg Bag)', 'Fruits', 120.00, 'https://images.unsplash.com/photo-1611080626919-7cf5a9dbab5b?w=500&auto=format&fit=crop&q=60'),
('Fresh Pineapple (1 Unit)', 'Fruits', 75.00, 'https://images.unsplash.com/photo-1587883012610-e3df17d41270?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8N3x8cGluZWFwcGxlfGVufDB8fDB8fHww'),
('Green Avocado (Pack of 2)', 'Fruits', 220.00, 'https://images.unsplash.com/photo-1523049673857-eb18f1d7b578?w=500&auto=format&fit=crop&q=60'),
('Sweet Pomegranate (Premium 2 Units)', 'Fruits', 140.00, 'https://media.istockphoto.com/id/157685468/photo/pomegranate-fruit-on-cut-board.webp?a=1&b=1&s=612x612&w=0&k=20&c=DL-6uuWhhINSm2NbJag8nfCuI0YgCpMkqvzlgeqCYFw='),
('Fresh Watermelon (Half Slice - 1.5kg)', 'Fruits', 45.00, 'https://images.unsplash.com/photo-1587049352846-4a222e784d38?w=500&auto=format&fit=crop&q=60'),
('Thai Guava (Large 1 Unit)', 'Fruits', 35.00, 'https://images.unsplash.com/photo-1693399991519-bef70bed19a2?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8Z3VhdmF8ZW58MHx8MHx8fDA%3D'),
('Sun-Ripened Papaya (1 Unit)', 'Fruits', 65.00, 'https://plus.unsplash.com/premium_photo-1722938907181-08d806f7b9a6?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8cGFwYXlhfGVufDB8fDB8fHww'),
('Fresh Red Cherries (200g)', 'Fruits', 199.00, 'https://images.unsplash.com/photo-1528821154947-1aa3d1b74941?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D'),

-- ================= VEGETABLES (Prices in ₹) =================
('Organic Red Tomatoes (500g)', 'Vegetables', 30.00, 'https://images.unsplash.com/photo-1444731961956-751ed90465a5?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTJ8fHRvbWF0b3xlbnwwfHwwfHx8MA%3D%3D'),
('Fresh Broccoli Florets (250g)', 'Vegetables', 60.00, 'https://plus.unsplash.com/premium_photo-1724250160975-6c789dbfdc9f?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NXx8YnJvY2NvbGl8ZW58MHx8MHx8fDA%3D'),
('Sweet Corn Crisp (2 Units)', 'Vegetables', 40.00, 'https://images.unsplash.com/photo-1551754655-cd27e38d2076?w=500&auto=format&fit=crop&q=60'),
('Crisp English Cucumber (1 Unit)', 'Vegetables', 20.00, 'https://images.unsplash.com/photo-1604977042946-1eecc30f269e?w=500&auto=format&fit=crop&q=60'),
('Fresh Spinach Leaves (200g Bunch)', 'Vegetables', 25.00, 'https://images.unsplash.com/photo-1576045057995-568f588f82fb?w=500&auto=format&fit=crop&q=60'),
('Red Onions (1kg Bag)', 'Vegetables', 45.00, 'https://images.unsplash.com/photo-1508747703725-719777637510?w=500&auto=format&fit=crop&q=60'),
('Russet Potatoes (2kg Sack)', 'Vegetables', 70.00, 'https://images.unsplash.com/photo-1518977676601-b53f82aba655?w=500&auto=format&fit=crop&q=60'),
('Fresh Carrots (500g Pack)', 'Vegetables', 35.00, 'https://images.unsplash.com/photo-1598170845058-32b9d6a5da37?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8Y2Fycm90fGVufDB8fDB8fHww'),
('Green Bell Pepper (Capsicum 3 Pieces)', 'Vegetables', 50.00, 'https://images.unsplash.com/photo-1621953723422-6023013f659d?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8Y2Fwc2ljdW18ZW58MHx8MHx8fDA%3D'),
('Button Mushrooms (200g Pack)', 'Vegetables', 60.00, 'https://media.istockphoto.com/id/182418980/photo/sliced-mushrooms.webp?a=1&b=1&s=612x612&w=0&k=20&c=NGMUDUchXTgwIhtLaWaEDE5mic6ZyU6etccnlPkiK5s='),
('Fresh Garlic Bulbs (Pack of 3)', 'Vegetables', 40.00, 'https://images.unsplash.com/photo-1540148426945-6cf22a6b2383?w=500&auto=format&fit=crop&q=60'),
('Ginger Root (150g)', 'Vegetables', 30.00, 'https://images.unsplash.com/photo-1682530016814-6a1c1311cd6e?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8OHx8Z2luZ2VyfGVufDB8fDB8fHww'),
('Fresh Cauliflower (1 Medium Unit)', 'Vegetables', 45.00, 'https://images.unsplash.com/photo-1568584711075-3d021a7c3ca3?w=500&auto=format&fit=crop&q=60'),
('Green Cabbage (1 Unit)', 'Vegetables', 30.00, 'https://images.unsplash.com/photo-1640958904159-51ae08bd3412?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8OHx8Y2FiYmFnZXxlbnwwfHwwfHx8MA%3D%3D'),
('Fresh Green Peas (250g Pods)', 'Vegetables', 40.00, 'https://media.istockphoto.com/id/692622154/photo/green-peas.webp?a=1&b=1&s=612x612&w=0&k=20&c=m_atHhq1eBsrnARrjYU1VMxjPjvXpCUF8C9nkyzbKbY='),

-- ================= DAIRY (Prices in ₹) =================
('Fresh Milk (1 Gallon / 3.8L)', 'Dairy', 210.00, 'https://images.unsplash.com/photo-1563636619-e9143da7973b?w=500&auto=format&fit=crop&q=60'),
('Amul Salted Butter (100g)', 'Dairy', 56.00, 'https://images.unsplash.com/photo-1589985270826-4b7bb135bc9d?w=500&auto=format&fit=crop&q=60'),
('Greek Yogurt - Plain (500g)', 'Dairy', 120.00, 'https://images.unsplash.com/photo-1571212515416-fef01fc43637?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8eW9ndXJ0fGVufDB8fDB8fHww'),
('Cheddar Cheese Block (200g)', 'Dairy', 175.00, 'https://images.unsplash.com/photo-1683314573424-b0da0c795a07?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8N3x8Y2hlZXNlfGVufDB8fDB8fHww'),
('Fresh Paneer / Cottage Cheese (200g)', 'Dairy', 85.00, 'https://media.istockphoto.com/id/2209167127/photo/indian-paneer-cheese-made-from-fresh-milk-and-lemon-juice-on-grey-background-copy-space.webp?a=1&b=1&s=612x612&w=0&k=20&c=PAn7GuHgdN5S4hlXW2lQcUV-OGegD5GuLyvKf-fsr4E='),
('Organic Large Brown Eggs (12 Pack)', 'Dairy', 90.00, 'https://images.unsplash.com/photo-1516448620398-c5f44bf9f441?w=500&auto=format&fit=crop&q=60'),
('Heavy Whipping Cream (250ml)', 'Dairy', 70.00, 'https://media.istockphoto.com/id/511102356/photo/whipped-cream-on-white-background.webp?a=1&b=1&s=612x612&w=0&k=20&c=7QwMdlecjcr444IFCpgZScMDDTGMeCKxFuMX8A7RiM0='),
('Pista Milk - Unsweetened (1L)', 'Dairy', 180.00, 'https://media.istockphoto.com/id/1489733958/photo/badam-sharbat-almond-milk-syrup-with-saffron-served-in-glass-isolated-on-table-top-view-of.webp?a=1&b=1&s=612x612&w=0&k=20&c=VJbhCanxzGgDq03Cx15Vy1yDycrZDCvO9e0Dp_uQhEo='),
('Curd (200g)', 'Dairy', 90.00, 'https://media.istockphoto.com/id/1214850940/photo/yogurt-is-good-for-health-with-black-background.webp?a=1&b=1&s=612x612&w=0&k=20&c=tYtJ5EuESTRsL4JpBx0M7_9krIW5BtxYS8ghRGGWJV4='),
('Ghee(200g)', 'Dairy', 145.00, 'https://images.unsplash.com/photo-1707425197455-bd0639a0efd4?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8N3x8Z2hlZXxlbnwwfHwwfHx8MA%3D%3D'),
('Butter Milk Drink (Strawberry 5-Pack)', 'Dairy', 110.00, 'https://images.unsplash.com/photo-1630409346699-79481a79db52?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8YnV0dGVyJTIwbWlsa3xlbnwwfHwwfHx8MA%3D%3D'),
('Condensed Sweetened Milk (400g Can)', 'Dairy', 140.00, 'https://media.istockphoto.com/id/1400349796/photo/condensed-milk-in-a-bowl-close-up.webp?a=1&b=1&s=612x612&w=0&k=20&c=QEWaiww5RV1bj2FAo83dOm7siILKFf1GtsEUg1La6nk='),
-- ================= BAKERY (Prices in ₹) =================
('Whole Wheat Sandwich Bread', 'Bakery', 45.00, 'https://images.unsplash.com/photo-1509440159596-0249088772ff?w=500&auto=format&fit=crop&q=60'),
('Chocolate Chip Cookies', 'Bakery', 80.00, 'https://media.istockphoto.com/id/90660752/photo/cookies.webp?a=1&b=1&s=612x612&w=0&k=20&c=XknEP_Se8nXc3-_Ik5DebSm0Vh1nitrk_4cJvl13AMY='),
('Butter Croissants (Pack of 4)', 'Bakery', 160.00, 'https://images.unsplash.com/photo-1555507036-ab1f4038808a?w=500&auto=format&fit=crop&q=60'),
('Fresh Baked Burger Buns (Pack of 6)', 'Bakery', 50.00, 'https://images.unsplash.com/photo-1586190848861-99aa4a171e90?w=500&auto=format&fit=crop&q=60'),
('Garlic Bread Loaf with Herbs', 'Bakery', 75.00, 'https://plus.unsplash.com/premium_photo-1711752902734-a36167479983?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8Z2FybGljJTIwYnJlYWR8ZW58MHx8MHx8fDA%3D'),
('Blueberry Muffins (Pack of 2)', 'Bakery', 90.00, 'https://images.unsplash.com/photo-1607958996333-41aef7caefaa?w=500&auto=format&fit=crop&q=60'),
('Gourmet French Baguette', 'Bakery', 60.00, 'https://images.unsplash.com/photo-1549931319-a545dcf3bc73?w=500&auto=format&fit=crop&q=60'),
('Cinnamon Rolls with Glaze (Pack of 2)', 'Bakery', 110.00, 'https://images.unsplash.com/photo-1509365465985-25d11c17e812?w=500&auto=format&fit=crop&q=60'),
('Soft Red Velvet Cupcakes (2 Pieces)', 'Bakery', 120.00, 'https://media.istockphoto.com/id/1391233739/photo/delicious-red-velvet-cupcake.webp?a=1&b=1&s=612x612&w=0&k=20&c=18T2UQ3jALf0Nu89gH3YAIgsYpMoGh9cQKZ3I9ambAU='),
('Fruit Cake / Plum Cake Slice (150g)', 'Bakery', 65.00, 'https://images.unsplash.com/photo-1606313564200-e75d5e30476c?w=500&auto=format&fit=crop&q=60'),
('Bread (Pack of 10)', 'Bakery', 130.00, 'https://media.istockphoto.com/id/916599074/photo/slice-of-bread-in-the-plate-isolated-on-white-background.webp?a=1&b=1&s=612x612&w=0&k=20&c=khh0dDMiTMchq2KS4TvsMu9rRNKBgTbt_oxiE5jiPmY='),
('Crisp Tortilla Chips (Salad Style)', 'Bakery', 70.00, 'https://images.unsplash.com/photo-1513456852971-30c0b8199d4d?w=500&auto=format&fit=crop&q=60'),
('Plain Bagels (Pack of 4)', 'Bakery', 95.00, 'https://plus.unsplash.com/premium_photo-1691598049647-de65f9e3c85c?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NHx8cGxhaW4lMjBiYWdlbHN8ZW58MHx8MHx8fDA%3D'),
('Banana Walnut Tea Cake Loaf', 'Bakery', 180.00, 'https://images.unsplash.com/photo-1632931057819-4eefffa8e007?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8M3x8YmFuYW5hJTIwd2FsbnV0JTIwdGVhJTIwY2FrZXxlbnwwfHwwfHx8MA%3D%3D');