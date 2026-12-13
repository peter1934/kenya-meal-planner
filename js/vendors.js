function getVendors() {
  const stored = localStorage.getItem("tupikesmart_vendors");
  const demoVendors = stored ? JSON.parse(stored) : DEFAULT_VENDORS;
  if (!stored) localStorage.setItem("tupikesmart_vendors", JSON.stringify(DEFAULT_VENDORS));
  return [...demoVendors, ...(window.databaseVendors || [])];
}

function renderVendors(filterText = "") {
  const grid = document.getElementById("vendorsGrid");
  const vendors = getVendors();
  const statusMessage = window.databaseVendorError
    ? `<p class="empty-state">${escapeHtml(window.databaseVendorError)}</p>`
    : "";

  const filtered = vendors.filter(v => {
    const text = filterText.toLowerCase();
    return (
      v.name.toLowerCase().includes(text) ||
      v.location.toLowerCase().includes(text) ||
      v.county.toLowerCase().includes(text) ||
      v.products.toLowerCase().includes(text)
    );
  });

  if (filtered.length === 0) {
    grid.innerHTML = `${statusMessage}<p class="empty-state">No vendors found. Try a different search or register a new vendor.</p>`;
    return;
  }

  grid.innerHTML = `${statusMessage}${filtered.map(v => `
    <div class="vendor-card">
      <h3>${escapeHtml(v.name)}</h3>
      <div class="vendor-meta">
        📍 ${escapeHtml(v.location)}, ${escapeHtml(v.county)}<br>
        👤 ${escapeHtml(v.owner)} · 📞 ${escapeHtml(v.phone)}
      </div>
      <div class="vendor-products">
        <strong>Products:</strong> ${escapeHtml(v.products)}
      </div>
      <div class="vendor-meta">
        Delivery: ${v.delivery === "yes" ? "✅ Yes" : v.delivery === "limited" ? "⚠️ Limited areas" : "❌ No"}
      </div>
      <div class="vendor-actions">
        <button class="btn btn-primary btn-sm" type="button" data-place-order="${escapeHtml(v.id)}">Place Order</button>
        <a href="tel:${encodeURIComponent(String(v.phone).replace(/[^\d+]/g, ""))}" class="btn btn-secondary btn-sm">Call</a>
      </div>
    </div>
  `).join("")}`;
}

async function loadDatabaseVendors() {
  try {
    const data = await api("vendors");
    window.databaseVendors = data.vendors.map(vendor => ({
      ...vendor,
      id: `db-${Number(vendor.id)}`,
      databaseId: Number(vendor.id),
    }));
    window.databaseVendorError = "";
  } catch (error) {
    window.databaseVendors = [];
    window.databaseVendorError = `Database vendors unavailable: ${error.message}`;
  }
  renderVendors(document.getElementById("vendorSearch").value);
}

async function placeOrder(vendorId) {
  const vendors = getVendors();
  const vendor = vendors.find(v => v.id === vendorId);
  if (!vendor) return;

  const shopping = window.currentShoppingList;
  if (!shopping || shopping.items.length === 0) {
    alert("Please generate a meal plan and shopping list first.");
    return;
  }
  const orderItems = shopping.items.filter(item => !item.checked);
  if (orderItems.length === 0) {
    alert("All shopping list items are already marked as purchased.");
    return;
  }
  const orderTotal = orderItems.reduce((sum, item) => sum + item.total, 0);

  if (vendor.databaseId) {
    if (!requireLogin()) return;
    try {
      const response = await api("place-order", {
        method: "POST",
        body: JSON.stringify({
          vendorId: vendor.databaseId,
          items: orderItems,
        }),
      });
      alert(`${response.message}\n\nEstimated total: KES ${Number(response.total).toLocaleString()}`);
    } catch (error) {
      alert(error.message);
    }
    return;
  }

  const order = {
    id: "ord" + Date.now(),
    vendorId: vendor.id,
    vendorName: vendor.name,
    phone: vendor.phone,
    items: orderItems,
    total: orderTotal,
    date: new Date().toLocaleString("en-KE"),
    status: "Pending (Simulated)"
  };

  const orders = JSON.parse(localStorage.getItem("tupikesmart_orders") || "[]");
  orders.push(order);
  localStorage.setItem("tupikesmart_orders", JSON.stringify(orders));

  alert(`Order placed with ${vendor.name}!\n\nTotal: KES ${orderTotal.toLocaleString()}\n\nThis is a simulated order for the project demonstration.`);
}

async function handleVendorRegistration(e) {
  e.preventDefault();
  if (!requireLogin()) return;
  const message = document.getElementById("vendorRegisterMessage");
  message.textContent = "";
  try {
    const response = await api("register-vendor", {
      method: "POST",
      body: JSON.stringify({
        businessName: document.getElementById("vendorName").value.trim(),
        ownerName: document.getElementById("ownerName").value.trim(),
        phone: document.getElementById("phone").value.trim(),
        county: document.getElementById("county").value,
        location: document.getElementById("location").value.trim(),
        products: document.getElementById("products").value.trim(),
        delivery: document.getElementById("delivery").value,
      }),
    });
    document.getElementById("vendorForm").reset();
    document.getElementById("registerSuccess").classList.remove("hidden");
    document.getElementById("registerSuccess").textContent = `${response.message}.`;
    const session = await api("current");
    setCurrentUser(session.user);
  } catch (error) {
    message.textContent = error.message;
  }
}