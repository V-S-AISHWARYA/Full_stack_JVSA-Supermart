let internalInventory = [];
let shoppingBasket = [];
let loggedInUser = { name: '', email: '' };
let currentActiveCategory = 'All';

const DEFAULT_IMAGE = 'https://images.unsplash.com/photo-1542838132-92c53300491e?w=500&auto=format&fit=crop&q=60';

// Multi-Screen View Engine Switches
function showScreen(screenId) {
    document.querySelectorAll('.page-view').forEach(view => view.classList.add('hidden'));
    
    if (screenId === 'storefront') {
        document.getElementById('storefrontView').classList.remove('hidden');
    } else if (screenId === 'cart') {
        document.getElementById('cartView').classList.remove('hidden');
        renderNextPageCart();
    } else if (screenId === 'orders') {
        document.getElementById('ordersView').classList.remove('hidden');
        fetchUserOrderHistory();
    }
    window.scrollTo(0, 0);
}

function toggleAuthScreens(target) {
    document.getElementById('loginBox').classList.toggle('hidden', target === 'register');
    document.getElementById('registerBox').classList.toggle('hidden', target === 'login');
}

// Gateway Auth Request Pipelines
document.getElementById('loginForm').addEventListener('submit', async (e) => {
    e.preventDefault();
    const email = document.getElementById('authEmail').value.trim();
    const password = document.getElementById('authPassword').value;

    try {
        const res = await fetch('/api/auth/login', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ email, password })
        });
        const data = await res.json();
        
        if (data.success) {
            loggedInUser = { name: data.name, email: data.email };
            document.getElementById('authGateway').classList.add('hidden');
            document.getElementById('mainApplicationApp').classList.remove('hidden');
            
            document.getElementById('userGreetingField').innerHTML = `<i class="fa-regular fa-circle-user"></i> ${data.name}`;
            document.getElementById('profileNameDisplay').textContent = data.name;
            document.getElementById('profileEmailDisplay').textContent = data.email;
            
            fetchLiveCatalog();
            showScreen('storefront');
        } else {
            alert(`❌ Access Denied: ${data.message}`);
        }
    } catch (err) {
        alert("🚨 Could not reach backend server.");
    }
});

document.getElementById('registerForm').addEventListener('submit', async (e) => {
    e.preventDefault();
    const name = document.getElementById('regName').value.trim();
    const email = document.getElementById('regEmail').value.trim();
    const password = document.getElementById('regPassword').value;

    try {
        const res = await fetch('/api/auth/register', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ name, email, password })
        });
        const data = await res.json();
        if (data.success) {
            alert("🎉 Registration Complete! You can log in now.");
            toggleAuthScreens('login');
        } else {
            alert(`❌ Registration Error: ${data.message}`);
        }
    } catch (err) {
        alert("🚨 Server registration link failed.");
    }
});

// Dynamic Store Catalog Filter Engine
async function fetchLiveCatalog() {
    try {
        const res = await fetch('/api/products');
        internalInventory = await res.json();
        applyCatalogRender();
    } catch (err) {
        console.error("Failed to load store inventory catalog.", err);
    }
}

function filterCategory(category) {
    currentActiveCategory = category;
    document.querySelectorAll('.filter-pill').forEach(pill => {
        pill.classList.toggle('active', pill.textContent.trim().includes(category));
    });
    applyCatalogRender();
}

function applyCatalogRender() {
    let filtered = internalInventory;
    if (currentActiveCategory !== 'All') {
        filtered = internalInventory.filter(p => p.category.toLowerCase() === currentActiveCategory.toLowerCase());
    }
    
    const searchTerm = document.getElementById('marketSearchInput').value.toLowerCase().trim();
    if (searchTerm) {
        filtered = filtered.filter(p => p.name.toLowerCase().includes(searchTerm));
    }
    
    renderCatalogGrid(filtered);
}

function renderCatalogGrid(items) {
    const grid = document.getElementById('catalogDisplayGrid');
    grid.innerHTML = '';
    
    if (items.length === 0) {
        grid.innerHTML = `<p style="grid-column: 1/-1; text-align:center; padding: 3rem; color: gray;">No items matches your search query.</p>`;
        return;
    }

    items.forEach(item => {
        const card = document.createElement('div');
        card.className = 'product-card';
        card.innerHTML = `
            <img src="${item.image_url}" onerror="this.onerror=null; this.src='${DEFAULT_IMAGE}';" alt="${item.name}">
            <div>
                <h4 class="product-title">${item.name}</h4>
                <div class="product-meta">${item.category}</div>
            </div>
            <div class="card-action-row">
                <span class="price-tag">₹${parseFloat(item.price).toFixed(2)}</span>
                <button class="add-to-bag-btn" onclick="addToCart(${item.id}, '${item.name.replace(/'/g, "\\'")}', ${item.price}, '${item.image_url}')">ADD</button>
            </div>
        `;
        grid.appendChild(card);
    });
}

// Basket Cart Logic Processes
function addToCart(id, name, price, image_url) {
    const target = shoppingBasket.find(i => i.id === id);
    if (target) target.quantity += 1;
    else shoppingBasket.push({ id, name, price, image_url, quantity: 1 });
    updateCartIconCount();
}

function updateCartIconCount() {
    const totalCount = shoppingBasket.reduce((sum, item) => sum + item.quantity, 0);
    document.getElementById('basketSummaryCount').textContent = `${totalCount} Items`;
}

function renderNextPageCart() {
    const container = document.getElementById('cartPageListGrid');
    container.innerHTML = '';
    let runningSum = 0;

    if (shoppingBasket.length === 0) {
        container.innerHTML = `<p style="text-align:center; padding: 3rem; color: gray; font-size: 1.1rem;">Your shopping basket is empty.</p>`;
        document.getElementById('cartPageSubtotal').textContent = "₹0.00";
        return;
    }

    shoppingBasket.forEach(item => {
        runningSum += item.price * item.quantity;
        const line = document.createElement('div');
        line.className = 'cart-page-row';
        line.innerHTML = `
            <img class="cart-page-img" src="${item.image_url}" onerror="this.onerror=null; this.src='${DEFAULT_IMAGE}';">
            <div class="cart-item-details">
                <h4>${item.name}</h4>
                <p style="color: var(--text-muted); font-size: 0.9rem;">₹${parseFloat(item.price).toFixed(2)} unit price</p>
            </div>
            <div class="quantity-controller">
                <button onclick="changeQty(${item.id}, -1)">-</button>
                <span>${item.quantity}</span>
                <button onclick="changeQty(${item.id}, 1)">+</button>
            </div>
            <span style="font-weight: 800; width: 90px; text-align: right;">₹${(item.price * item.quantity).toFixed(2)}</span>
        `;
        container.appendChild(line);
    });
    
    document.getElementById('cartPageSubtotal').textContent = `₹${runningSum.toFixed(2)}`;
}

function changeQty(id, delta) {
    const item = shoppingBasket.find(i => i.id === id);
    if (item) {
        item.quantity += delta;
        if (item.quantity <= 0) {
            shoppingBasket = shoppingBasket.filter(i => i.id !== id);
        }
        updateCartIconCount();
        renderNextPageCart();
    }
}

// Final Checkouts & Payment Operations Logic
async function executeCheckoutPayment() {
    if (shoppingBasket.length === 0) return alert("Your basket is empty!");
    const totalAmountString = document.getElementById('cartPageSubtotal').textContent;

    try {
        const res = await fetch('/api/payment/checkout', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ email: loggedInUser.email, items: shoppingBasket, amountPaid: totalAmountString })
        });
        const data = await res.json();
        if (data.success) {
            alert(`🎉 Success! Your order ${data.transactionId} has been submitted successfully.\nEstimated Delivery time: ${data.deliveryTime}`);
            shoppingBasket = [];
            updateCartIconCount();
            showScreen('orders');
        }
    } catch (err) {
        alert("Transaction routing execution failed.");
    }
}

// User Profile Order Tracking Logs History Pulls
async function fetchUserOrderHistory() {
    const container = document.getElementById('ordersHistoryContainer');
    container.innerHTML = `<p style="text-align:center; padding:2rem; color:gray;">Pulling database tracking records...</p>`;
    
    try {
        const res = await fetch(`/api/orders/${loggedInUser.email}`);
        const orders = await res.json();
        container.innerHTML = '';

        if (orders.length === 0) {
            container.innerHTML = `<p style="color:var(--text-muted); text-align:center; padding:2rem;">No historical order receipts found.</p>`;
            return;
        }

        orders.forEach(order => {
            const parsedItems = JSON.parse(order.items_json);
            let summaryItemsListing = '';
            
            parsedItems.forEach(i => {
                summaryItemsListing += `
                    <div style="display:flex; justify-content:space-between; font-size:0.95rem; margin-bottom:0.4rem;">
                        <span>• ${i.name} <span style="color:var(--text-muted)">x${i.quantity}</span></span>
                        <span>₹${(i.price * i.quantity).toFixed(2)}</span>
                    </div>`;
            });

            const block = document.createElement('div');
            block.className = 'order-history-card';
            block.innerHTML = `
                <div class="order-header">
                    <span>Invoice Ref: ${order.transaction_id}</span>
                    <span style="color: var(--zepto-green);"><i class="fa-solid fa-truck-ramp-box"></i> Out for Delivery</span>
                </div>
                <p style="font-size: 0.85rem; margin-bottom: 0.8rem; color: var(--text-muted);">
                    Timestamp: ${new Date(order.order_date).toLocaleString()}
                </p>
                <div style="background:#fafafa; padding:0.75rem; border-radius:6px; margin-bottom:0.8rem;">
                    ${summaryItemsListing}
                </div>
                <p style="text-align: right; font-weight: 800; font-size:1.05rem;">Total Paid: ₹${parseFloat(order.total_amount).toFixed(2)}</p>
            `;
            container.appendChild(block);
        });
    } catch (err) {
        container.innerHTML = `<p style="color:var(--zepto-orange); text-align:center;">Could not verify order history logs.</p>`;
    }
}
// Example Server Checkout Endpoint Architecture
app.post('/api/payment/checkout', (req, res) => {
    const { email, items, amountPaid } = req.body;
    
    // 1. Generate a unique transaction id string for the invoice record
    const transactionId = 'JVSA-' + Math.floor(100000 + Math.random() * 900000);
    const deliveryTime = '10 Mins';
    
    // 2. Stringify the basket items object array so it fits inside your JSON/TEXT database field
    const itemsJson = JSON.stringify(items);
    
    // 3. Clean any currency characters (like ₹) before parsing the total numeric value
    const numericAmount = parseFloat(amountPaid.replace(/[^0-9.]/g, ''));

    const sqlQuery = `INSERT INTO orders (transaction_id, customer_email, items_json, total_amount, order_date) VALUES (?, ?, ?, ?, NOW())`;
    
    db.query(sqlQuery, [transactionId, email, itemsJson, numericAmount], (err, result) => {
        if (err) {
            console.error("❌ SQL Checkout Transaction Placement Error:", err);
            return res.status(500).json({ success: false, message: "Database logging failed." });
        }
        
        // Return a successful response back to app.js
        res.json({
            success: true,
            transactionId: transactionId,
            deliveryTime: deliveryTime
        });
    });
});

// Bind Global Search Input Real-Time Event Handlers
document.getElementById('marketSearchInput').addEventListener('input', applyCatalogRender);