let currentUser = null;
let csrfToken = null;

async function api(action, options = {}, params = {}) {
  const search = new URLSearchParams({ action, ...params });
  const method = (options.method || "GET").toUpperCase();
  const headers = { ...(options.headers || {}) };
  if (options.body !== undefined) headers["Content-Type"] = "application/json";
  if (method === "POST") {
    headers["X-CSRF-Token"] = await getCsrfToken();
  }

  const response = await fetch(`api.php?${search.toString()}`, {
    credentials: "same-origin",
    ...options,
    method,
    headers,
  });
  let data;
  try {
    data = await response.json();
  } catch {
    throw new Error("The server returned an invalid response.");
  }
  if (typeof data.csrfToken === "string") csrfToken = data.csrfToken;
  if (!response.ok) throw new Error(data.error || "Request failed");
  return data;
}

async function getCsrfToken() {
  if (csrfToken) return csrfToken;
  const response = await fetch("api.php?action=csrf", { credentials: "same-origin" });
  let data;
  try {
    data = await response.json();
  } catch {
    throw new Error("Could not verify this request. Refresh the page and try again.");
  }
  if (!response.ok || typeof data.csrfToken !== "string") {
    throw new Error(data.error || "Could not verify this request. Refresh the page and try again.");
  }
  csrfToken = data.csrfToken;
  return csrfToken;
}

document.addEventListener("DOMContentLoaded", () => {
  initAuth();
});

async function initAuth() {
  const loginTab = document.getElementById("loginTab");
  const registerTab = document.getElementById("registerTab");
  const loginForm = document.getElementById("loginForm");
  const registerForm = document.getElementById("registerForm");
  initInventoryForm();
  initAdminTools();
  initVendorTools();

  loginTab.addEventListener("click", () => {
    loginTab.classList.add("active");
    registerTab.classList.remove("active");
    loginForm.classList.remove("hidden");
    registerForm.classList.add("hidden");
  });

  registerTab.addEventListener("click", () => {
    registerTab.classList.add("active");
    loginTab.classList.remove("active");
    registerForm.classList.remove("hidden");
    loginForm.classList.add("hidden");
  });

  registerForm.addEventListener("submit", async event => {
    event.preventDefault();
    await submitAuth("register", {
      name: document.getElementById("registerName").value.trim(),
      email: document.getElementById("registerEmail").value.trim(),
      password: document.getElementById("registerPassword").value,
    });
  });

  loginForm.addEventListener("submit", async event => {
    event.preventDefault();
    await submitAuth("login", {
      email: document.getElementById("loginEmail").value.trim(),
      password: document.getElementById("loginPassword").value,
    });
  });

  document.getElementById("logoutBtn").addEventListener("click", async () => {
    try {
      await api("logout", { method: "POST", body: "{}" });
      setCurrentUser(null);
    } catch (error) {
      document.getElementById("authMessage").textContent = error.message;
    }
  });

  try {
    const data = await api("current");
    setCurrentUser(data.user);
  } catch (error) {
    setCurrentUser(null);
    document.getElementById("authMessage").textContent = error.message;
  }
}

async function submitAuth(action, body) {
  const message = document.getElementById("authMessage");
  message.style.color = "var(--muted)";
  message.textContent = "Please wait...";
  try {
    const data = await api(action, { method: "POST", body: JSON.stringify(body) });
    setCurrentUser(data.user);
    message.style.color = "var(--success)";
    message.textContent = action === "register" ? "Account created successfully." : "Login successful.";
  } catch (error) {
    message.style.color = "var(--danger)";
    message.textContent = error.message;
  }
}

function setCurrentUser(user) {
  currentUser = user;
  const authCard = document.getElementById("authCard");
  const savedCard = document.getElementById("savedCard");
  const accountNav = document.getElementById("accountNav");
  const adminTools = document.getElementById("adminTools");
  const vendorTools = document.getElementById("vendorTools");

  if (user) {
    authCard.classList.add("hidden");
    savedCard.classList.remove("hidden");
    accountNav.textContent = "My Account";
    document.getElementById("accountName").textContent = user.name;
    document.getElementById("accountEmail").textContent = user.email;
    if (Array.isArray(user.limitations)) {
      document.querySelectorAll('input[name="limitations"]').forEach(input => {
        input.checked = user.limitations.includes(input.value);
      });
    }
    if (typeof user.medicalNotes === "string") {
      document.getElementById("medicalNotes").value = user.medicalNotes;
    }
    if (user.role === "admin") {
      adminTools.classList.remove("hidden");
      loadAdminDashboard();
    } else {
      adminTools.classList.add("hidden");
    }
    if (user.role === "vendor") {
      vendorTools.classList.remove("hidden");
      loadVendorOrders();
    } else {
      vendorTools.classList.add("hidden");
    }
    loadSavedData();
  } else {
    window.currentInventoryItems = [];
    adminTools.classList.add("hidden");
    vendorTools.classList.add("hidden");
    authCard.classList.remove("hidden");
    savedCard.classList.add("hidden");
    accountNav.textContent = "Login";
  }
}

async function saveCurrentPreferences() {
  if (!currentUser) return;
  try {
    await api("preferences", {
      method: "POST",
      body: JSON.stringify({
        limitations: window.currentLimitations,
        notes: window.currentMedicalNotes,
      }),
    });
  } catch (error) {
    document.getElementById("accountMessage").textContent = `Could not save your preferences: ${error.message}`;
  }
}

async function saveCurrentPlan() {
  if (!requireLogin()) return;
  try {
    await api("save-plan", {
      method: "POST",
      body: JSON.stringify({
        title: `${window.currentDurationDays}-day plan - ${new Date().toLocaleDateString("en-KE")}`,
        plan: {
          days: window.currentPlan,
          adults: window.currentAdults,
          children: window.currentChildren,
          servings: window.currentServings,
          durationDays: window.currentDurationDays,
          mealsPerDay: window.currentMealsPerDay,
          pantryIngredients: window.currentPantryIngredients,
          appliances: window.currentAppliances,
          limitations: window.currentLimitations,
          medicalNotes: window.currentMedicalNotes,
        },
        budget: window.currentBudget,
        people: window.currentAdults + window.currentChildren,
        market: window.currentMarket,
      }),
    });
    alert("Weekly meal plan saved.");
    loadSavedData();
  } catch (error) {
    alert(error.message);
  }
}

async function saveCurrentRecipe(dayIndex, mealType) {
  const recipe = window.currentPlan && window.currentPlan[dayIndex]
    ? window.currentPlan[dayIndex][mealType]
    : null;
  return saveRecipeToAccount(recipe);
}

async function saveCatalogRecipe(recipeId) {
  const recipe = RECIPES.find(item => item.id === recipeId);
  if (!recipe) return;
  return saveRecipeToAccount(recipe);
}

async function saveRecipeToAccount(recipe) {
  if (!requireLogin() || !recipe) return;
  try {
    await api("save-recipe", {
      method: "POST",
      body: JSON.stringify({ recipe }),
    });
    alert("Recipe saved to your account.");
    loadSavedData();
  } catch (error) {
    alert(error.message);
  }
}

async function searchSavedRecipes(query) {
  if (!currentUser) return null;
  const data = await api("search-recipes", {}, { q: query });
  return data.recipes;
}

async function searchCatalogRecipes(query) {
  const data = await api("search-catalog", {}, { q: query });
  return data.recipes;
}

async function saveCurrentShoppingList() {
  if (!requireLogin()) return;
  try {
    await api("save-shopping", {
      method: "POST",
      body: JSON.stringify({
        title: `Shopping list - ${new Date().toLocaleDateString("en-KE")}`,
        list: window.currentShoppingList,
        budget: window.currentBudget,
      }),
    });
    alert("Shopping list saved.");
    loadSavedData();
  } catch (error) {
    alert(error.message);
  }
}

function requireLogin() {
  if (currentUser) return true;
  document.querySelectorAll(".nav-links a").forEach(link => link.classList.remove("active"));
  document.querySelector('[data-page="account"]').classList.add("active");
  showPage("account");
  alert("Please login or create an account first.");
  return false;
}

async function loadSavedData() {
  if (!currentUser) return;
  try {
    const data = await api("saved");
    renderSavedRecipes(data.recipes);
    renderSavedPlans(data.plans);
    renderSavedShopping(data.shoppingLists);
    await loadInventory();
    await loadMyOrders();
  } catch (error) {
    document.getElementById("accountMessage").textContent = `Could not load saved data: ${error.message}`;
  }
}

function initInventoryForm() {
  const ingredientSelect = document.getElementById("inventoryIngredient");
  ingredientSelect.innerHTML += Object.entries(INGREDIENTS)
    .sort(([, first], [, second]) => first.name.localeCompare(second.name))
    .map(([id, ingredient]) => `<option value="${escapeHtml(id)}">${escapeHtml(ingredient.name)}</option>`)
    .join("");

  ingredientSelect.addEventListener("change", () => {
    const ingredient = INGREDIENTS[ingredientSelect.value];
    document.getElementById("inventoryUnit").value = ingredient ? ingredient.unit : "";
  });

  document.getElementById("inventoryForm").addEventListener("submit", async event => {
    event.preventDefault();
    const ingredientId = ingredientSelect.value;
    const ingredient = INGREDIENTS[ingredientId];
    if (!ingredient) return;
    try {
      await api("save-inventory-item", {
        method: "POST",
        body: JSON.stringify({
          ingredientId,
          quantity: document.getElementById("inventoryQuantity").value,
          unit: ingredient.unit,
          expiresOn: document.getElementById("inventoryExpiry").value,
          note: document.getElementById("inventoryNote").value,
        }),
      });
      event.target.reset();
      document.getElementById("inventoryUnit").value = "";
      await loadInventory();
    } catch (error) {
      document.getElementById("accountMessage").textContent = `Could not save pantry item: ${error.message}`;
    }
  });

  document.getElementById("inventoryItems").addEventListener("click", async event => {
    const button = event.target.closest("[data-delete-inventory]");
    if (!button) return;
    try {
      await api("delete-inventory-item", {
        method: "POST",
        body: JSON.stringify({ id: Number(button.dataset.deleteInventory) }),
      });
      await loadInventory();
    } catch (error) {
      document.getElementById("accountMessage").textContent = `Could not delete pantry item: ${error.message}`;
    }
  });
}

async function loadInventory() {
  if (!currentUser) return;
  const container = document.getElementById("inventoryItems");
  window.currentInventoryItems = [];
  try {
    const data = await api("inventory");
    window.currentInventoryItems = data.items;
    renderInventory(data.items);
  } catch (error) {
    container.innerHTML = `<p class="empty-state">Could not load pantry inventory: ${escapeHtml(error.message)}. If upgrading an existing database, import the updated database/setup.sql.</p>`;
  }
}

async function loadMyOrders() {
  const container = document.getElementById("savedOrders");
  try {
    const data = await api("my-orders");
    if (!data.orders.length) {
      container.innerHTML = '<p class="empty-state">No vendor order requests yet.</p>';
      return;
    }
    container.innerHTML = data.orders.map(order => {
      const items = parseJsonField(order.items_data);
      const summary = Array.isArray(items)
        ? items.map(item => `${item.quantity} ${item.unit} ${item.name}`).join(", ")
        : "Order details unavailable.";
      return `
        <div class="saved-item">
          <div>
            <strong>${escapeHtml(order.vendor_name)} · ${escapeHtml(order.status)}</strong>
            <div class="vendor-meta">${escapeHtml(order.created_at)} · Estimate KES ${Number(order.total_amount).toLocaleString()}</div>
            <div class="vendor-meta">${escapeHtml(summary)}</div>
          </div>
          <a class="btn btn-secondary btn-sm" href="tel:${encodeURIComponent(String(order.phone).replace(/[^\d+]/g, ""))}">Contact vendor</a>
        </div>
      `;
    }).join("");
  } catch (error) {
    container.innerHTML = `<p class="empty-state">Could not load orders: ${escapeHtml(error.message)}</p>`;
  }
}

function renderInventory(items) {
  const container = document.getElementById("inventoryItems");
  if (!items.length) {
    container.innerHTML = '<p class="empty-state">No pantry items recorded yet.</p>';
    return;
  }

  const today = new Date();
  today.setHours(0, 0, 0, 0);
  container.innerHTML = items.map(item => {
    const ingredient = INGREDIENTS[item.ingredient_id];
    const name = ingredient ? ingredient.name : item.ingredient_id;
    let expiryLabel = "No expiry date recorded";
    if (item.expires_on) {
      const expiry = new Date(`${item.expires_on}T00:00:00`);
      const daysRemaining = Math.ceil((expiry - today) / 86400000);
      expiryLabel = daysRemaining < 0
        ? `Expired ${escapeHtml(item.expires_on)}`
        : daysRemaining <= 3
          ? `Expires soon: ${escapeHtml(item.expires_on)}`
          : `Expires ${escapeHtml(item.expires_on)}`;
    }
    return `
      <div class="saved-item">
        <div>
          <strong>${escapeHtml(name)}</strong>
          <div class="vendor-meta">${escapeHtml(item.quantity)} ${escapeHtml(item.unit)} · ${expiryLabel}</div>
          ${item.note ? `<div class="vendor-meta">${escapeHtml(item.note)}</div>` : ""}
        </div>
        <button class="btn btn-secondary btn-sm" type="button" data-delete-inventory="${Number(item.id)}">Remove</button>
      </div>
    `;
  }).join("");
}

function initAdminTools() {
  document.getElementById("refreshAdminBtn").addEventListener("click", loadAdminDashboard);
  document.getElementById("adminVendorList").addEventListener("click", async event => {
    const button = event.target.closest("[data-review-vendor]");
    if (!button) return;
    try {
      await api("review-vendor", {
        method: "POST",
        body: JSON.stringify({
          vendorId: Number(button.dataset.reviewVendor),
          status: button.dataset.reviewStatus,
        }),
      });
      await loadAdminDashboard();
    } catch (error) {
      document.getElementById("adminMessage").textContent = error.message;
    }
  });
}

async function loadAdminDashboard() {
  if (!currentUser || currentUser.role !== "admin") return;
  const message = document.getElementById("adminMessage");
  message.textContent = "Loading dashboard...";
  try {
    const [dashboard, vendors] = await Promise.all([
      api("admin-dashboard"),
      api("admin-vendors"),
    ]);
    const summary = dashboard.summary;
    document.getElementById("adminSummary").innerHTML = `
      <p>Users: ${Number(summary.users)} · Pending vendors: ${Number(summary.pendingVendors)}
      · Approved vendors: ${Number(summary.approvedVendors)} · Orders: ${Number(summary.orders)}</p>
    `;
    renderAdminVendors(vendors.vendors);
    message.textContent = "";
  } catch (error) {
    message.textContent = `Could not load administrator data: ${error.message}`;
  }
}

function renderAdminVendors(vendors) {
  const container = document.getElementById("adminVendorList");
  if (!vendors.length) {
    container.innerHTML = '<p class="empty-state">No vendor applications yet.</p>';
    return;
  }
  container.innerHTML = vendors.map(vendor => `
    <div class="saved-item">
      <div>
        <strong>${escapeHtml(vendor.business_name)}</strong>
        <div class="vendor-meta">${escapeHtml(vendor.owner_name)} · ${escapeHtml(vendor.county)} · ${escapeHtml(vendor.location)}</div>
        <div class="vendor-meta">${escapeHtml(vendor.phone)} · ${escapeHtml(vendor.status)}</div>
      </div>
      ${vendor.status === "pending" ? `
        <div>
          <button class="btn btn-primary btn-sm" type="button" data-review-vendor="${Number(vendor.id)}" data-review-status="approved">Approve</button>
          <button class="btn btn-secondary btn-sm" type="button" data-review-vendor="${Number(vendor.id)}" data-review-status="rejected">Reject</button>
        </div>
      ` : ""}
    </div>
  `).join("");
}

function initVendorTools() {
  document.getElementById("refreshVendorOrdersBtn").addEventListener("click", loadVendorOrders);
  document.getElementById("vendorOrders").addEventListener("click", async event => {
    const button = event.target.closest("[data-order-update]");
    if (!button) return;
    const select = document.querySelector(`[data-order-status="${button.dataset.orderUpdate}"]`);
    try {
      await api("update-vendor-order", {
        method: "POST",
        body: JSON.stringify({
          orderId: Number(button.dataset.orderUpdate),
          status: select.value,
        }),
      });
      await loadVendorOrders();
    } catch (error) {
      document.getElementById("vendorMessage").textContent = error.message;
    }
  });
}

async function loadVendorOrders() {
  if (!currentUser || currentUser.role !== "vendor") return;
  const message = document.getElementById("vendorMessage");
  message.textContent = "Loading vendor orders...";
  try {
    const data = await api("vendor-orders");
    renderVendorOrders(data.orders);
    message.textContent = "";
  } catch (error) {
    document.getElementById("vendorOrders").innerHTML =
      `<p class="empty-state">${escapeHtml(error.message)}</p>`;
    message.textContent = "";
  }
}

function renderVendorOrders(orders) {
  const container = document.getElementById("vendorOrders");
  if (!orders.length) {
    container.innerHTML = '<p class="empty-state">No customer orders yet.</p>';
    return;
  }
  const transitions = {
    pending: ["accepted", "cancelled"],
    accepted: ["preparing", "cancelled"],
    preparing: ["ready", "cancelled"],
    ready: ["completed", "cancelled"],
    completed: [],
    cancelled: [],
  };
  container.innerHTML = orders.map(order => {
    const items = parseJsonField(order.items_data);
    const summary = Array.isArray(items)
      ? items.map(item => `${item.quantity} ${item.unit} ${item.name}`).join(", ")
      : "Order details unavailable.";
    const statuses = [order.status, ...(transitions[order.status] || [])];
    return `
      <div class="saved-item">
        <div>
          <strong>Order #${Number(order.id)} · ${escapeHtml(order.status)}</strong>
          <div class="vendor-meta">${escapeHtml(order.created_at)} · Estimated KES ${Number(order.total_amount).toLocaleString()}</div>
          <div class="vendor-meta">${escapeHtml(summary)}</div>
        </div>
        <div>
          <label class="sr-only" for="orderStatus${Number(order.id)}">Update order status</label>
          <select id="orderStatus${Number(order.id)}" data-order-status="${Number(order.id)}">
            ${statuses.map(status => `<option value="${escapeHtml(status)}" ${status === order.status ? "selected" : ""}>${escapeHtml(status)}</option>`).join("")}
          </select>
          <button class="btn btn-secondary btn-sm" type="button" data-order-update="${Number(order.id)}">Update</button>
        </div>
      </div>
    `;
  }).join("");
}

function renderSavedRecipes(recipes) {
  const container = document.getElementById("savedRecipes");
  if (!recipes.length) {
    container.innerHTML = '<p class="empty-state">No saved recipes yet. Save a meal from your plan.</p>';
    return;
  }
  container.innerHTML = recipes.map(row => {
    const recipe = parseJsonField(row.recipe_data);
    const ingredients = Array.isArray(recipe.ingredients)
      ? recipe.ingredients.map(item => {
        const ingredientId = item.id || item.name;
        const detail = window.INGREDIENTS && window.INGREDIENTS[ingredientId];
        const name = detail ? detail.name : item.name || ingredientId;
        const unit = item.unit || (detail ? detail.unit : "");
        return `${item.qty}${unit ? ` ${unit}` : ""} ${name}`;
      }).join(", ")
      : "";
    return `
      <div class="saved-item">
        <div>
          <strong>${escapeHtml(row.title)}</strong>
          <div class="vendor-meta">Serves ${escapeHtml(recipe.servings || "—")}${recipe.notes ? ` · ${escapeHtml(recipe.notes)}` : ""}</div>
          <div class="vendor-meta">${escapeHtml(ingredients)}</div>
          <div class="vendor-meta">${escapeHtml(row.created_at)}</div>
        </div>
      </div>
    `;
  }).join("");
}

function parseJsonField(value) {
  if (typeof value !== "string") return value;
  try {
    return JSON.parse(value);
  } catch {
    return value;
  }
}

function renderSavedPlans(plans) {
  const container = document.getElementById("savedPlans");
  if (!plans.length) {
    container.innerHTML = '<p class="empty-state">No saved meal plans yet.</p>';
    return;
  }
  container.innerHTML = plans.map(plan => `
    <div class="saved-item">
      <div>
        <strong>${escapeHtml(plan.title)}</strong>
        <div class="vendor-meta">${escapeHtml(plan.created_at)} · KES ${Number(plan.budget).toLocaleString()} · ${describeSavedHousehold(plan)}</div>
      </div>
      <button class="btn btn-secondary btn-sm" type="button" onclick='loadSavedPlan(${plan.id})'>View</button>
    </div>
  `).join("");
  window.savedPlansCache = plans;
}

function describeSavedHousehold(planRow) {
  const savedPlan = parseJsonField(planRow.plan_data);
  if (savedPlan && !Array.isArray(savedPlan) && Number.isInteger(Number(savedPlan.adults)) && Number.isInteger(Number(savedPlan.children))) {
    return `${savedPlan.adults} adults, ${savedPlan.children} children`;
  }
  return `${escapeHtml(planRow.people)} people`;
}

function renderSavedShopping(lists) {
  const container = document.getElementById("savedShoppingLists");
  if (!lists.length) {
    container.innerHTML = '<p class="empty-state">No saved shopping lists yet.</p>';
    return;
  }
  container.innerHTML = lists.map(list => `
    <div class="saved-item">
      <div>
        <strong>${escapeHtml(list.title)}</strong>
        <div class="vendor-meta">${escapeHtml(list.created_at)} · Budget KES ${Number(list.budget).toLocaleString()}</div>
        <div class="vendor-meta">${renderShoppingItems(list.list_data)}</div>
      </div>
    </div>
  `).join("");
}

function renderShoppingItems(rawList) {
  const list = parseJsonField(rawList);
  if (!list || !Array.isArray(list.items)) return "Shopping list details unavailable.";
  return list.items.map(item => {
    const quantity = `${item.qty} ${item.unit || ""}`.trim();
    const purchased = item.checked ? "✓ " : "";
    return `${purchased}${escapeHtml(item.name)} (${escapeHtml(quantity)})`;
  }).join(", ");
}

function loadSavedPlan(id) {
  const planRow = (window.savedPlansCache || []).find(plan => Number(plan.id) === Number(id));
  if (!planRow) return;
  const savedPlan = parseJsonField(planRow.plan_data);
  const planData = Array.isArray(savedPlan)
    ? { days: savedPlan, adults: Number(planRow.people), children: 0, servings: Number(planRow.people) }
    : savedPlan;
  const plan = planData.days;
  window.currentPlan = plan;
  window.currentBudget = Number(planRow.budget);
  window.currentAdults = Number(planData.adults);
  window.currentChildren = Number(planData.children);
  window.currentServings = Number(planData.servings || window.currentAdults + window.currentChildren * 0.5);
  window.currentDurationDays = Number(planData.durationDays || (Array.isArray(plan) ? plan.length : 7));
  const savedMealCount = Array.isArray(plan) && plan.length
    ? Object.keys(plan[0]).filter(key => key !== "day").length
    : 3;
  window.currentMealsPerDay = Number(planData.mealsPerDay || savedMealCount);
  window.currentMarket = planRow.market;
  window.currentPantryIngredients = Array.isArray(planData.pantryIngredients) ? planData.pantryIngredients : [];
  window.currentAppliances = Array.isArray(planData.appliances) ? planData.appliances : ["stovetop"];
  window.currentLimitations = Array.isArray(planData.limitations) ? planData.limitations : [];
  window.currentMedicalNotes = planData.medicalNotes || "";
  window.currentShoppingList = generateShoppingList(
    plan,
    planRow.market,
    window.currentServings,
    window.currentPantryIngredients,
    window.currentInventoryItems
  );
  document.getElementById("budget").value = window.currentBudget;
  document.getElementById("durationDays").value = window.currentDurationDays;
  document.getElementById("mealsPerDay").value = window.currentMealsPerDay;
  document.getElementById("adults").value = window.currentAdults;
  document.getElementById("children").value = window.currentChildren;
  document.getElementById("market").value = window.currentMarket;
  document.querySelectorAll('input[name="pantryIngredient"]').forEach(input => {
    input.checked = window.currentPantryIngredients.includes(input.value);
  });
  document.querySelectorAll('input[name="appliances"]').forEach(input => {
    input.checked = window.currentAppliances.includes(input.value);
  });
  document.querySelectorAll('input[name="limitations"]').forEach(input => {
    input.checked = window.currentLimitations.includes(input.value);
  });
  document.getElementById("medicalNotes").value = window.currentMedicalNotes;
  document.querySelectorAll(".nav-links a").forEach(link => link.classList.remove("active"));
  document.querySelector('[data-page="planner"]').classList.add("active");
  showPage("planner");
  renderMealPlan(plan, window.currentBudget, window.currentShoppingList.total);
  document.getElementById("mealPlanContainer").classList.remove("hidden");
  document.getElementById("savePlanBtn").classList.remove("hidden");
  document.getElementById("saveShoppingBtn").classList.remove("hidden");
}

function escapeHtml(value) {
  return String(value)
    .replaceAll("&", "&amp;")
    .replaceAll("<", "&lt;")
    .replaceAll(">", "&gt;")
    .replaceAll('"', "&quot;")
    .replaceAll("'", "&#039;");
}
