window.currentPlan = null;
window.currentShoppingList = null;
window.currentBudget = 3500;
window.currentAdults = 2;
window.currentChildren = 1;
window.currentServings = 2.5;
window.currentDurationDays = 7;
window.currentMealsPerDay = 3;
window.currentMarket = "mixed";
window.currentLimitations = [];
window.currentMedicalNotes = "";
window.currentPantryIngredients = [];
window.currentAppliances = [];
window.currentInventoryItems = [];

document.addEventListener("DOMContentLoaded", () => {
  initNavigation();
  initPlanner();
  initVendors();
  initRegistration();
});

function initNavigation() {
  const links = document.querySelectorAll(".nav-links a");
  const menuToggle = document.getElementById("menuToggle");
  const navLinks = document.querySelector(".nav-links");

  links.forEach(link => {
    link.addEventListener("click", (e) => {
      e.preventDefault();
      const page = link.dataset.page;
      showPage(page);
      links.forEach(l => l.classList.remove("active"));
      link.classList.add("active");
      navLinks.classList.remove("open");
    });
  });

  menuToggle.addEventListener("click", () => {
    navLinks.classList.toggle("open");
  });
}

function showPage(pageId) {
  document.querySelectorAll(".page").forEach(p => p.classList.remove("active"));
  document.getElementById(`${pageId}-page`).classList.add("active");
  if (pageId === "shopping" && window.currentShoppingList) {
    renderShoppingList(window.currentShoppingList, window.currentBudget);
  }
  if (pageId === "vendors") {
    renderVendors();
  }
}

function initPlanner() {
  renderPantryIngredients();
  document.getElementById("generateBtn").addEventListener("click", generatePlan);
  document.getElementById("regenerateBtn").addEventListener("click", generatePlan);
  document.getElementById("savePlanBtn").addEventListener("click", saveCurrentPlan);
  document.getElementById("saveShoppingBtn").addEventListener("click", saveCurrentShoppingList);
  document.getElementById("viewShoppingBtn").addEventListener("click", () => {
    document.querySelectorAll(".nav-links a").forEach(l => l.classList.remove("active"));
    document.querySelector('[data-page="shopping"]').classList.add("active");
    showPage("shopping");
  });
  document.getElementById("goToVendorsBtn")?.addEventListener("click", () => {
    document.querySelectorAll(".nav-links a").forEach(l => l.classList.remove("active"));
    document.querySelector('[data-page="vendors"]').classList.add("active");
    showPage("vendors");
  });
}

function renderPantryIngredients() {
  const container = document.getElementById("pantryIngredients");
  container.innerHTML = Object.entries(INGREDIENTS).map(([id, ingredient]) => `
    <label>
      <input type="checkbox" name="pantryIngredient" value="${id}">
      ${ingredient.name}
    </label>
  `).join("");
}

function generatePlan() {
  const budget = Number(document.getElementById("budget").value);
  const durationDays = Number(document.getElementById("durationDays").value);
  const mealsPerDay = Number(document.getElementById("mealsPerDay").value);
  const adults = Number(document.getElementById("adults").value);
  const children = Number(document.getElementById("children").value);
  const servings = adults + children * 0.5;
  const market = document.getElementById("market").value;
  const limitations = Array.from(document.querySelectorAll('input[name="limitations"]:checked'))
    .map(input => input.value);
  const medicalNotes = document.getElementById("medicalNotes").value.trim();
  const pantryIngredients = Array.from(document.querySelectorAll('input[name="pantryIngredient"]:checked'))
    .map(input => input.value);
  const appliances = Array.from(document.querySelectorAll('input[name="appliances"]:checked'))
    .map(input => input.value);

  if (!Number.isFinite(budget) || budget < 500) {
    alert("Enter a plan budget of at least KES 500.");
    return;
  }
  if (!Number.isInteger(durationDays) || durationDays < 1 || durationDays > 14 ||
      ![2, 3].includes(mealsPerDay)) {
    alert("Choose a plan duration of 1–14 days and either 2 or 3 meals per day.");
    return;
  }
  if (!Number.isInteger(adults) || !Number.isInteger(children) ||
      adults < 0 || children < 0 || adults > 12 || children > 12 || adults + children === 0) {
    alert("Enter a valid number of adults and children. The household must include at least one person.");
    return;
  }
  if (appliances.length === 0) {
    alert("Select at least one kitchen appliance.");
    return;
  }

  let plan;
  let shoppingList;
  try {
    plan = generateWeeklyPlan(
      budget,
      servings,
      market,
      limitations,
      medicalNotes,
      pantryIngredients,
      appliances,
      durationDays,
      mealsPerDay,
      window.currentInventoryItems
    );
    shoppingList = generateShoppingList(plan, market, servings, pantryIngredients, window.currentInventoryItems);
  } catch (error) {
    alert(error.message);
    return;
  }

  window.currentBudget = budget;
  window.currentAdults = adults;
  window.currentChildren = children;
  window.currentServings = servings;
  window.currentDurationDays = durationDays;
  window.currentMealsPerDay = mealsPerDay;
  window.currentMarket = market;
  window.currentLimitations = limitations;
  window.currentMedicalNotes = medicalNotes;
  window.currentPantryIngredients = pantryIngredients;
  window.currentAppliances = appliances;
  saveCurrentPreferences();
  window.currentPlan = plan;
  window.currentShoppingList = shoppingList;

  renderMealPlan(plan, budget, shoppingList.total);
  document.getElementById("mealPlanContainer").classList.remove("hidden");
  document.getElementById("savePlanBtn").classList.remove("hidden");
  document.getElementById("saveShoppingBtn").classList.remove("hidden");
}

function renderMealPlan(plan, budget, estimatedCost = getPlanTotalCost(plan)) {
  const grid = document.getElementById("daysGrid");
  const statusEl = document.getElementById("budgetStatus");
  document.getElementById("planDurationLabel").textContent = `${plan.length}-Day`;
  const isUnder = estimatedCost <= budget;

  statusEl.textContent = isUnder
    ? `Estimated shopping: KES ${estimatedCost.toLocaleString()} / ${budget.toLocaleString()} (Within budget)`
    : `Estimated shopping: KES ${estimatedCost.toLocaleString()} / ${budget.toLocaleString()} (Over budget)`;
  statusEl.className = `budget-status ${isUnder ? "under" : "over"}`;

  grid.innerHTML = plan.map((day, dayIndex) => `
    <div class="day-card">
      <div class="day-header">
        <span>${day.day}</span>
        <span style="font-weight:500; color:var(--muted); font-size:0.85rem;">
          KES ${Math.round(Object.entries(day)
            .filter(([key, meal]) => key !== "day" && meal && Number.isFinite(meal.cost))
            .reduce((total, [, meal]) => total + meal.cost, 0)).toLocaleString()}
        </span>
      </div>
      ${Object.keys(day).filter(key => key !== "day").map(mealType => renderMealSlot(day, dayIndex, mealType)).join("")}
    </div>
  `).join("");
}

function renderMealSlot(day, dayIndex, mealType) {
  const meal = day[mealType];
  return `
    <div class="meal-slot">
      <div class="meal-type">${mealType}</div>
      <div class="meal-info">
        <div class="meal-name">${meal.name}</div>
        <div class="meal-cost">KES ${Math.round(meal.cost).toLocaleString()}</div>
        <button class="swap-btn" onclick="saveCurrentRecipe(${dayIndex}, '${mealType}')">Save recipe</button>
      </div>
      <button class="swap-btn" onclick="handleSwap(${dayIndex}, '${mealType}')">Swap</button>
    </div>
  `;
}

function handleSwap(dayIndex, mealType) {
  if (!window.currentPlan) return;
  try {
    window.currentPlan = swapMeal(
      window.currentPlan,
      dayIndex,
      mealType,
      window.currentMarket,
      window.currentServings,
      window.currentLimitations,
      window.currentMedicalNotes,
      window.currentPantryIngredients,
      window.currentAppliances,
      window.currentBudget,
      window.currentInventoryItems
    );
    window.currentShoppingList = generateShoppingList(
      window.currentPlan,
      window.currentMarket,
      window.currentServings,
      window.currentPantryIngredients,
      window.currentInventoryItems
    );
    renderMealPlan(window.currentPlan, window.currentBudget, window.currentShoppingList.total);
  } catch (error) {
    alert(error.message);
  }
}

function initVendors() {
  document.getElementById("vendorSearch").addEventListener("input", (e) => {
    renderVendors(e.target.value);
  });
  document.getElementById("vendorsGrid").addEventListener("click", event => {
    const button = event.target.closest("[data-place-order]");
    if (button) placeOrder(button.dataset.placeOrder);
  });
  loadDatabaseVendors();
}

function initRegistration() {
  document.getElementById("vendorForm").addEventListener("submit", handleVendorRegistration);
}