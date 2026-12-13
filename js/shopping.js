function generateShoppingList(plan, marketType, servings, pantryIngredients = [], inventoryItems = []) {
  const items = buildPlanShoppingItems(plan, marketType, servings, pantryIngredients, inventoryItems);
  const total = items.reduce((sum, item) => sum + item.total, 0);
  return { items, total };
}

function renderShoppingList(shoppingData, budget) {
  const container = document.getElementById("shoppingContent");
  const orderSection = document.getElementById("orderSection");

  if (!shoppingData) {
    container.innerHTML = `<p class="empty-state">Generate a meal plan first to see your shopping list.</p>`;
    orderSection.classList.add("hidden");
    return;
  }
  if (shoppingData.items.length === 0) {
    container.innerHTML = `<p class="empty-state">You already have all the ingredients selected. Nothing to buy this week.</p>`;
    orderSection.classList.add("hidden");
    return;
  }

  let html = `
    <p class="shopping-hint">Check off items as you shop and adjust quantities. Saved pantry stock is deducted when you are signed in; checked pantry ingredients are treated as fully available.</p>
    <table class="shopping-table">
      <thead>
        <tr>
          <th>Done</th>
          <th>Ingredient</th>
          <th>Qty</th>
          <th>Est. Price</th>
        </tr>
      </thead>
      <tbody>
  `;

  shoppingData.items.forEach(item => {
    html += `
      <tr class="${item.checked ? "is-checked" : ""}">
        <td>
          <input
            type="checkbox"
            class="shopping-check"
            aria-label="Mark ${item.name} as purchased"
            ${item.checked ? "checked" : ""}
            onchange="toggleShoppingItem('${item.id}', this.checked)"
          >
        </td>
        <td>${item.name}</td>
        <td>
          <label class="shopping-quantity">
            <input
              type="number"
              class="shopping-qty"
              min="0.1"
              step="0.1"
              value="${item.qty}"
              aria-label="Quantity of ${item.name}"
              onchange="updateShoppingQuantity('${item.id}', this.value)"
            >
            <span>${item.unit}</span>
          </label>
        </td>
        <td>KES ${item.total.toLocaleString()}</td>
      </tr>
    `;
  });

  const isUnder = shoppingData.total <= budget;
  const statusClass = isUnder ? "under" : "over";
  const statusText = isUnder
    ? `Under budget by KES ${(budget - shoppingData.total).toLocaleString()}`
    : `Over budget by KES ${(shoppingData.total - budget).toLocaleString()}`;

  html += `
      </tbody>
    </table>
    <div class="shopping-total">
      <span>Total Estimated Cost</span>
      <span>KES ${shoppingData.total.toLocaleString()}</span>
    </div>
    <div class="budget-status ${statusClass}" style="margin-top:12px; display:inline-block;">
      ${statusText}
    </div>
  `;

  container.innerHTML = html;
  orderSection.classList.remove("hidden");
}

function toggleShoppingItem(ingredientId, checked) {
  const item = window.currentShoppingList?.items.find(entry => entry.id === ingredientId);
  if (!item) return;
  item.checked = checked;
  renderShoppingList(window.currentShoppingList, window.currentBudget);
}

function updateShoppingQuantity(ingredientId, value) {
  const quantity = Number(value);
  if (!Number.isFinite(quantity) || quantity < 0.1) {
    alert("Enter a quantity of at least 0.1.");
    renderShoppingList(window.currentShoppingList, window.currentBudget);
    return;
  }

  const item = window.currentShoppingList?.items.find(entry => entry.id === ingredientId);
  if (!item) return;
  const adjustedQuantity = Math.round(quantity * 10) / 10;
  const adjustedItemTotal = Math.round(item.unitPrice * adjustedQuantity);
  const adjustedListTotal = window.currentShoppingList.items.reduce(
    (total, entry) => total + (entry.id === ingredientId ? adjustedItemTotal : entry.total),
    0
  );
  if (adjustedListTotal > window.currentBudget) {
    alert("That quantity would exceed your weekly budget.");
    renderShoppingList(window.currentShoppingList, window.currentBudget);
    return;
  }
  item.qty = adjustedQuantity;
  item.total = adjustedItemTotal;
  window.currentShoppingList.total = adjustedListTotal;
  renderShoppingList(window.currentShoppingList, window.currentBudget);
}