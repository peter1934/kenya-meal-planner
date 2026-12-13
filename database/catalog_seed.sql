USE smart_eat;

INSERT IGNORE INTO ingredients (name, slug, default_unit) VALUES
('Maize Flour (Ugali)', 'maize_flour', '2kg'),
('Rice', 'rice', '2kg'),
('Wheat Flour', 'wheat_flour', '2kg'),
('Cooking Oil', 'cooking_oil', '1L'),
('Sugar', 'sugar', '1kg'),
('Tea Leaves', 'tea_leaves', '250g'),
('Fresh Milk', 'milk', '500ml'),
('Chicken', 'chicken', 'kg'),
('Beef', 'beef', 'kg'),
('Tilapia Fish', 'fish_tilapia', 'kg'),
('Omena (Dried)', 'omena', '250g'),
('Eggs', 'eggs', 'tray (30)'),
('Beans (Nyayo/Rosecoco)', 'beans', 'kg'),
('Ndengu (Green Grams)', 'ndengu', 'kg'),
('Njahi (Black Beans)', 'njahi', 'kg'),
('Lentils', 'lentils', 'kg'),
('Sukuma Wiki', 'sukuma_wiki', 'bunch'),
('Spinach', 'spinach', 'bunch'),
('Cabbage', 'cabbage', 'piece'),
('Tomatoes', 'tomatoes', 'kg'),
('Onions', 'onions', 'kg'),
('Carrots', 'carrots', 'kg'),
('Irish Potatoes', 'potatoes', 'kg'),
('Sweet Potatoes', 'sweet_potato', 'kg'),
('Matoke (Green Bananas)', 'matoke', 'kg'),
('Garlic', 'garlic', 'head'),
('Ginger', 'ginger', 'piece'),
('Bread (Loaf)', 'bread', 'piece'),
('Avocado', 'avocado', 'piece'),
('Ripe Bananas', 'banana', 'bunch'),
('Salt', 'salt', '500g'),
('Mixed Spices', 'spices', 'pack'),
('Dry Maize Kernels', 'maize_kernels', 'kg'),
('Coconut Milk', 'coconut_milk', '400ml'),
('Green Peas', 'peas', 'kg'),
('Coriander (Dhania)', 'coriander', 'bunch'),
('Curry Powder', 'curry_powder', 'pack'),
('Fresh Coconut', 'coconut', 'piece'),
('Cassava', 'cassava', 'kg'),
('Arrowroot (Nduma)', 'arrowroot', 'kg'),
('Finger Millet Flour', 'millet_flour', 'kg'),
('Sorghum Flour', 'sorghum_flour', 'kg'),
('Baking Powder', 'baking_powder', '100g'),
('Cardamom', 'cardamom', '50g'),
('Groundnuts', 'groundnuts', 'kg'),
('Pumpkin', 'pumpkin', 'piece'),
('Pumpkin Leaves', 'pumpkin_leaves', 'bunch'),
('African Nightshade (Managu)', 'managu', 'bunch'),
('Cowpea Leaves (Kunde)', 'kunde', 'bunch'),
('Amaranth Leaves (Terere)', 'amaranth_leaves', 'bunch'),
('Lemon', 'lemon', 'piece'),
('Pigeon Peas (Mbaazi)', 'pigeon_peas', 'kg'),
('Pasta', 'pasta', '500g'),
('Maize Meal', 'maize_meal', '2kg'),
('Chickpeas', 'chickpeas', 'kg'),
('Black-eyed Peas', 'black_eyed_peas', 'kg'),
('Kidney Beans', 'kidney_beans', 'kg'),
('Soybeans', 'soybeans', 'kg'),
('Goat Meat', 'goat_meat', 'kg'),
('Lamb', 'lamb', 'kg'),
('Minced Beef', 'minced_beef', 'kg'),
('Sausages', 'sausages', 'pack'),
('Sardines', 'sardines', 'tin'),
('Powdered Milk', 'dried_milk', '400g'),
('Plain Yoghurt', 'yoghurt', '500ml'),
('Butter', 'butter', '250g'),
('Margarine', 'margarine', '250g'),
('Cheese', 'cheese', '200g'),
('Honey', 'honey', '250g'),
('Peanut Butter', 'peanut_butter', '250g'),
('Raisins', 'raisins', '250g'),
('Dates', 'dates', '250g'),
('Oranges', 'orange', 'piece'),
('Mango', 'mango', 'piece'),
('Pawpaw', 'pawpaw', 'piece'),
('Pineapple', 'pineapple', 'piece'),
('Watermelon', 'watermelon', 'piece'),
('Guava', 'guava', 'piece'),
('Passion Fruit', 'passion_fruit', 'piece'),
('Kale', 'kale', 'bunch'),
('Lettuce', 'lettuce', 'head'),
('Green Pepper', 'green_pepper', 'piece'),
('Cucumber', 'cucumber', 'piece'),
('Beetroot', 'beetroot', 'kg'),
('Pumpkin Seeds', 'pumpkin_seed', '250g'),
('Sesame Seeds', 'sesame', '100g'),
('Bay Leaves', 'bay_leaf', 'pack'),
('Cumin', 'cumin', '50g'),
('Turmeric', 'turmeric', '50g'),
('Cinnamon', 'cinnamon', '50g'),
('Cloves', 'cloves', '50g'),
('Stock Cubes', 'stock_cubes', 'pack'),
('Tomato Paste', 'tomato_paste', 'tin'),
('Soy Sauce', 'soy_sauce', '150ml'),
('Vinegar', 'vinegar', '250ml'),
('Cornstarch', 'cornstarch', '200g'),
('Sweet Corn', 'sweet_corn', 'tin'),
('Green Chillies', 'green_chilies', 'bunch'),
('Spring Onions', 'spring_onions', 'bunch'),
('Cauliflower', 'cauliflower', 'piece'),
('Broccoli', 'broccoli', 'piece'),
('Eggplant', 'eggplant', 'piece'),
('Zucchini', 'zucchini', 'piece');

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '2kg', 160, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'maize_flour'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '2kg', 190, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'maize_flour'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '2kg', 280, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'rice'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '2kg', 340, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'rice'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '2kg', 180, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'wheat_flour'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '2kg', 210, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'wheat_flour'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '1L', 250, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'cooking_oil'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '1L', 290, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'cooking_oil'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '1kg', 160, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'sugar'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '1kg', 180, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'sugar'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '250g', 120, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'tea_leaves'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '250g', 150, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'tea_leaves'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '500ml', 55, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'milk'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '500ml', 70, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'milk'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 380, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'chicken'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 450, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'chicken'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 480, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'beef'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 550, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'beef'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 350, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'fish_tilapia'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 420, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'fish_tilapia'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '250g', 100, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'omena'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '250g', 130, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'omena'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'tray (30)', 420, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'eggs'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'tray (30)', 480, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'eggs'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 140, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'beans'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 170, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'beans'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 150, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'ndengu'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 180, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'ndengu'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 160, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'njahi'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 190, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'njahi'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 180, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'lentils'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 220, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'lentils'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'bunch', 25, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'sukuma_wiki'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'bunch', 40, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'sukuma_wiki'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'bunch', 30, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'spinach'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'bunch', 45, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'spinach'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'piece', 50, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'cabbage'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'piece', 70, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'cabbage'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 70, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'tomatoes'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 100, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'tomatoes'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 60, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'onions'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 90, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'onions'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 80, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'carrots'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 110, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'carrots'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 70, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'potatoes'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 95, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'potatoes'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 60, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'sweet_potato'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 85, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'sweet_potato'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 50, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'matoke'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 75, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'matoke'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'head', 15, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'garlic'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'head', 25, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'garlic'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'piece', 20, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'ginger'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'piece', 30, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'ginger'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'piece', 60, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'bread'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'piece', 75, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'bread'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'piece', 25, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'avocado'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'piece', 40, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'avocado'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'bunch', 50, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'banana'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'bunch', 70, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'banana'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '500g', 30, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'salt'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '500g', 40, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'salt'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'pack', 50, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'spices'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'pack', 70, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'spices'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 100, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'maize_kernels'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 130, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'maize_kernels'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '400ml', 100, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'coconut_milk'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '400ml', 140, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'coconut_milk'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 150, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'peas'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 190, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'peas'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'bunch', 20, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'coriander'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'bunch', 35, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'coriander'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'pack', 45, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'curry_powder'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'pack', 65, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'curry_powder'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'piece', 60, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'coconut'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'piece', 90, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'coconut'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 70, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'cassava'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 100, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'cassava'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 80, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'arrowroot'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 110, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'arrowroot'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 130, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'millet_flour'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 165, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'millet_flour'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 120, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'sorghum_flour'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 155, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'sorghum_flour'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '100g', 45, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'baking_powder'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '100g', 60, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'baking_powder'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '50g', 70, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'cardamom'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '50g', 100, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'cardamom'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 220, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'groundnuts'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 280, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'groundnuts'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'piece', 100, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'pumpkin'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'piece', 140, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'pumpkin'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'bunch', 30, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'pumpkin_leaves'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'bunch', 45, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'pumpkin_leaves'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'bunch', 35, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'managu'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'bunch', 50, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'managu'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'bunch', 30, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'kunde'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'bunch', 45, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'kunde'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'bunch', 30, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'amaranth_leaves'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'bunch', 45, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'amaranth_leaves'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'piece', 15, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'lemon'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'piece', 25, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'lemon'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 180, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'pigeon_peas'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 230, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'pigeon_peas'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '500g', 100, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'pasta'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '500g', 140, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'pasta'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '2kg', 160, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'maize_meal'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '2kg', 190, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'maize_meal'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 220, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'chickpeas'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 280, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'chickpeas'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 180, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'black_eyed_peas'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 230, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'black_eyed_peas'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 180, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'kidney_beans'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 230, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'kidney_beans'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 170, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'soybeans'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 220, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'soybeans'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 650, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'goat_meat'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 750, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'goat_meat'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 750, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'lamb'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 900, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'lamb'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 500, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'minced_beef'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 600, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'minced_beef'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'pack', 220, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'sausages'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'pack', 280, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'sausages'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'tin', 100, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'sardines'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'tin', 140, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'sardines'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '400g', 250, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'dried_milk'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '400g', 310, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'dried_milk'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '500ml', 100, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'yoghurt'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '500ml', 140, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'yoghurt'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '250g', 240, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'butter'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '250g', 300, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'butter'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '250g', 100, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'margarine'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '250g', 140, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'margarine'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '200g', 250, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'cheese'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '200g', 320, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'cheese'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '250g', 250, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'honey'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '250g', 350, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'honey'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '250g', 220, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'peanut_butter'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '250g', 300, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'peanut_butter'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '250g', 180, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'raisins'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '250g', 240, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'raisins'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '250g', 180, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'dates'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '250g', 250, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'dates'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'piece', 15, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'orange'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'piece', 25, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'orange'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'piece', 30, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'mango'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'piece', 50, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'mango'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'piece', 80, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'pawpaw'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'piece', 120, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'pawpaw'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'piece', 100, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'pineapple'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'piece', 150, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'pineapple'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'piece', 180, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'watermelon'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'piece', 250, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'watermelon'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'piece', 15, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'guava'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'piece', 25, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'guava'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'piece', 15, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'passion_fruit'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'piece', 25, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'passion_fruit'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'bunch', 30, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'kale'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'bunch', 45, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'kale'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'head', 60, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'lettuce'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'head', 90, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'lettuce'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'piece', 20, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'green_pepper'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'piece', 35, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'green_pepper'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'piece', 25, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'cucumber'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'piece', 40, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'cucumber'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 90, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'beetroot'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'kg', 120, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'beetroot'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '250g', 180, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'pumpkin_seed'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '250g', 240, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'pumpkin_seed'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '100g', 90, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'sesame'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '100g', 130, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'sesame'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'pack', 40, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'bay_leaf'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'pack', 60, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'bay_leaf'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '50g', 50, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'cumin'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '50g', 75, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'cumin'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '50g', 45, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'turmeric'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '50g', 70, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'turmeric'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '50g', 55, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'cinnamon'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '50g', 80, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'cinnamon'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '50g', 70, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'cloves'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '50g', 100, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'cloves'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'pack', 50, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'stock_cubes'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'pack', 75, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'stock_cubes'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'tin', 60, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'tomato_paste'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'tin', 90, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'tomato_paste'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '150ml', 100, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'soy_sauce'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '150ml', 150, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'soy_sauce'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '250ml', 60, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'vinegar'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '250ml', 90, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'vinegar'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '200g', 80, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'cornstarch'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, '200g', 110, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'cornstarch'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'tin', 100, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'sweet_corn'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'tin', 140, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'sweet_corn'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'bunch', 20, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'green_chilies'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'bunch', 35, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'green_chilies'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'bunch', 30, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'spring_onions'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'bunch', 45, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'spring_onions'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'piece', 100, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'cauliflower'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'piece', 150, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'cauliflower'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'piece', 100, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'broccoli'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'piece', 150, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'broccoli'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'piece', 35, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'eggplant'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'piece', 50, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'eggplant'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'piece', 35, 'Illustrative demo estimate - local market', CURRENT_DATE
FROM ingredients
WHERE slug = 'zucchini'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - local market'
    AND observed_on = CURRENT_DATE
);

INSERT INTO ingredient_prices (ingredient_id, county_id, unit, price, price_source, observed_on)
SELECT id, NULL, 'piece', 50, 'Illustrative demo estimate - supermarket', CURRENT_DATE
FROM ingredients
WHERE slug = 'zucchini'
AND NOT EXISTS (
  SELECT 1 FROM ingredient_prices
  WHERE ingredient_id = ingredients.id
    AND price_source = 'Illustrative demo estimate - supermarket'
    AND observed_on = CURRENT_DATE
);

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Uji (Porridge)', 'uji', 'Simple & filling traditional porridge',
  3, 'Recipe note: Simple & filling traditional porridge. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'breakfast';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.3, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'maize_flour'
WHERE r.slug = 'uji';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 1, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'milk'
WHERE r.slug = 'uji';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.1, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'sugar'
WHERE r.slug = 'uji';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Eggs + Chapati', 'eggs_chapati', 'Classic Kenyan breakfast',
  3, 'Recipe note: Classic Kenyan breakfast. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'breakfast';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'eggs'
WHERE r.slug = 'eggs_chapati';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.4, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'wheat_flour'
WHERE r.slug = 'eggs_chapati';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.1, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'cooking_oil'
WHERE r.slug = 'eggs_chapati';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.1, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'onions'
WHERE r.slug = 'eggs_chapati';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Bread + Fried Eggs', 'bread_eggs', 'Quick breakfast',
  3, 'Recipe note: Quick breakfast. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'breakfast';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 1, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'bread'
WHERE r.slug = 'bread_eggs';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'eggs'
WHERE r.slug = 'bread_eggs';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.05, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'cooking_oil'
WHERE r.slug = 'bread_eggs';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'tomatoes'
WHERE r.slug = 'bread_eggs';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Boiled Sweet Potatoes + Tea', 'sweet_potato_bf', 'Healthy & affordable',
  3, 'Recipe note: Healthy & affordable. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'breakfast';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 1, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'sweet_potato'
WHERE r.slug = 'sweet_potato_bf';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.1, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'tea_leaves'
WHERE r.slug = 'sweet_potato_bf';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.5, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'milk'
WHERE r.slug = 'sweet_potato_bf';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.05, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'sugar'
WHERE r.slug = 'sweet_potato_bf';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Ugali + Sukuma Wiki + Beef', 'ugali_sukuma_nyama', 'Most popular Kenyan combination',
  3, 'Recipe note: Most popular Kenyan combination. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'lunch';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.6, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'maize_flour'
WHERE r.slug = 'ugali_sukuma_nyama';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'sukuma_wiki'
WHERE r.slug = 'ugali_sukuma_nyama';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.4, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'beef'
WHERE r.slug = 'ugali_sukuma_nyama';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.3, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'tomatoes'
WHERE r.slug = 'ugali_sukuma_nyama';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'onions'
WHERE r.slug = 'ugali_sukuma_nyama';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.1, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'cooking_oil'
WHERE r.slug = 'ugali_sukuma_nyama';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.3, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'spices'
WHERE r.slug = 'ugali_sukuma_nyama';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Ugali + Sukuma + Chicken', 'ugali_sukuma_chicken', 'Family favourite',
  3, 'Recipe note: Family favourite. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'lunch';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.6, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'maize_flour'
WHERE r.slug = 'ugali_sukuma_chicken';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'sukuma_wiki'
WHERE r.slug = 'ugali_sukuma_chicken';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.5, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'chicken'
WHERE r.slug = 'ugali_sukuma_chicken';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.3, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'tomatoes'
WHERE r.slug = 'ugali_sukuma_chicken';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'onions'
WHERE r.slug = 'ugali_sukuma_chicken';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.1, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'cooking_oil'
WHERE r.slug = 'ugali_sukuma_chicken';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Githeri (Maize & Beans)', 'githeri', 'Very affordable one-pot meal',
  3, 'Recipe note: Very affordable one-pot meal. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'lunch';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.4, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'beans'
WHERE r.slug = 'githeri';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'maize_flour'
WHERE r.slug = 'githeri';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.5, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'potatoes'
WHERE r.slug = 'githeri';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'carrots'
WHERE r.slug = 'githeri';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'onions'
WHERE r.slug = 'githeri';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.1, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'cooking_oil'
WHERE r.slug = 'githeri';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'spices'
WHERE r.slug = 'githeri';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Mukimo + Stew', 'mukimo', 'Central Kenya classic',
  3, 'Recipe note: Central Kenya classic. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'lunch';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 1, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'potatoes'
WHERE r.slug = 'mukimo';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'maize_flour'
WHERE r.slug = 'mukimo';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'beans'
WHERE r.slug = 'mukimo';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 1, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'sukuma_wiki'
WHERE r.slug = 'mukimo';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.3, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'beef'
WHERE r.slug = 'mukimo';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'onions'
WHERE r.slug = 'mukimo';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'tomatoes'
WHERE r.slug = 'mukimo';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Chapati + Ndengu', 'chapati_ndengu', 'Popular & filling',
  3, 'Recipe note: Popular & filling. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'lunch';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.5, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'wheat_flour'
WHERE r.slug = 'chapati_ndengu';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.4, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'ndengu'
WHERE r.slug = 'chapati_ndengu';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.15, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'cooking_oil'
WHERE r.slug = 'chapati_ndengu';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'onions'
WHERE r.slug = 'chapati_ndengu';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'tomatoes'
WHERE r.slug = 'chapati_ndengu';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'spices'
WHERE r.slug = 'chapati_ndengu';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Chapati + Beans Stew', 'chapati_beans', 'Budget-friendly favourite',
  3, 'Recipe note: Budget-friendly favourite. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'lunch';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.5, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'wheat_flour'
WHERE r.slug = 'chapati_beans';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.4, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'beans'
WHERE r.slug = 'chapati_beans';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.15, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'cooking_oil'
WHERE r.slug = 'chapati_beans';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'onions'
WHERE r.slug = 'chapati_beans';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.25, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'tomatoes'
WHERE r.slug = 'chapati_beans';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.15, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'carrots'
WHERE r.slug = 'chapati_beans';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Rice + Chicken Stew', 'rice_chicken', 'Weekend special',
  3, 'Recipe note: Weekend special. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'lunch';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.5, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'rice'
WHERE r.slug = 'rice_chicken';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.5, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'chicken'
WHERE r.slug = 'rice_chicken';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.3, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'tomatoes'
WHERE r.slug = 'rice_chicken';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.25, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'onions'
WHERE r.slug = 'rice_chicken';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'carrots'
WHERE r.slug = 'rice_chicken';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.1, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'cooking_oil'
WHERE r.slug = 'rice_chicken';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.3, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'spices'
WHERE r.slug = 'rice_chicken';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Rice + Beans', 'rice_beans', 'Simple & cheap',
  3, 'Recipe note: Simple & cheap. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'lunch';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.5, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'rice'
WHERE r.slug = 'rice_beans';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.4, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'beans'
WHERE r.slug = 'rice_beans';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'onions'
WHERE r.slug = 'rice_beans';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'tomatoes'
WHERE r.slug = 'rice_beans';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.1, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'cooking_oil'
WHERE r.slug = 'rice_beans';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Matoke + Beef Stew', 'matoke_stew', 'Western Kenya favourite',
  3, 'Recipe note: Western Kenya favourite. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'lunch';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 1.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'matoke'
WHERE r.slug = 'matoke_stew';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.35, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'beef'
WHERE r.slug = 'matoke_stew';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.3, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'tomatoes'
WHERE r.slug = 'matoke_stew';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.25, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'onions'
WHERE r.slug = 'matoke_stew';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.1, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'cooking_oil'
WHERE r.slug = 'matoke_stew';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'spices'
WHERE r.slug = 'matoke_stew';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Ugali + Omena + Sukuma', 'omena_ugali', 'Very affordable protein option',
  3, 'Recipe note: Very affordable protein option. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'lunch';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.6, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'maize_flour'
WHERE r.slug = 'omena_ugali';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 1, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'omena'
WHERE r.slug = 'omena_ugali';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'sukuma_wiki'
WHERE r.slug = 'omena_ugali';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'tomatoes'
WHERE r.slug = 'omena_ugali';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'onions'
WHERE r.slug = 'omena_ugali';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.1, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'cooking_oil'
WHERE r.slug = 'omena_ugali';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Ugali + Tilapia + Sukuma', 'fish_ugali', 'Nutritious lake fish meal',
  3, 'Recipe note: Nutritious lake fish meal. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'lunch';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.6, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'maize_flour'
WHERE r.slug = 'fish_ugali';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.6, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'fish_tilapia'
WHERE r.slug = 'fish_ugali';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'sukuma_wiki'
WHERE r.slug = 'fish_ugali';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.3, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'tomatoes'
WHERE r.slug = 'fish_ugali';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.25, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'onions'
WHERE r.slug = 'fish_ugali';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.15, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'cooking_oil'
WHERE r.slug = 'fish_ugali';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Potato Stew + Chapati', 'potato_stew', 'Comfort food',
  3, 'Recipe note: Comfort food. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'lunch';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 1.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'potatoes'
WHERE r.slug = 'potato_stew';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.4, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'wheat_flour'
WHERE r.slug = 'potato_stew';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.25, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'onions'
WHERE r.slug = 'potato_stew';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.3, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'tomatoes'
WHERE r.slug = 'potato_stew';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'carrots'
WHERE r.slug = 'potato_stew';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.15, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'cooking_oil'
WHERE r.slug = 'potato_stew';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Mandazi', 'mandazi', 'East African lightly sweetened fried dough',
  4, 'Recipe note: East African lightly sweetened fried dough. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'breakfast';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.5, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'wheat_flour'
WHERE r.slug = 'mandazi';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.1, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'sugar'
WHERE r.slug = 'mandazi';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.5, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'milk'
WHERE r.slug = 'mandazi';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'cooking_oil'
WHERE r.slug = 'mandazi';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'baking_powder'
WHERE r.slug = 'mandazi';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Mahamri', 'mahamri', 'Coastal coconut and cardamom breakfast bread',
  4, 'Recipe note: Coastal coconut and cardamom breakfast bread. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'breakfast';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.5, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'wheat_flour'
WHERE r.slug = 'mahamri';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.5, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'coconut_milk'
WHERE r.slug = 'mahamri';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.1, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'sugar'
WHERE r.slug = 'mahamri';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.1, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'cardamom'
WHERE r.slug = 'mahamri';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'cooking_oil'
WHERE r.slug = 'mahamri';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Boiled Maize', 'boiled_maize', 'Simple boiled maize snack or breakfast',
  4, 'Recipe note: Simple boiled maize snack or breakfast. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'breakfast';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.8, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'maize_kernels'
WHERE r.slug = 'boiled_maize';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.05, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'salt'
WHERE r.slug = 'boiled_maize';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Sweet Potato and Groundnut Stew', 'sweet_potato_groundnut', 'Sweet potatoes simmered in a groundnut sauce',
  4, 'Recipe note: Sweet potatoes simmered in a groundnut sauce. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'lunch';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.8, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'sweet_potato'
WHERE r.slug = 'sweet_potato_groundnut';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'groundnuts'
WHERE r.slug = 'sweet_potato_groundnut';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'tomatoes'
WHERE r.slug = 'sweet_potato_groundnut';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.15, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'onions'
WHERE r.slug = 'sweet_potato_groundnut';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Uji wa Wimbi (Millet Porridge)', 'millet_porridge', 'Traditional finger millet porridge',
  4, 'Recipe note: Traditional finger millet porridge. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'breakfast';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.3, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'millet_flour'
WHERE r.slug = 'millet_porridge';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.5, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'milk'
WHERE r.slug = 'millet_porridge';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.05, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'sugar'
WHERE r.slug = 'millet_porridge';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Uji wa Mtama (Sorghum Porridge)', 'sorghum_porridge', 'Warm sorghum porridge',
  4, 'Recipe note: Warm sorghum porridge. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'breakfast';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.3, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'sorghum_flour'
WHERE r.slug = 'sorghum_porridge';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.5, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'milk'
WHERE r.slug = 'sorghum_porridge';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.05, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'sugar'
WHERE r.slug = 'sorghum_porridge';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Kenyan Pancakes', 'kenyan_pancakes', 'Soft pan-cooked pancakes for breakfast',
  4, 'Recipe note: Soft pan-cooked pancakes for breakfast. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'breakfast';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.4, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'wheat_flour'
WHERE r.slug = 'kenyan_pancakes';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.1, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'eggs'
WHERE r.slug = 'kenyan_pancakes';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.5, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'milk'
WHERE r.slug = 'kenyan_pancakes';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.05, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'sugar'
WHERE r.slug = 'kenyan_pancakes';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.05, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'cooking_oil'
WHERE r.slug = 'kenyan_pancakes';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Boiled Arrowroot and Tea', 'arrowroot_tea', 'Boiled nduma served with Kenyan tea',
  4, 'Recipe note: Boiled nduma served with Kenyan tea. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'breakfast';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.8, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'arrowroot'
WHERE r.slug = 'arrowroot_tea';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.1, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'tea_leaves'
WHERE r.slug = 'arrowroot_tea';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.5, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'milk'
WHERE r.slug = 'arrowroot_tea';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.05, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'sugar'
WHERE r.slug = 'arrowroot_tea';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Githeri with Avocado', 'githeri_avocado', 'Maize and beans served with fresh avocado',
  4, 'Recipe note: Maize and beans served with fresh avocado. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'lunch';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.3, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'beans'
WHERE r.slug = 'githeri_avocado';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.3, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'maize_kernels'
WHERE r.slug = 'githeri_avocado';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.3, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'potatoes'
WHERE r.slug = 'githeri_avocado';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.1, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'onions'
WHERE r.slug = 'githeri_avocado';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.5, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'avocado'
WHERE r.slug = 'githeri_avocado';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Beef Pilau', 'beef_pilau', 'Spiced rice cooked with beef',
  4, 'Recipe note: Spiced rice cooked with beef. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'supper';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.6, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'rice'
WHERE r.slug = 'beef_pilau';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.4, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'beef'
WHERE r.slug = 'beef_pilau';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'onions'
WHERE r.slug = 'beef_pilau';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.1, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'cooking_oil'
WHERE r.slug = 'beef_pilau';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.3, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'spices'
WHERE r.slug = 'beef_pilau';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Chicken Pilau', 'chicken_pilau', 'Kenyan spiced rice with chicken',
  4, 'Recipe note: Kenyan spiced rice with chicken. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'supper';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.6, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'rice'
WHERE r.slug = 'chicken_pilau';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.4, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'chicken'
WHERE r.slug = 'chicken_pilau';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'onions'
WHERE r.slug = 'chicken_pilau';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.1, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'cooking_oil'
WHERE r.slug = 'chicken_pilau';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.3, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'spices'
WHERE r.slug = 'chicken_pilau';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Wali wa Nazi (Coconut Rice)', 'wali_wa_nazi', 'Coastal rice gently cooked in coconut milk',
  4, 'Recipe note: Coastal rice gently cooked in coconut milk. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'supper';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.6, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'rice'
WHERE r.slug = 'wali_wa_nazi';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.7, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'coconut_milk'
WHERE r.slug = 'wali_wa_nazi';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.1, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'onions'
WHERE r.slug = 'wali_wa_nazi';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.05, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'salt'
WHERE r.slug = 'wali_wa_nazi';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Maharagwe ya Nazi', 'maharagwe_ya_nazi', 'Beans simmered in a coastal coconut sauce',
  4, 'Recipe note: Beans simmered in a coastal coconut sauce. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'supper';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.4, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'beans'
WHERE r.slug = 'maharagwe_ya_nazi';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.5, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'coconut_milk'
WHERE r.slug = 'maharagwe_ya_nazi';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'tomatoes'
WHERE r.slug = 'maharagwe_ya_nazi';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.15, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'onions'
WHERE r.slug = 'maharagwe_ya_nazi';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Ndengu Curry', 'ndengu_curry', 'Green grams in a gently spiced tomato stew',
  4, 'Recipe note: Green grams in a gently spiced tomato stew. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'supper';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.4, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'ndengu'
WHERE r.slug = 'ndengu_curry';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.25, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'tomatoes'
WHERE r.slug = 'ndengu_curry';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.15, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'onions'
WHERE r.slug = 'ndengu_curry';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'curry_powder'
WHERE r.slug = 'ndengu_curry';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.08, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'cooking_oil'
WHERE r.slug = 'ndengu_curry';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Njahi Stew', 'njahi_stew', 'Black beans simmered with vegetables',
  4, 'Recipe note: Black beans simmered with vegetables. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'supper';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.4, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'njahi'
WHERE r.slug = 'njahi_stew';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'tomatoes'
WHERE r.slug = 'njahi_stew';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.15, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'onions'
WHERE r.slug = 'njahi_stew';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.15, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'carrots'
WHERE r.slug = 'njahi_stew';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.08, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'cooking_oil'
WHERE r.slug = 'njahi_stew';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Lentil Curry', 'lentil_curry', 'Quick lentil stew with Kenyan pantry spices',
  4, 'Recipe note: Quick lentil stew with Kenyan pantry spices. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'supper';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.4, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'lentils'
WHERE r.slug = 'lentil_curry';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'tomatoes'
WHERE r.slug = 'lentil_curry';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.15, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'onions'
WHERE r.slug = 'lentil_curry';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.15, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'curry_powder'
WHERE r.slug = 'lentil_curry';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Pumpkin Leaves with Ugali', 'pumpkin_leaves_ugali', 'Tender pumpkin leaves served with ugali',
  4, 'Recipe note: Tender pumpkin leaves served with ugali. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'lunch';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'pumpkin_leaves'
WHERE r.slug = 'pumpkin_leaves_ugali';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.5, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'maize_flour'
WHERE r.slug = 'pumpkin_leaves_ugali';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'tomatoes'
WHERE r.slug = 'pumpkin_leaves_ugali';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.1, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'onions'
WHERE r.slug = 'pumpkin_leaves_ugali';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Managu with Ugali', 'managu_ugali', 'African nightshade greens with ugali',
  4, 'Recipe note: African nightshade greens with ugali. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'lunch';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'managu'
WHERE r.slug = 'managu_ugali';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.5, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'maize_flour'
WHERE r.slug = 'managu_ugali';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.3, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'milk'
WHERE r.slug = 'managu_ugali';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.1, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'onions'
WHERE r.slug = 'managu_ugali';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Kunde with Ugali', 'kunde_ugali', 'Cowpea leaves cooked with tomato and onion',
  4, 'Recipe note: Cowpea leaves cooked with tomato and onion. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'lunch';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'kunde'
WHERE r.slug = 'kunde_ugali';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.5, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'maize_flour'
WHERE r.slug = 'kunde_ugali';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'tomatoes'
WHERE r.slug = 'kunde_ugali';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.1, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'onions'
WHERE r.slug = 'kunde_ugali';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Terere with Ugali', 'terere_ugali', 'Amaranth greens served with ugali',
  4, 'Recipe note: Amaranth greens served with ugali. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'lunch';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'amaranth_leaves'
WHERE r.slug = 'terere_ugali';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.5, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'maize_flour'
WHERE r.slug = 'terere_ugali';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'tomatoes'
WHERE r.slug = 'terere_ugali';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.1, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'onions'
WHERE r.slug = 'terere_ugali';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Matoke ya Nazi', 'matoke_coconut', 'Green bananas simmered in coconut sauce',
  4, 'Recipe note: Green bananas simmered in coconut sauce. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'supper';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.8, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'matoke'
WHERE r.slug = 'matoke_coconut';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.4, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'coconut_milk'
WHERE r.slug = 'matoke_coconut';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'tomatoes'
WHERE r.slug = 'matoke_coconut';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.15, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'onions'
WHERE r.slug = 'matoke_coconut';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Beef Stew with Rice', 'beef_stew_rice', 'Home-style beef and vegetable stew',
  4, 'Recipe note: Home-style beef and vegetable stew. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'supper';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.4, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'beef'
WHERE r.slug = 'beef_stew_rice';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.5, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'rice'
WHERE r.slug = 'beef_stew_rice';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.25, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'tomatoes'
WHERE r.slug = 'beef_stew_rice';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.15, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'onions'
WHERE r.slug = 'beef_stew_rice';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.15, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'carrots'
WHERE r.slug = 'beef_stew_rice';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Tilapia Tomato Stew', 'fish_tomato_stew', 'Tilapia simmered with fresh tomato and coriander',
  4, 'Recipe note: Tilapia simmered with fresh tomato and coriander. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'supper';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.5, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'fish_tilapia'
WHERE r.slug = 'fish_tomato_stew';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.3, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'tomatoes'
WHERE r.slug = 'fish_tomato_stew';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.15, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'onions'
WHERE r.slug = 'fish_tomato_stew';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.5, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'coriander'
WHERE r.slug = 'fish_tomato_stew';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'lemon'
WHERE r.slug = 'fish_tomato_stew';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Kienyeji Chicken Stew', 'kienyeji_chicken', 'Chicken stew with tomato, onion, and herbs',
  4, 'Recipe note: Chicken stew with tomato, onion, and herbs. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'supper';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.6, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'chicken'
WHERE r.slug = 'kienyeji_chicken';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.3, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'tomatoes'
WHERE r.slug = 'kienyeji_chicken';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'onions'
WHERE r.slug = 'kienyeji_chicken';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.5, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'coriander'
WHERE r.slug = 'kienyeji_chicken';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'spices'
WHERE r.slug = 'kienyeji_chicken';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Nyama Choma with Kachumbari', 'nyama_choma_kachumbari', 'Grilled meat served with fresh tomato-onion salad',
  4, 'Recipe note: Grilled meat served with fresh tomato-onion salad. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'supper';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.7, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'beef'
WHERE r.slug = 'nyama_choma_kachumbari';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'tomatoes'
WHERE r.slug = 'nyama_choma_kachumbari';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.1, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'onions'
WHERE r.slug = 'nyama_choma_kachumbari';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'lemon'
WHERE r.slug = 'nyama_choma_kachumbari';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.05, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'salt'
WHERE r.slug = 'nyama_choma_kachumbari';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Fried Githeri', 'fried_githeri', 'Cooked maize and beans fried with tomato and onion',
  4, 'Recipe note: Cooked maize and beans fried with tomato and onion. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'lunch';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.3, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'beans'
WHERE r.slug = 'fried_githeri';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.3, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'maize_kernels'
WHERE r.slug = 'fried_githeri';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'tomatoes'
WHERE r.slug = 'fried_githeri';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.15, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'onions'
WHERE r.slug = 'fried_githeri';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.08, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'cooking_oil'
WHERE r.slug = 'fried_githeri';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Vegetarian Mukimo', 'vegetarian_mukimo', 'Mashed potatoes with maize, peas, and greens',
  4, 'Recipe note: Mashed potatoes with maize, peas, and greens. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'lunch';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.8, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'potatoes'
WHERE r.slug = 'vegetarian_mukimo';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'maize_kernels'
WHERE r.slug = 'vegetarian_mukimo';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'peas'
WHERE r.slug = 'vegetarian_mukimo';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.5, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'pumpkin_leaves'
WHERE r.slug = 'vegetarian_mukimo';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Irio', 'irio', 'Central Kenyan mashed potatoes, peas, and maize',
  4, 'Recipe note: Central Kenyan mashed potatoes, peas, and maize. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'lunch';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.7, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'potatoes'
WHERE r.slug = 'irio';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.3, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'peas'
WHERE r.slug = 'irio';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'maize_kernels'
WHERE r.slug = 'irio';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.05, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'salt'
WHERE r.slug = 'irio';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Chapati with Bean Curry', 'chapati_beans_curry', 'Chapati served with spiced bean curry',
  4, 'Recipe note: Chapati served with spiced bean curry. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'supper';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.5, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'wheat_flour'
WHERE r.slug = 'chapati_beans_curry';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.35, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'beans'
WHERE r.slug = 'chapati_beans_curry';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'tomatoes'
WHERE r.slug = 'chapati_beans_curry';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.15, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'onions'
WHERE r.slug = 'chapati_beans_curry';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.1, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'curry_powder'
WHERE r.slug = 'chapati_beans_curry';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Potato and Pea Curry', 'potato_pea_curry', 'Potatoes and peas simmered in a mild curry',
  4, 'Recipe note: Potatoes and peas simmered in a mild curry. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'supper';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.6, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'potatoes'
WHERE r.slug = 'potato_pea_curry';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.3, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'peas'
WHERE r.slug = 'potato_pea_curry';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'tomatoes'
WHERE r.slug = 'potato_pea_curry';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.15, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'onions'
WHERE r.slug = 'potato_pea_curry';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.15, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'curry_powder'
WHERE r.slug = 'potato_pea_curry';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Cabbage and Beef Stew', 'cabbage_beef_stew', 'Cabbage and beef cooked together in a tomato stew',
  4, 'Recipe note: Cabbage and beef cooked together in a tomato stew. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'supper';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.7, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'cabbage'
WHERE r.slug = 'cabbage_beef_stew';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.35, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'beef'
WHERE r.slug = 'cabbage_beef_stew';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'tomatoes'
WHERE r.slug = 'cabbage_beef_stew';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.15, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'onions'
WHERE r.slug = 'cabbage_beef_stew';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Spinach and Lentil Stew', 'spinach_lentils', 'Lentils and spinach simmered with tomato',
  4, 'Recipe note: Lentils and spinach simmered with tomato. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'supper';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 1.5, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'spinach'
WHERE r.slug = 'spinach_lentils';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.3, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'lentils'
WHERE r.slug = 'spinach_lentils';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'tomatoes'
WHERE r.slug = 'spinach_lentils';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.15, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'onions'
WHERE r.slug = 'spinach_lentils';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Pumpkin Stew', 'pumpkin_stew', 'Pumpkin pieces cooked in a light coconut and tomato sauce',
  4, 'Recipe note: Pumpkin pieces cooked in a light coconut and tomato sauce. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'supper';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.6, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'pumpkin'
WHERE r.slug = 'pumpkin_stew';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'tomatoes'
WHERE r.slug = 'pumpkin_stew';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.15, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'onions'
WHERE r.slug = 'pumpkin_stew';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'coconut_milk'
WHERE r.slug = 'pumpkin_stew';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Maize and Beans Stew', 'maize_beans_stew', 'One-pot maize and bean stew',
  4, 'Recipe note: One-pot maize and bean stew. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'supper';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.35, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'maize_kernels'
WHERE r.slug = 'maize_beans_stew';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.35, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'beans'
WHERE r.slug = 'maize_beans_stew';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'tomatoes'
WHERE r.slug = 'maize_beans_stew';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.15, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'onions'
WHERE r.slug = 'maize_beans_stew';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.1, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'carrots'
WHERE r.slug = 'maize_beans_stew';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Cassava and Bean Stew', 'cassava_stew', 'Cassava simmered with beans and vegetables',
  4, 'Recipe note: Cassava simmered with beans and vegetables. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'lunch';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.7, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'cassava'
WHERE r.slug = 'cassava_stew';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.3, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'beans'
WHERE r.slug = 'cassava_stew';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'tomatoes'
WHERE r.slug = 'cassava_stew';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.15, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'onions'
WHERE r.slug = 'cassava_stew';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Mbaazi za Nazi', 'mbaazi_coconut', 'Coastal pigeon peas cooked in coconut milk',
  4, 'Recipe note: Coastal pigeon peas cooked in coconut milk. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'supper';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.4, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'pigeon_peas'
WHERE r.slug = 'mbaazi_coconut';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.5, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'coconut_milk'
WHERE r.slug = 'mbaazi_coconut';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.1, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'onions'
WHERE r.slug = 'mbaazi_coconut';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.15, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'tomatoes'
WHERE r.slug = 'mbaazi_coconut';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Pasta with Beef Tomato Sauce', 'pasta_beef', 'Pasta with a simple minced beef and tomato sauce',
  4, 'Recipe note: Pasta with a simple minced beef and tomato sauce. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'supper';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.7, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'pasta'
WHERE r.slug = 'pasta_beef';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.3, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'beef'
WHERE r.slug = 'pasta_beef';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.25, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'tomatoes'
WHERE r.slug = 'pasta_beef';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.15, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'onions'
WHERE r.slug = 'pasta_beef';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Boiled Cassava', 'cassava_breakfast', 'Boiled cassava served as a filling breakfast',
  4, 'Recipe note: Boiled cassava served as a filling breakfast. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'breakfast';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.8, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'cassava'
WHERE r.slug = 'cassava_breakfast';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.03, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'salt'
WHERE r.slug = 'cassava_breakfast';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Pumpkin Porridge', 'pumpkin_porridge', 'Mild porridge with pumpkin and maize flour',
  4, 'Recipe note: Mild porridge with pumpkin and maize flour. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'breakfast';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.3, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'pumpkin'
WHERE r.slug = 'pumpkin_porridge';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'maize_flour'
WHERE r.slug = 'pumpkin_porridge';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.4, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'milk'
WHERE r.slug = 'pumpkin_porridge';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.04, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'sugar'
WHERE r.slug = 'pumpkin_porridge';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Sukuma Wiki with Groundnuts', 'groundnut_sukuma', 'Greens cooked with groundnuts and served with ugali',
  4, 'Recipe note: Greens cooked with groundnuts and served with ugali. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'lunch';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'sukuma_wiki'
WHERE r.slug = 'groundnut_sukuma';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.15, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'groundnuts'
WHERE r.slug = 'groundnut_sukuma';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'tomatoes'
WHERE r.slug = 'groundnut_sukuma';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.1, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'onions'
WHERE r.slug = 'groundnut_sukuma';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.5, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'maize_flour'
WHERE r.slug = 'groundnut_sukuma';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Matoke with Groundnut Sauce', 'matoke_groundnut', 'Green bananas served with a groundnut sauce',
  4, 'Recipe note: Green bananas served with a groundnut sauce. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'supper';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.8, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'matoke'
WHERE r.slug = 'matoke_groundnut';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'groundnuts'
WHERE r.slug = 'matoke_groundnut';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'tomatoes'
WHERE r.slug = 'matoke_groundnut';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.1, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'onions'
WHERE r.slug = 'matoke_groundnut';

INSERT IGNORE INTO recipes (category_id, name, slug, description, servings, instructions, is_public, is_approved)
SELECT id, 'Vegetable Pilau', 'vegetable_pilau', 'Spiced rice with vegetables',
  4, 'Recipe note: Spiced rice with vegetables. Full preparation steps are not yet recorded in the catalogue.', 1, 1
FROM recipe_categories WHERE slug = 'supper';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.6, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'rice'
WHERE r.slug = 'vegetable_pilau';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'carrots'
WHERE r.slug = 'vegetable_pilau';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'peas'
WHERE r.slug = 'vegetable_pilau';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.15, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'onions'
WHERE r.slug = 'vegetable_pilau';

INSERT IGNORE INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT r.id, i.id, 0.2, i.default_unit
FROM recipes r
JOIN ingredients i ON i.slug = 'spices'
WHERE r.slug = 'vegetable_pilau';
