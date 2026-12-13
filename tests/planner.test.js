const assert = require("node:assert/strict");
const fs = require("node:fs");
const path = require("node:path");
const test = require("node:test");
const vm = require("node:vm");

const root = path.join(__dirname, "..");
const planner = vm.runInNewContext(
  `${fs.readFileSync(path.join(root, "js", "data.js"), "utf8")}\n` +
    `${fs.readFileSync(path.join(root, "js", "planner.js"), "utf8")}\n` +
    "({ generateWeeklyPlan, getPlanShoppingTotal, INGREDIENTS, RECIPES })",
  { console, Math }
);

test("recipe collection has at least 50 recipes with known priced ingredients", () => {
  assert.ok(planner.RECIPES.length >= 50);
  assert.ok(Object.keys(planner.INGREDIENTS).length >= 100);
  for (const recipe of planner.RECIPES) {
    assert.ok(recipe.ingredients.length > 0, `${recipe.name} has no ingredients`);
    for (const ingredient of recipe.ingredients) {
      assert.ok(planner.INGREDIENTS[ingredient.id], `${recipe.name} references ${ingredient.id}`);
    }
  }
});

test("generates a configurable three-day plan with two meals per day", () => {
  const plan = planner.generateWeeklyPlan(3500, 2.5, "mixed", [], "", [], ["stovetop"], 3, 2);

  assert.equal(plan.length, 3);
  assert.deepEqual(Object.keys(plan[0]), ["day", "breakfast", "dinner"]);
  assert.ok(planner.getPlanShoppingTotal(plan, "mixed", 2.5) <= 3500);
});

test("generates a 14-day plan with three meals per day", () => {
  const plan = planner.generateWeeklyPlan(10000, 2.5, "mixed", [], "", [], ["stovetop"], 14, 3);

  assert.equal(plan.length, 14);
  assert.deepEqual(Object.keys(plan[0]), ["day", "breakfast", "lunch", "dinner"]);
  assert.equal(plan[7].day, "Week 2 Monday");
  assert.ok(planner.getPlanShoppingTotal(plan, "mixed", 2.5) <= 10000);
});

test("rejects a budget that cannot cover the generated plan", () => {
  assert.throws(
    () => planner.generateWeeklyPlan(500, 2.5, "mixed", [], "", [], ["stovetop"], 7, 3),
    /above your KES 500 plan budget/
  );
});

test("subtracts unexpired pantry inventory from the shopping estimate", () => {
  const plan = planner.generateWeeklyPlan(3500, 2.5, "mixed", [], "", [], ["stovetop"], 3, 2);
  const baseTotal = planner.getPlanShoppingTotal(plan, "mixed", 2.5);
  const ingredientId = plan[0].breakfast.ingredients[0].id;
  const ingredient = vm.runInNewContext(
    `${fs.readFileSync(path.join(root, "js", "data.js"), "utf8")}\nINGREDIENTS`,
    { console, Math }
  )[ingredientId];
  const stockedTotal = planner.getPlanShoppingTotal(plan, "mixed", 2.5, [], [{
    ingredient_id: ingredientId,
    quantity: 100,
    unit: ingredient.unit,
    expires_on: null,
  }]);

  assert.ok(stockedTotal < baseTotal);
});

test("does not use expired or differently measured pantry stock", () => {
  const plan = planner.generateWeeklyPlan(3500, 2.5, "mixed", [], "", [], ["stovetop"], 3, 2);
  const baseTotal = planner.getPlanShoppingTotal(plan, "mixed", 2.5);
  const ingredientId = plan[0].breakfast.ingredients[0].id;
  const ingredient = planner.INGREDIENTS[ingredientId];
  const unusedStock = [
    { ingredient_id: ingredientId, quantity: 100, unit: ingredient.unit, expires_on: "2000-01-01" },
    { ingredient_id: ingredientId, quantity: 100, unit: "mismatched unit", expires_on: null },
  ];

  assert.equal(planner.getPlanShoppingTotal(plan, "mixed", 2.5, [], unusedStock), baseTotal);
});
