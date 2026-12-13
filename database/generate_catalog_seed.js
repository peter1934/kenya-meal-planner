const fs = require("node:fs");
const path = require("node:path");
const vm = require("node:vm");

const dataPath = path.join(__dirname, "..", "js", "data.js");
const outputPath = path.join(__dirname, "catalog_seed.sql");
const source = fs.readFileSync(dataPath, "utf8");
const catalog = vm.runInNewContext(`${source}\n;({ INGREDIENTS, RECIPES })`, {});

function sqlString(value) {
  return `'${String(value).replace(/\\/g, "\\\\").replace(/'/g, "''")}'`;
}

function writeCatalogSeed() {
  const ingredientRows = Object.entries(catalog.INGREDIENTS).map(([slug, ingredient]) =>
    `(${sqlString(ingredient.name)}, ${sqlString(slug)}, ${sqlString(ingredient.unit)})`
  );
  const lines = [
    "USE smart_eat;",
    "",
    "INSERT IGNORE INTO ingredients (name, slug, default_unit) VALUES",
    `${ingredientRows.join(",\n")};`,
    "",
  ];

  for (const [slug, ingredient] of Object.entries(catalog.INGREDIENTS)) {
    for (const [market, price] of [["local market", ingredient.local], ["supermarket", ingredient.supermarket]]) {
      if (!Number.isFinite(price) || price < 0) {
        throw new Error(`Invalid ${market} price for ingredient "${slug}".`);
      }
      const sourceName = `Illustrative demo estimate - ${market}`;
      lines.push(
        `INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)`,
        `SELECT id, NULL, ${sqlString(ingredient.unit)}, ${Number(price)}, ${sqlString(sourceName)}, CURRENT_DATE`,
        `FROM ingredients`,
        `WHERE slug = ${sqlString(slug)}`,
        `AND NOT EXISTS (`,
        `  SELECT 1 FROM ingredient_prices`,
        `  WHERE ingredient_id = ingredients.id`,
        `    AND price_source = ${sqlString(sourceName)}`,
        `    AND observed_on = CURRENT_DATE`,
        `);`,
        ""
      );
    }
  }

  for (const recipe of catalog.RECIPES) {
    const category = recipe.type === "dinner" ? "supper" : recipe.type;
    if (!["breakfast", "lunch", "supper", "snack"].includes(category)) {
      throw new Error(`Unknown category "${category}" for recipe "${recipe.id}".`);
    }
    if (!Array.isArray(recipe.ingredients) || recipe.ingredients.length === 0) {
      throw new Error(`Recipe "${recipe.id}" has no ingredients.`);
    }
    const preparationNote = recipe.notes
      ? `Recipe note: ${recipe.notes}. Full preparation steps are not yet recorded in the catalogue.`
      : "Full preparation steps are not yet recorded in the catalogue.";
    lines.push(
      `INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)`,
      `SELECT id, ${sqlString(recipe.name)}, ${sqlString(recipe.id)}, ${sqlString(recipe.notes || "")},`,
      `  ${Number(recipe.servings)}, ${sqlString(preparationNote)}, 1, 1`,
      `FROM recipe_categories WHERE slug = ${sqlString(category)};`,
      ""
    );

    for (const ingredient of recipe.ingredients) {
      if (!catalog.INGREDIENTS[ingredient.id] || !Number.isFinite(ingredient.qty) || ingredient.qty <= 0) {
        throw new Error(`Invalid ingredient in recipe "${recipe.id}".`);
      }
      lines.push(
        "INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)",
        `SELECT r.id, i.id, ${Number(ingredient.qty)}, i.default_unit`,
        "FROM recipes r",
        "JOIN ingredients i ON i.slug = " + sqlString(ingredient.id),
        "WHERE r.slug = " + sqlString(recipe.id) + ";",
        ""
      );
    }
  }

  fs.writeFileSync(outputPath, lines.join("\n"), "utf8");
  console.log(`Generated ${outputPath} with ${ingredientRows.length} ingredients and ${catalog.RECIPES.length} recipes.`);
}

writeCatalogSeed();
