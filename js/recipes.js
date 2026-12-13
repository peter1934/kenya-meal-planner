document.addEventListener("DOMContentLoaded", initRecipeSearch);

function initRecipeSearch() {
  const form = document.getElementById("recipeSearchForm");
  const catalogResults = document.getElementById("catalogRecipeResults");
  const databaseCatalogResults = document.getElementById("databaseCatalogResults");

  form.addEventListener("submit", async event => {
    event.preventDefault();
    const query = document.getElementById("recipeSearchInput").value.trim();
    if (query.length < 2) return;

    renderCatalogRecipeResults(query);
    databaseCatalogResults.innerHTML = '<p class="empty-state">Searching the database catalog...</p>';
    const webLink = document.getElementById("webRecipeSearchLink");
    webLink.href = `https://www.google.com/search?q=${encodeURIComponent(`${query} Kenyan recipe`)}`;
    webLink.textContent = `Search the web for "${query}"`;
    webLink.classList.remove("hidden");

    const savedResults = document.getElementById("databaseRecipeResults");
    savedResults.innerHTML = '<p class="empty-state">Searching your saved recipes...</p>';
    const [catalogResult, savedResult] = await Promise.allSettled([
      searchCatalogRecipes(query),
      searchSavedRecipes(query),
    ]);
    if (catalogResult.status === "fulfilled") {
      renderDatabaseCatalogResults(catalogResult.value);
    } else {
      databaseCatalogResults.innerHTML = `<p class="empty-state">${escapeHtml(catalogResult.reason.message)}</p>`;
    }
    if (savedResult.status === "fulfilled") {
      if (savedResult.value === null) {
        savedResults.innerHTML = '<p class="empty-state">Login to search recipes saved in your account.</p>';
      } else {
        renderSavedRecipeSearchResults(savedResult.value);
      }
    } else {
      savedResults.innerHTML = `<p class="empty-state">${escapeHtml(savedResult.reason.message)}</p>`;
    }
  });

  catalogResults.addEventListener("click", event => {
    const button = event.target.closest("[data-save-recipe]");
    if (button) saveCatalogRecipe(button.dataset.saveRecipe);
  });

  databaseCatalogResults.addEventListener("click", event => {
    const button = event.target.closest("[data-save-database-recipe]");
    if (!button) return;
    const recipe = (window.databaseCatalogCache || []).find(item => String(item.id) === button.dataset.saveDatabaseRecipe);
    if (!recipe) return;
    return saveRecipeToAccount({
      name: recipe.name,
      servings: recipe.servings,
      notes: recipe.description || "",
      ingredients: recipe.ingredients.map(item => ({
        id: item.name,
        name: item.name,
        qty: item.qty,
        unit: item.unit,
      })),
    });
  });
}

function renderDatabaseCatalogResults(recipes) {
  const container = document.getElementById("databaseCatalogResults");
  window.databaseCatalogCache = recipes;
  if (!recipes.length) {
    container.innerHTML = '<p class="empty-state">No database recipes match that search.</p>';
    return;
  }

  container.innerHTML = recipes.map(recipe => `
    <article class="recipe-card">
      <h3>${escapeHtml(recipe.name)}</h3>
      <p>${escapeHtml(recipe.category)} · Serves ${escapeHtml(recipe.servings)}</p>
      <p>${escapeHtml(recipe.description || "Kenyan recipe")}</p>
      <p><strong>Ingredients:</strong> ${escapeHtml(formatRecipeIngredients(recipe))}</p>
      <p class="vendor-meta">${escapeHtml(recipe.instructions)}</p>
      <button class="btn btn-secondary btn-sm" type="button" data-save-database-recipe="${escapeHtml(recipe.id)}">
        Save to my recipes
      </button>
    </article>
  `).join("");
}

function renderCatalogRecipeResults(query) {
  const normalizedQuery = query.toLowerCase();
  const recipes = RECIPES.filter(recipe => {
    const ingredients = recipe.ingredients.map(ingredient => {
      const item = INGREDIENTS[ingredient.id];
      return `${ingredient.id} ${item ? item.name : ""}`;
    }).join(" ");
    return `${recipe.name} ${recipe.notes || ""} ${ingredients}`
      .toLowerCase()
      .includes(normalizedQuery);
  });
  const container = document.getElementById("catalogRecipeResults");
  if (!recipes.length) {
    container.innerHTML = '<p class="empty-state">No recipes in the Kenyan collection match that search.</p>';
    return;
  }

  container.innerHTML = recipes.map(recipe => `
    <article class="recipe-card">
      <h3>${escapeHtml(recipe.name)}</h3>
      <p>Serves ${escapeHtml(recipe.servings)} · ${escapeHtml(recipe.notes || "Kenyan recipe")}</p>
      <p><strong>Ingredients:</strong> ${escapeHtml(formatRecipeIngredients(recipe))}</p>
      <button class="btn btn-secondary btn-sm" type="button" data-save-recipe="${escapeHtml(recipe.id)}">
        Save to my recipes
      </button>
    </article>
  `).join("");
}

function renderSavedRecipeSearchResults(rows) {
  const container = document.getElementById("databaseRecipeResults");
  if (!rows.length) {
    container.innerHTML = '<p class="empty-state">No saved recipes match that search.</p>';
    return;
  }

  container.innerHTML = rows.map(row => {
    const recipe = parseStoredRecipe(row.recipe_data);
    return `
      <article class="recipe-card">
        <h3>${escapeHtml(row.title)}</h3>
        <p>Saved ${escapeHtml(row.created_at)}${recipe.servings ? ` · Serves ${escapeHtml(recipe.servings)}` : ""}</p>
        ${recipe.notes ? `<p>${escapeHtml(recipe.notes)}</p>` : ""}
        <p><strong>Ingredients:</strong> ${escapeHtml(formatRecipeIngredients(recipe))}</p>
      </article>
    `;
  }).join("");
}

function formatRecipeIngredients(recipe) {
  if (!Array.isArray(recipe.ingredients)) return "Ingredient details unavailable.";
  return recipe.ingredients.map(ingredient => {
    const ingredientId = ingredient.id || ingredient.name;
    const item = INGREDIENTS[ingredientId];
    const name = item ? item.name : ingredient.name || ingredientId;
    const unit = ingredient.unit || (item ? item.unit : "");
    return `${ingredient.qty}${unit ? ` ${unit}` : ""} ${name}`;
  }).join(", ");
}

function parseStoredRecipe(value) {
  if (typeof value !== "string") return value || {};
  try {
    return JSON.parse(value);
  } catch {
    return {};
  }
}
