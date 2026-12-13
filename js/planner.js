function getPrice(ingredientId, marketType) {
  const item = INGREDIENTS[ingredientId];
  if (!item) return 0;
  if (marketType === "local") return item.local;
  if (marketType === "supermarket") return item.supermarket;
  return Math.round((item.local + item.supermarket) / 2);
}

const RECIPE_APPLIANCES = {
  uji: ["stovetop", "jiko", "microwave"],
  eggs_chapati: ["stovetop", "jiko"],
  bread_eggs: ["stovetop", "jiko"],
  sweet_potato_bf: ["stovetop", "jiko", "pressure_cooker"],
  ugali_sukuma_nyama: ["stovetop", "jiko"],
  ugali_sukuma_chicken: ["stovetop", "jiko"],
  githeri: ["stovetop", "jiko", "pressure_cooker"],
  mukimo: ["stovetop", "jiko", "pressure_cooker"],
  chapati_ndengu: ["stovetop", "jiko"],
  chapati_beans: ["stovetop", "jiko"],
  rice_chicken: ["stovetop", "jiko", "pressure_cooker", "rice_cooker"],
  rice_beans: ["stovetop", "jiko", "pressure_cooker", "rice_cooker"],
  matoke_stew: ["stovetop", "jiko", "pressure_cooker"],
  omena_ugali: ["stovetop", "jiko"],
  fish_ugali: ["stovetop", "jiko"],
  potato_stew: ["stovetop", "jiko"]
};

function calculateRecipeCost(recipe, marketType, servings, pantryIngredients = []) {
  let total = 0;
  recipe.ingredients.forEach(ing => {
    if (pantryIngredients.includes(ing.id)) return;
    const unitPrice = getPrice(ing.id, marketType);
    const scaledQty = (ing.qty / recipe.servings) * servings;
    total += unitPrice * scaledQty;
  });
  return total;
}

function isRecipeAllowed(recipe, limitations, medicalNotes) {
  const avoidedFoods = medicalNotes.toLowerCase().split(",").map(item => item.trim()).filter(Boolean);
  if (!avoidedFoods.length) return true;
  const ingredients = recipe.ingredients.map(ingredient => {
    const item = INGREDIENTS[ingredient.id];
    return `${ingredient.id.replaceAll("_", " ")} ${item ? item.name.toLowerCase() : ""}`;
  });
  return !avoidedFoods.some(food => ingredients.some(ingredient => ingredient.includes(food)));
}

function recipeMatchesAppliances(recipe, appliances) {
  const requiredOptions = RECIPE_APPLIANCES[recipe.id] || ["stovetop", "jiko"];
  return requiredOptions.some(appliance => appliances.includes(appliance));
}

function getRecipesByType(type, limitations = [], medicalNotes = "", appliances = ["stovetop"]) {
  let recipes;
  if (type === "dinner") {
    recipes = RECIPES.filter(r => r.type === "lunch" || r.type === "dinner");
  } else {
    recipes = RECIPES.filter(r => r.type === type);
  }
  return recipes.filter(recipe =>
    isRecipeAllowed(recipe, limitations, medicalNotes) &&
    recipeMatchesAppliances(recipe, appliances)
  );
}

function buildPlanShoppingItems(plan, marketType, servings, pantryIngredients = [], inventoryItems = []) {
  const ingredientMap = {};
  plan.forEach(day => {
    Object.entries(day).filter(([key, meal]) => key !== "day" && meal && Array.isArray(meal.ingredients))
      .forEach(([, meal]) => {
      meal.ingredients.forEach(ingredient => {
        if (pantryIngredients.includes(ingredient.id)) return;
        const scaledQty = (ingredient.qty / meal.servings) * servings;
        if (!ingredientMap[ingredient.id]) {
          const item = INGREDIENTS[ingredient.id];
          ingredientMap[ingredient.id] = {
            id: ingredient.id,
            name: item ? item.name : ingredient.id,
            unit: item ? item.unit : "",
            qty: 0,
            unitPrice: getPrice(ingredient.id, marketType)
          };
        }
        ingredientMap[ingredient.id].qty += scaledQty;
      });
      });
  });

  const date = new Date();
  const today = `${date.getFullYear()}-${String(date.getMonth() + 1).padStart(2, "0")}-${String(date.getDate()).padStart(2, "0")}`;
  return Object.values(ingredientMap).map(item => {
    const availableQuantity = inventoryItems.reduce((quantity, inventoryItem) => {
      if (inventoryItem.ingredient_id !== item.id || inventoryItem.unit !== item.unit) return quantity;
      if (inventoryItem.expires_on && inventoryItem.expires_on < today) return quantity;
      return quantity + Number(inventoryItem.quantity || 0);
    }, 0);
    const remainingQuantity = Math.max(0, item.qty - availableQuantity);
    const qty = Math.ceil((remainingQuantity - 1e-9) * 10) / 10;
    return {
      ...item,
      qty,
      checked: false,
      total: Math.round(item.unitPrice * qty)
    };
  }).filter(item => item.qty > 0).sort((a, b) => a.name.localeCompare(b.name));
}

function getPlanShoppingTotal(plan, marketType, servings, pantryIngredients = [], inventoryItems = []) {
  return buildPlanShoppingItems(plan, marketType, servings, pantryIngredients, inventoryItems)
    .reduce((total, item) => total + item.total, 0);
}

function countPantryIngredients(recipe, pantryIngredients) {
  return recipe.ingredients.filter(ingredient => pantryIngredients.includes(ingredient.id)).length;
}

function generateWeeklyPlan(
  budget,
  servings,
  marketType,
  limitations = [],
  medicalNotes = "",
  pantryIngredients = [],
  appliances = ["stovetop"],
  durationDays = 7,
  mealsPerDay = 3,
  inventoryItems = []
) {
  const dayNames = ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"];
  if (!Number.isInteger(durationDays) || durationDays < 1 || durationDays > 14) {
    throw new Error("Choose a plan duration from 1 to 14 days.");
  }
  if (mealsPerDay !== 2 && mealsPerDay !== 3) {
    throw new Error("Choose either 2 or 3 meals per day.");
  }
  const mealTypes = mealsPerDay === 2
    ? ["breakfast", "dinner"]
    : ["breakfast", "lunch", "dinner"];
  const breakfasts = getRecipesByType("breakfast", limitations, medicalNotes, appliances);
  const mains = getRecipesByType("lunch", limitations, medicalNotes, appliances);
  if (!breakfasts.length || !mains.length) {
    throw new Error("No recipes match your appliance choices and avoid list. Select a cooker or jiko, or revise your avoid list.");
  }

  const recipeCost = recipe => calculateRecipeCost(recipe, marketType, servings, pantryIngredients);
  const cheapest = recipes => [...recipes].sort((a, b) => recipeCost(a) - recipeCost(b))[0];
  const cheapestBreakfast = cheapest(breakfasts);
  const cheapestMain = cheapest(mains);
  const plan = Array.from({ length: durationDays }, (_, index) => {
    const day = { day: dayNames[index % dayNames.length] };
    if (index >= dayNames.length) day.day = `Week ${Math.floor(index / dayNames.length) + 1} ${day.day}`;
    mealTypes.forEach(mealType => {
      const recipe = mealType === "breakfast" ? cheapestBreakfast : cheapestMain;
      day[mealType] = { ...recipe, cost: recipeCost(recipe) };
    });
    return day;
  });

  let shoppingTotal = getPlanShoppingTotal(plan, marketType, servings, pantryIngredients, inventoryItems);
  if (shoppingTotal > budget) {
    throw new Error(
      `The lowest-cost matching plan is estimated at KES ${shoppingTotal.toLocaleString()}, above your KES ${budget.toLocaleString()} plan budget. Increase your budget, household servings, or ingredients available.`
    );
  }

  const usage = {};
  plan.forEach(day => mealTypes.forEach(type => {
    const id = day[type].id;
    usage[id] = (usage[id] || 0) + 1;
  }));

  plan.forEach(day => {
    mealTypes.forEach(type => {
      const options = type === "breakfast" ? breakfasts : mains;
      const candidates = options
        .filter(recipe => recipe.id !== day[type].id)
        .sort((a, b) =>
          countPantryIngredients(b, pantryIngredients) - countPantryIngredients(a, pantryIngredients) ||
          (usage[a.id] || 0) - (usage[b.id] || 0) ||
          recipeCost(a) - recipeCost(b)
        );

      for (const recipe of candidates) {
        const replacement = { ...recipe, cost: recipeCost(recipe) };
        const original = day[type];
        day[type] = replacement;
        const nextTotal = getPlanShoppingTotal(plan, marketType, servings, pantryIngredients, inventoryItems);
        if (nextTotal <= budget) {
          shoppingTotal = nextTotal;
          usage[recipe.id] = (usage[recipe.id] || 0) + 1;
          usage[original.id] -= 1;
          break;
        }
        day[type] = original;
      }
    });
  });

  return plan;
}

function getPlanTotalCost(plan) {
  return Math.round(plan.reduce((sum, day) => {
    return sum + Object.entries(day)
      .filter(([key, meal]) => key !== "day" && meal && Number.isFinite(meal.cost))
      .reduce((dayTotal, [, meal]) => dayTotal + meal.cost, 0);
  }, 0));
}

function swapMeal(
  plan,
  dayIndex,
  mealType,
  marketType,
  servings,
  limitations = [],
  medicalNotes = "",
  pantryIngredients = [],
  appliances = ["stovetop"],
  budget = Infinity,
  inventoryItems = []
) {
  const available = getRecipesByType(
    mealType === "breakfast" ? "breakfast" : "lunch",
    limitations,
    medicalNotes,
    appliances
  );
  const currentId = plan[dayIndex][mealType].id;
  const candidates = available
    .filter(recipe => recipe.id !== currentId)
    .sort(() => Math.random() - 0.5);
  for (const recipe of candidates) {
    const nextPlan = plan.map((day, index) => index === dayIndex
      ? { ...day, [mealType]: { ...recipe, cost: calculateRecipeCost(recipe, marketType, servings, pantryIngredients) } }
      : day);
    if (getPlanShoppingTotal(nextPlan, marketType, servings, pantryIngredients, inventoryItems) <= budget) {
      return nextPlan;
    }
  }
  throw new Error("No alternative meal fits your weekly budget. Increase the budget or keep the current meal.");
}