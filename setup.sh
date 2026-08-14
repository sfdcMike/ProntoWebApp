#!/bin/bash

# Create Directory Structure
mkdir -p pronto-demo/css pronto-demo/js pronto-demo/assets
cd pronto-demo

# ------------------------------------------------------------------------------
# 1. CSS STYLESHEET (Includes Bug #2: Low Color Contrast)
# ------------------------------------------------------------------------------
cat << 'EOF' > css/styles.css
:root {
  --primary: #E53935;
  --primary-hover: #C62828;
  --bg: #F9FAFB;
  --card-bg: #FFFFFF;
  --text-main: #111827;
  --text-muted: #6B7280;
  --border: #E5E7EB;
}

body {
  font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
  background-color: var(--bg);
  color: var(--text-main);
  margin: 0;
  padding: 0;
}

header {
  background: var(--card-bg);
  border-bottom: 1px solid var(--border);
  padding: 1rem 2rem;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.logo {
  font-size: 1.5rem;
  font-weight: 800;
  color: var(--primary);
  text-decoration: none;
}

nav a {
  margin-left: 1.5rem;
  text-decoration: none;
  color: var(--text-main);
  font-weight: 500;
}

.container {
  max-width: 1000px;
  margin: 2rem auto;
  padding: 0 1rem;
}

.card-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
  gap: 1.5rem;
  margin-top: 1.5rem;
}

.card {
  background: var(--card-bg);
  border: 1px solid var(--border);
  border-radius: 8px;
  overflow: hidden;
  box-shadow: 0 1px 3px rgba(0,0,0,0.1);
  padding: 1rem;
}

.card img {
  width: 100%;
  height: 180px;
  object-fit: cover;
  border-radius: 6px;
}

.btn {
  display: inline-block;
  background: var(--primary);
  color: white;
  padding: 0.6rem 1.2rem;
  border-radius: 6px;
  text-decoration: none;
  border: none;
  cursor: pointer;
  font-weight: 600;
}

.btn:hover {
  background: var(--primary-hover);
}

/* BUG #2: Low Contrast Badge (Fails WCAG AA) */
.badge-promo {
  background-color: #FFFBEB;
  color: #FFA500; /* Light orange on off-white: low contrast ratio ~2.1:1 */
  font-size: 0.85rem;
  padding: 0.2rem 0.5rem;
  border-radius: 4px;
  font-weight: bold;
}

/* Modal Styling for Bug #3 */
.modal {
  display: none;
  position: fixed;
  top: 0; left: 0; width: 100%; height: 100%;
  background: rgba(0,0,0,0.5);
  justify-content: center;
  align-items: center;
}

.modal-content {
  background: white;
  padding: 2rem;
  border-radius: 8px;
  width: 90%;
  max-width: 400px;
  position: relative;
}

/* BUG #3 styling: Non-accessible close button */
.close-btn {
  position: absolute;
  top: 10px;
  right: 15px;
  font-size: 1.5rem;
  cursor: pointer;
}

/* Custom Switch for Bug #6 */
.custom-switch {
  width: 50px;
  height: 26px;
  background-color: #ccc;
  border-radius: 13px;
  position: relative;
  cursor: pointer;
  display: inline-block;
}

.custom-switch.active {
  background-color: #10B981;
}

.custom-switch-handle {
  width: 22px;
  height: 22px;
  background-color: white;
  border-radius: 50%;
  position: absolute;
  top: 2px;
  left: 2px;
  transition: 0.2s;
}

.custom-switch.active .custom-switch-handle {
  left: 26px;
}
EOF

# ------------------------------------------------------------------------------
# 2. JAVASCRIPT LOGIC
# ------------------------------------------------------------------------------
cat << 'EOF' > js/app.js
function openModal() {
  document.getElementById('promoModal').style.display = 'flex';
}

function closeModal() {
  document.getElementById('promoModal').style.display = 'none';
}

function toggleStoreStatus() {
  const switchEl = document.getElementById('store-switch');
  const labelEl = document.getElementById('store-status-text');
  switchEl.classList.toggle('active');
  
  if (switchEl.classList.contains('active')) {
    labelEl.textContent = 'Accepting Orders';
  } else {
    labelEl.textContent = 'Store Paused';
  }
}

function updateTrackerStatus() {
  const statusBox = document.getElementById('status-update');
  const statuses = [
    "Order Received by Kitchen",
    "Chef is preparing your meal...",
    "Driver assigned: Alex (Toyota Prius)",
    "Driver is on the way!",
    "Order Delivered! Enjoy your meal."
  ];
  let step = 0;
  setInterval(() => {
    step = (step + 1) % statuses.length;
    if (statusBox) {
      statusBox.textContent = statuses[step];
    }
  }, 4000);
}

document.addEventListener('DOMContentLoaded', () => {
  if (document.getElementById('status-update')) {
    updateTrackerStatus();
  }
});
EOF

# ------------------------------------------------------------------------------
# 3. HOME PAGE: index.html (Contains Bugs #5, #7, #8)
# ------------------------------------------------------------------------------
cat << 'EOF' > index.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Pronto - Fast Local Delivery</title>
  <link rel="stylesheet" href="css/styles.css">
</head>
<body>
  <header>
    <a href="index.html" class="logo">🚀 Pronto</a>
    <nav>
      <a href="index.html">Home</a>
      <a href="menu.html">Menu</a>
      <a href="tracker.html">Tracker</a>
      <a href="dashboard.html">Merchant Portal</a>
      
      <!-- BUG #5: Unlabeled icon button for cart -->
      <button class="btn" style="background:none; border:none; padding:0; margin-left:1rem; cursor:pointer;">
        <svg width="24" height="24" fill="none" stroke="#111827" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 3h2l.4 2M7 13h10l4-8H5.4M7 13L5.4 5M7 13l-2.293 2.293c-.63.63-.184 1.707.707 1.707H17m0 0a2 2 0 100 4 2 2 0 000-4zm-8 0a2 2 0 100 4 2 2 0 000-4z"></path>
        </svg>
      </button>
    </nav>
  </header>

  <main class="container">
    <h1>Featured Restaurants</h1>
    
    <!-- BUG #8: Hero image missing alt text -->
    <div style="margin-bottom: 2rem;">
      <img src="https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=1000&q=80" style="width:100%; height:250px; object-fit:cover; border-radius:8px;">
    </div>

    <div class="card-grid">
      <div class="card">
        <h3>Mario's Authentic Pasta</h3>
        <p>Italian • 20-30 min</p>
        <!-- BUG #7: Generic link text without aria context -->
        <a href="menu.html" class="btn">View Details</a>
      </div>

      <div class="card">
        <h3>Taco Fiesta</h3>
        <p>Mexican • 15-25 min</p>
        <!-- BUG #7: Generic link text without aria context -->
        <a href="menu.html" class="btn">View Details</a>
      </div>

      <div class="card">
        <h3>Green Bowl Co.</h3>
        <p>Healthy • 10-20 min</p>
        <!-- BUG #7: Generic link text without aria context -->
        <a href="menu.html" class="btn">View Details</a>
      </div>
    </div>
  </main>

  <script src="js/app.js"></script>
</body>
</html>
EOF

# ------------------------------------------------------------------------------
# 4. MENU PAGE: menu.html (Contains Bugs #2, #3)
# ------------------------------------------------------------------------------
cat << 'EOF' > menu.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Pronto - Mario's Authentic Pasta</title>
  <link rel="stylesheet" href="css/styles.css">
</head>
<body>
  <header>
    <a href="index.html" class="logo">🚀 Pronto</a>
    <nav>
      <a href="index.html">Home</a>
      <a href="menu.html">Menu</a>
      <a href="checkout.html">Checkout</a>
    </nav>
  </header>

  <main class="container">
    <h2>Mario's Authentic Pasta</h2>
    <button class="btn" onclick="openModal()" style="margin-bottom: 1rem;">View Today's Promo</button>

    <div class="card-grid">
      <div class="card">
        <h3>Spaghetti Carbonara</h3>
        <!-- BUG #2: Low contrast price badge -->
        <p><span class="badge-promo">$14.99 - Chef's Special</span></p>
        <p>Rich creamy sauce with pancetta and fresh parmesan.</p>
        <a href="checkout.html" class="btn">Add to Order</a>
      </div>
    </div>
  </main>

  <!-- BUG #3: Promo Modal missing keyboard traps, esc key, and aria-label on close button -->
  <div id="promoModal" class="modal">
    <div class="modal-content">
      <span class="close-btn" onclick="closeModal()">✕</span>
      <h3>15% Off Your First Order!</h3>
      <p>Use code <strong>PRONTO15</strong> at checkout.</p>
    </div>
  </div>

  <script src="js/app.js"></script>
</body>
</html>
EOF

# ------------------------------------------------------------------------------
# 5. CHECKOUT PAGE: checkout.html (Contains Bug #1)
# ------------------------------------------------------------------------------
cat << 'EOF' > checkout.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Pronto - Checkout</title>
  <link rel="stylesheet" href="css/styles.css">
</head>
<body>
  <header>
    <a href="index.html" class="logo">🚀 Pronto</a>
  </header>

  <main class="container" style="max-width: 500px;">
    <h2>Complete Your Order</h2>
    
    <form style="display:flex; flex-direction:column; gap: 1rem;">
      <h3>Payment Details</h3>
      
      <!-- BUG #1: Inputs rely solely on placeholders; missing explicit <label> tags -->
      <input type="text" id="card-name" placeholder="Cardholder Name" style="padding:0.8rem; border:1px solid var(--border); border-radius:6px;">
      <input type="text" id="card-number" placeholder="Card Number (16 digits)" style="padding:0.8rem; border:1px solid var(--border); border-radius:6px;">
      
      <div style="display:flex; gap: 1rem;">
        <input type="text" id="card-exp" placeholder="MM/YY" style="flex:1; padding:0.8rem; border:1px solid var(--border); border-radius:6px;">
        <input type="text" id="card-cvv" placeholder="CVV" style="flex:1; padding:0.8rem; border:1px solid var(--border); border-radius:6px;">
      </div>

      <a href="tracker.html" class="btn" style="text-align:center; margin-top:1rem;">Place Order ($14.99)</a>
    </form>
  </main>
</body>
</html>
EOF

# ------------------------------------------------------------------------------
# 6. TRACKER PAGE: tracker.html (Contains Bug #4)
# ------------------------------------------------------------------------------
cat << 'EOF' > tracker.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Pronto - Order Tracker</title>
  <link rel="stylesheet" href="css/styles.css">
</head>
<body>
  <header>
    <a href="index.html" class="logo">🚀 Pronto</a>
  </header>

  <main class="container" style="text-align: center;">
    <h2>Live Order Status</h2>
    <p>Order #PR-8921</p>

    <!-- BUG #4: Dynamic status div is missing aria-live="polite" -->
    <div style="background: white; border: 1px solid var(--border); padding: 2rem; border-radius: 8px; margin-top: 1rem;">
      <p id="status-update" style="font-size: 1.25rem; font-weight: 600; color: var(--primary);">
        Connecting to store...
      </p>
    </div>
  </main>

  <script src="js/app.js"></script>
</body>
</html>
EOF

# ------------------------------------------------------------------------------
# 7. MERCHANT DASHBOARD: dashboard.html (Contains Bug #6)
# ------------------------------------------------------------------------------
cat << 'EOF' > dashboard.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Pronto - Merchant Portal</title>
  <link rel="stylesheet" href="css/styles.css">
</head>
<body>
  <header>
    <a href="index.html" class="logo">🚀 Pronto Merchant</a>
  </header>

  <main class="container">
    <h2>Mario's Authentic Pasta - Control Panel</h2>

    <div class="card" style="display:flex; justify-content:space-between; align-items:center; margin-top:1.5rem;">
      <div>
        <h3 style="margin:0;">Store Status</h3>
        <p id="store-status-text" style="margin:0.2rem 0 0 0; color:var(--text-muted);">Accepting Orders</p>
      </div>

      <!-- BUG #6: Non-semantic <div> used as toggle instead of <button role="switch"> or input checkbox -->
      <div id="store-switch" class="custom-switch active" onclick="toggleStoreStatus()">
        <div class="custom-switch-handle"></div>
      </div>
    </div>
  </main>

  <script src="js/app.js"></script>
</body>
</html>
EOF

# ------------------------------------------------------------------------------
# 8. DEMO DRIVER CHEAT SHEET
# ------------------------------------------------------------------------------
cat << 'EOF' > README.md
# Pronto Demo Codebase (Dreamforce Code Channels)

This repository contains intentional accessibility bugs designed to trigger realistic Salesforce Cases.

## Case to Bug Mapping Cheat Sheet

| Salesforce Case Title | Target File | Bug Description | Expected Fix |
|---|---|---|---|
| **Case #101:** Screen reader user cannot fill out payment form | `checkout.html` | Payment `<input>` tags lack associated `<label>` tags. | Add explicit `<label for="...">` elements for each input. |
| **Case #102:** Menu promo text fails accessibility contrast check | `css/styles.css` | `.badge-promo` uses low-contrast orange (`#FFA500`) on white (`#FFFBEB`). | Update color variable to high-contrast `#B45309` or `#9A3412`. |
| **Case #103:** Visually impaired user trapped in offer popup | `menu.html` | Modal close `<span>` lacks `aria-label`, `tabindex="0"`, and keyboard handlers. | Convert to `<button aria-label="Close modal">` & add ESC key listener. |
| **Case #104:** Screen reader doesn't announce driver status updates | `tracker.html` | Dynamic `#status-update` container lacks `aria-live` attribute. | Add `aria-live="polite"` to the status container `<p>`. |
| **Case #105:** Unlabeled navigation button in header | `index.html` | Cart `<button>` contains raw `<svg>` with no text or aria label. | Add `aria-label="Shopping Cart"` to the button. |
| **Case #106:** Restaurant owner unable to toggle store status via keyboard | `dashboard.html` | Store toggle switch built using non-semantic `<div>` with `onclick`. | Refactor to `<button role="switch" aria-checked="true">` with keyboard handler. |
| **Case #107:** Screen reader reads identical "View Details" links | `index.html` | Restaurant card links say generic "View Details". | Add unique `aria-label="View details for [Restaurant Name]"`. |
| **Case #108:** Missing alternative text on promotional images | `index.html` | Banner `<img>` missing `alt` attribute. | Add descriptive `alt="Assorted fresh pasta dishes and salad spread"`. |
EOF

echo "Done! Pronto codebase generated in directory: pronto-demo"