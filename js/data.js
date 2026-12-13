// ==================== INGREDIENT PRICES (KES) ====================
const INGREDIENTS = {
  "maize_flour":       { name: "Maize Flour (Ugali)", unit: "2kg", local: 160, supermarket: 190 },
  "rice":              { name: "Rice", unit: "2kg", local: 280, supermarket: 340 },
  "wheat_flour":       { name: "Wheat Flour", unit: "2kg", local: 180, supermarket: 210 },
  "cooking_oil":       { name: "Cooking Oil", unit: "1L", local: 250, supermarket: 290 },
  "sugar":             { name: "Sugar", unit: "1kg", local: 160, supermarket: 180 },
  "tea_leaves":        { name: "Tea Leaves", unit: "250g", local: 120, supermarket: 150 },
  "milk":              { name: "Fresh Milk", unit: "500ml", local: 55, supermarket: 70 },
  "chicken":           { name: "Chicken", unit: "kg", local: 380, supermarket: 450 },
  "beef":              { name: "Beef", unit: "kg", local: 480, supermarket: 550 },
  "fish_tilapia":      { name: "Tilapia Fish", unit: "kg", local: 350, supermarket: 420 },
  "omena":             { name: "Omena (Dried)", unit: "250g", local: 100, supermarket: 130 },
  "eggs":              { name: "Eggs", unit: "tray (30)", local: 420, supermarket: 480 },
  "beans":             { name: "Beans (Nyayo/Rosecoco)", unit: "kg", local: 140, supermarket: 170 },
  "ndengu":            { name: "Ndengu (Green Grams)", unit: "kg", local: 150, supermarket: 180 },
  "njahi":             { name: "Njahi (Black Beans)", unit: "kg", local: 160, supermarket: 190 },
  "lentils":           { name: "Lentils", unit: "kg", local: 180, supermarket: 220 },
  "sukuma_wiki":       { name: "Sukuma Wiki", unit: "bunch", local: 25, supermarket: 40 },
  "spinach":           { name: "Spinach", unit: "bunch", local: 30, supermarket: 45 },
  "cabbage":           { name: "Cabbage", unit: "piece", local: 50, supermarket: 70 },
  "tomatoes":          { name: "Tomatoes", unit: "kg", local: 70, supermarket: 100 },
  "onions":            { name: "Onions", unit: "kg", local: 60, supermarket: 90 },
  "carrots":           { name: "Carrots", unit: "kg", local: 80, supermarket: 110 },
  "potatoes":          { name: "Irish Potatoes", unit: "kg", local: 70, supermarket: 95 },
  "sweet_potato":      { name: "Sweet Potatoes", unit: "kg", local: 60, supermarket: 85 },
  "matoke":            { name: "Matoke (Green Bananas)", unit: "kg", local: 50, supermarket: 75 },
  "garlic":            { name: "Garlic", unit: "head", local: 15, supermarket: 25 },
  "ginger":            { name: "Ginger", unit: "piece", local: 20, supermarket: 30 },
  "bread":             { name: "Bread (Loaf)", unit: "piece", local: 60, supermarket: 75 },
  "avocado":           { name: "Avocado", unit: "piece", local: 25, supermarket: 40 },
  "banana":            { name: "Ripe Bananas", unit: "bunch", local: 50, supermarket: 70 },
  "salt":              { name: "Salt", unit: "500g", local: 30, supermarket: 40 },
  "spices":            { name: "Mixed Spices", unit: "pack", local: 50, supermarket: 70 },
  "maize_kernels":     { name: "Dry Maize Kernels", unit: "kg", local: 100, supermarket: 130 },
  "coconut_milk":      { name: "Coconut Milk", unit: "400ml", local: 100, supermarket: 140 },
  "peas":              { name: "Green Peas", unit: "kg", local: 150, supermarket: 190 },
  "coriander":         { name: "Coriander (Dhania)", unit: "bunch", local: 20, supermarket: 35 },
  "curry_powder":      { name: "Curry Powder", unit: "pack", local: 45, supermarket: 65 },
  "coconut":           { name: "Fresh Coconut", unit: "piece", local: 60, supermarket: 90 },
  "cassava":           { name: "Cassava", unit: "kg", local: 70, supermarket: 100 },
  "arrowroot":         { name: "Arrowroot (Nduma)", unit: "kg", local: 80, supermarket: 110 },
  "millet_flour":      { name: "Finger Millet Flour", unit: "kg", local: 130, supermarket: 165 },
  "sorghum_flour":     { name: "Sorghum Flour", unit: "kg", local: 120, supermarket: 155 },
  "baking_powder":     { name: "Baking Powder", unit: "100g", local: 45, supermarket: 60 },
  "cardamom":          { name: "Cardamom", unit: "50g", local: 70, supermarket: 100 },
  "groundnuts":        { name: "Groundnuts", unit: "kg", local: 220, supermarket: 280 },
  "pumpkin":           { name: "Pumpkin", unit: "piece", local: 100, supermarket: 140 },
  "pumpkin_leaves":    { name: "Pumpkin Leaves", unit: "bunch", local: 30, supermarket: 45 },
  "managu":            { name: "African Nightshade (Managu)", unit: "bunch", local: 35, supermarket: 50 },
  "kunde":             { name: "Cowpea Leaves (Kunde)", unit: "bunch", local: 30, supermarket: 45 },
  "amaranth_leaves":   { name: "Amaranth Leaves (Terere)", unit: "bunch", local: 30, supermarket: 45 },
  "lemon":             { name: "Lemon", unit: "piece", local: 15, supermarket: 25 },
  "pigeon_peas":       { name: "Pigeon Peas (Mbaazi)", unit: "kg", local: 180, supermarket: 230 },
  "pasta":             { name: "Pasta", unit: "500g", local: 100, supermarket: 140 },
  "maize_meal":        { name: "Maize Meal", unit: "2kg", local: 160, supermarket: 190 },
  "chickpeas":         { name: "Chickpeas", unit: "kg", local: 220, supermarket: 280 },
  "black_eyed_peas":   { name: "Black-eyed Peas", unit: "kg", local: 180, supermarket: 230 },
  "kidney_beans":      { name: "Kidney Beans", unit: "kg", local: 180, supermarket: 230 },
  "soybeans":          { name: "Soybeans", unit: "kg", local: 170, supermarket: 220 },
  "goat_meat":         { name: "Goat Meat", unit: "kg", local: 650, supermarket: 750 },
  "lamb":              { name: "Lamb", unit: "kg", local: 750, supermarket: 900 },
  "minced_beef":       { name: "Minced Beef", unit: "kg", local: 500, supermarket: 600 },
  "sausages":          { name: "Sausages", unit: "pack", local: 220, supermarket: 280 },
  "sardines":          { name: "Sardines", unit: "tin", local: 100, supermarket: 140 },
  "dried_milk":        { name: "Powdered Milk", unit: "400g", local: 250, supermarket: 310 },
  "yoghurt":           { name: "Plain Yoghurt", unit: "500ml", local: 100, supermarket: 140 },
  "butter":            { name: "Butter", unit: "250g", local: 240, supermarket: 300 },
  "margarine":         { name: "Margarine", unit: "250g", local: 100, supermarket: 140 },
  "cheese":            { name: "Cheese", unit: "200g", local: 250, supermarket: 320 },
  "honey":             { name: "Honey", unit: "250g", local: 250, supermarket: 350 },
  "peanut_butter":     { name: "Peanut Butter", unit: "250g", local: 220, supermarket: 300 },
  "raisins":           { name: "Raisins", unit: "250g", local: 180, supermarket: 240 },
  "dates":             { name: "Dates", unit: "250g", local: 180, supermarket: 250 },
  "orange":            { name: "Oranges", unit: "piece", local: 15, supermarket: 25 },
  "mango":             { name: "Mango", unit: "piece", local: 30, supermarket: 50 },
  "pawpaw":            { name: "Pawpaw", unit: "piece", local: 80, supermarket: 120 },
  "pineapple":         { name: "Pineapple", unit: "piece", local: 100, supermarket: 150 },
  "watermelon":        { name: "Watermelon", unit: "piece", local: 180, supermarket: 250 },
  "guava":             { name: "Guava", unit: "piece", local: 15, supermarket: 25 },
  "passion_fruit":     { name: "Passion Fruit", unit: "piece", local: 15, supermarket: 25 },
  "kale":              { name: "Kale", unit: "bunch", local: 30, supermarket: 45 },
  "lettuce":           { name: "Lettuce", unit: "head", local: 60, supermarket: 90 },
  "green_pepper":      { name: "Green Pepper", unit: "piece", local: 20, supermarket: 35 },
  "cucumber":          { name: "Cucumber", unit: "piece", local: 25, supermarket: 40 },
  "beetroot":          { name: "Beetroot", unit: "kg", local: 90, supermarket: 120 },
  "pumpkin_seed":      { name: "Pumpkin Seeds", unit: "250g", local: 180, supermarket: 240 },
  "sesame":            { name: "Sesame Seeds", unit: "100g", local: 90, supermarket: 130 },
  "bay_leaf":          { name: "Bay Leaves", unit: "pack", local: 40, supermarket: 60 },
  "cumin":             { name: "Cumin", unit: "50g", local: 50, supermarket: 75 },
  "turmeric":          { name: "Turmeric", unit: "50g", local: 45, supermarket: 70 },
  "cinnamon":          { name: "Cinnamon", unit: "50g", local: 55, supermarket: 80 },
  "cloves":            { name: "Cloves", unit: "50g", local: 70, supermarket: 100 },
  "stock_cubes":       { name: "Stock Cubes", unit: "pack", local: 50, supermarket: 75 },
  "tomato_paste":      { name: "Tomato Paste", unit: "tin", local: 60, supermarket: 90 },
  "soy_sauce":         { name: "Soy Sauce", unit: "150ml", local: 100, supermarket: 150 },
  "vinegar":           { name: "Vinegar", unit: "250ml", local: 60, supermarket: 90 },
  "cornstarch":        { name: "Cornstarch", unit: "200g", local: 80, supermarket: 110 },
  "sweet_corn":        { name: "Sweet Corn", unit: "tin", local: 100, supermarket: 140 },
  "green_chilies":     { name: "Green Chillies", unit: "bunch", local: 20, supermarket: 35 },
  "spring_onions":     { name: "Spring Onions", unit: "bunch", local: 30, supermarket: 45 },
  "cauliflower":       { name: "Cauliflower", unit: "piece", local: 100, supermarket: 150 },
  "broccoli":          { name: "Broccoli", unit: "piece", local: 100, supermarket: 150 },
  "eggplant":          { name: "Eggplant", unit: "piece", local: 35, supermarket: 50 },
  "zucchini":          { name: "Zucchini", unit: "piece", local: 35, supermarket: 50 }
};

// ==================== KENYAN RECIPES ====================
const RECIPES = [
  {
    id: "uji",
    name: "Uji (Porridge)",
    type: "breakfast",
    servings: 3,
    ingredients: [
      { id: "maize_flour", qty: 0.3 },
      { id: "milk", qty: 1 },
      { id: "sugar", qty: 0.1 }
    ],
    notes: "Simple & filling traditional porridge"
  },
  {
    id: "eggs_chapati",
    name: "Eggs + Chapati",
    type: "breakfast",
    servings: 3,
    ingredients: [
      { id: "eggs", qty: 0.2 },
      { id: "wheat_flour", qty: 0.4 },
      { id: "cooking_oil", qty: 0.1 },
      { id: "onions", qty: 0.1 }
    ],
    notes: "Classic Kenyan breakfast"
  },
  {
    id: "bread_eggs",
    name: "Bread + Fried Eggs",
    type: "breakfast",
    servings: 3,
    ingredients: [
      { id: "bread", qty: 1 },
      { id: "eggs", qty: 0.2 },
      { id: "cooking_oil", qty: 0.05 },
      { id: "tomatoes", qty: 0.2 }
    ],
    notes: "Quick breakfast"
  },
  {
    id: "sweet_potato_bf",
    name: "Boiled Sweet Potatoes + Tea",
    type: "breakfast",
    servings: 3,
    ingredients: [
      { id: "sweet_potato", qty: 1 },
      { id: "tea_leaves", qty: 0.1 },
      { id: "milk", qty: 0.5 },
      { id: "sugar", qty: 0.05 }
    ],
    notes: "Healthy & affordable"
  },
  {
    id: "ugali_sukuma_nyama",
    name: "Ugali + Sukuma Wiki + Beef",
    type: "lunch",
    servings: 3,
    ingredients: [
      { id: "maize_flour", qty: 0.6 },
      { id: "sukuma_wiki", qty: 2 },
      { id: "beef", qty: 0.4 },
      { id: "tomatoes", qty: 0.3 },
      { id: "onions", qty: 0.2 },
      { id: "cooking_oil", qty: 0.1 },
      { id: "spices", qty: 0.3 }
    ],
    notes: "Most popular Kenyan combination"
  },
  {
    id: "ugali_sukuma_chicken",
    name: "Ugali + Sukuma + Chicken",
    type: "lunch",
    servings: 3,
    ingredients: [
      { id: "maize_flour", qty: 0.6 },
      { id: "sukuma_wiki", qty: 2 },
      { id: "chicken", qty: 0.5 },
      { id: "tomatoes", qty: 0.3 },
      { id: "onions", qty: 0.2 },
      { id: "cooking_oil", qty: 0.1 }
    ],
    notes: "Family favourite"
  },
  {
    id: "githeri",
    name: "Githeri (Maize & Beans)",
    type: "lunch",
    servings: 3,
    ingredients: [
      { id: "beans", qty: 0.4 },
      { id: "maize_flour", qty: 0.2 },
      { id: "potatoes", qty: 0.5 },
      { id: "carrots", qty: 0.2 },
      { id: "onions", qty: 0.2 },
      { id: "cooking_oil", qty: 0.1 },
      { id: "spices", qty: 0.2 }
    ],
    notes: "Very affordable one-pot meal"
  },
  {
    id: "mukimo",
    name: "Mukimo + Stew",
    type: "lunch",
    servings: 3,
    ingredients: [
      { id: "potatoes", qty: 1 },
      { id: "maize_flour", qty: 0.2 },
      { id: "beans", qty: 0.2 },
      { id: "sukuma_wiki", qty: 1 },
      { id: "beef", qty: 0.3 },
      { id: "onions", qty: 0.2 },
      { id: "tomatoes", qty: 0.2 }
    ],
    notes: "Central Kenya classic"
  },
  {
    id: "chapati_ndengu",
    name: "Chapati + Ndengu",
    type: "lunch",
    servings: 3,
    ingredients: [
      { id: "wheat_flour", qty: 0.5 },
      { id: "ndengu", qty: 0.4 },
      { id: "cooking_oil", qty: 0.15 },
      { id: "onions", qty: 0.2 },
      { id: "tomatoes", qty: 0.2 },
      { id: "spices", qty: 0.2 }
    ],
    notes: "Popular & filling"
  },
  {
    id: "chapati_beans",
    name: "Chapati + Beans Stew",
    type: "lunch",
    servings: 3,
    ingredients: [
      { id: "wheat_flour", qty: 0.5 },
      { id: "beans", qty: 0.4 },
      { id: "cooking_oil", qty: 0.15 },
      { id: "onions", qty: 0.2 },
      { id: "tomatoes", qty: 0.25 },
      { id: "carrots", qty: 0.15 }
    ],
    notes: "Budget-friendly favourite"
  },
  {
    id: "rice_chicken",
    name: "Rice + Chicken Stew",
    type: "lunch",
    servings: 3,
    ingredients: [
      { id: "rice", qty: 0.5 },
      { id: "chicken", qty: 0.5 },
      { id: "tomatoes", qty: 0.3 },
      { id: "onions", qty: 0.25 },
      { id: "carrots", qty: 0.2 },
      { id: "cooking_oil", qty: 0.1 },
      { id: "spices", qty: 0.3 }
    ],
    notes: "Weekend special"
  },
  {
    id: "rice_beans",
    name: "Rice + Beans",
    type: "lunch",
    servings: 3,
    ingredients: [
      { id: "rice", qty: 0.5 },
      { id: "beans", qty: 0.4 },
      { id: "onions", qty: 0.2 },
      { id: "tomatoes", qty: 0.2 },
      { id: "cooking_oil", qty: 0.1 }
    ],
    notes: "Simple & cheap"
  },
  {
    id: "matoke_stew",
    name: "Matoke + Beef Stew",
    type: "lunch",
    servings: 3,
    ingredients: [
      { id: "matoke", qty: 1.2 },
      { id: "beef", qty: 0.35 },
      { id: "tomatoes", qty: 0.3 },
      { id: "onions", qty: 0.25 },
      { id: "cooking_oil", qty: 0.1 },
      { id: "spices", qty: 0.2 }
    ],
    notes: "Western Kenya favourite"
  },
  {
    id: "omena_ugali",
    name: "Ugali + Omena + Sukuma",
    type: "lunch",
    servings: 3,
    ingredients: [
      { id: "maize_flour", qty: 0.6 },
      { id: "omena", qty: 1 },
      { id: "sukuma_wiki", qty: 2 },
      { id: "tomatoes", qty: 0.2 },
      { id: "onions", qty: 0.2 },
      { id: "cooking_oil", qty: 0.1 }
    ],
    notes: "Very affordable protein option"
  },
  {
    id: "fish_ugali",
    name: "Ugali + Tilapia + Sukuma",
    type: "lunch",
    servings: 3,
    ingredients: [
      { id: "maize_flour", qty: 0.6 },
      { id: "fish_tilapia", qty: 0.6 },
      { id: "sukuma_wiki", qty: 2 },
      { id: "tomatoes", qty: 0.3 },
      { id: "onions", qty: 0.25 },
      { id: "cooking_oil", qty: 0.15 }
    ],
    notes: "Nutritious lake fish meal"
  },
  {
    id: "potato_stew",
    name: "Potato Stew + Chapati",
    type: "lunch",
    servings: 3,
    ingredients: [
      { id: "potatoes", qty: 1.2 },
      { id: "wheat_flour", qty: 0.4 },
      { id: "onions", qty: 0.25 },
      { id: "tomatoes", qty: 0.3 },
      { id: "carrots", qty: 0.2 },
      { id: "cooking_oil", qty: 0.15 }
    ],
    notes: "Comfort food"
  },
  {
    id: "mandazi",
    name: "Mandazi",
    type: "breakfast",
    servings: 4,
    ingredients: [
      { id: "wheat_flour", qty: 0.5 }, { id: "sugar", qty: 0.1 },
      { id: "milk", qty: 0.5 }, { id: "cooking_oil", qty: 0.2 },
      { id: "baking_powder", qty: 0.2 }
    ],
    notes: "East African lightly sweetened fried dough"
  },
  {
    id: "mahamri",
    name: "Mahamri",
    type: "breakfast",
    servings: 4,
    ingredients: [
      { id: "wheat_flour", qty: 0.5 }, { id: "coconut_milk", qty: 0.5 },
      { id: "sugar", qty: 0.1 }, { id: "cardamom", qty: 0.1 },
      { id: "cooking_oil", qty: 0.2 }
    ],
    notes: "Coastal coconut and cardamom breakfast bread"
  },
  {
    id: "boiled_maize",
    name: "Boiled Maize",
    type: "breakfast",
    servings: 4,
    ingredients: [
      { id: "maize_kernels", qty: 0.8 }, { id: "salt", qty: 0.05 }
    ],
    notes: "Simple boiled maize snack or breakfast"
  },
  {
    id: "sweet_potato_groundnut",
    name: "Sweet Potato and Groundnut Stew",
    type: "lunch",
    servings: 4,
    ingredients: [
      { id: "sweet_potato", qty: 0.8 }, { id: "groundnuts", qty: 0.2 },
      { id: "tomatoes", qty: 0.2 }, { id: "onions", qty: 0.15 }
    ],
    notes: "Sweet potatoes simmered in a groundnut sauce"
  },
  {
    id: "millet_porridge",
    name: "Uji wa Wimbi (Millet Porridge)",
    type: "breakfast",
    servings: 4,
    ingredients: [
      { id: "millet_flour", qty: 0.3 }, { id: "milk", qty: 0.5 },
      { id: "sugar", qty: 0.05 }
    ],
    notes: "Traditional finger millet porridge"
  },
  {
    id: "sorghum_porridge",
    name: "Uji wa Mtama (Sorghum Porridge)",
    type: "breakfast",
    servings: 4,
    ingredients: [
      { id: "sorghum_flour", qty: 0.3 }, { id: "milk", qty: 0.5 },
      { id: "sugar", qty: 0.05 }
    ],
    notes: "Warm sorghum porridge"
  },
  {
    id: "kenyan_pancakes",
    name: "Kenyan Pancakes",
    type: "breakfast",
    servings: 4,
    ingredients: [
      { id: "wheat_flour", qty: 0.4 }, { id: "eggs", qty: 0.1 },
      { id: "milk", qty: 0.5 }, { id: "sugar", qty: 0.05 },
      { id: "cooking_oil", qty: 0.05 }
    ],
    notes: "Soft pan-cooked pancakes for breakfast"
  },
  {
    id: "arrowroot_tea",
    name: "Boiled Arrowroot and Tea",
    type: "breakfast",
    servings: 4,
    ingredients: [
      { id: "arrowroot", qty: 0.8 }, { id: "tea_leaves", qty: 0.1 },
      { id: "milk", qty: 0.5 }, { id: "sugar", qty: 0.05 }
    ],
    notes: "Boiled nduma served with Kenyan tea"
  },
  {
    id: "githeri_avocado",
    name: "Githeri with Avocado",
    type: "lunch",
    servings: 4,
    ingredients: [
      { id: "beans", qty: 0.3 }, { id: "maize_kernels", qty: 0.3 },
      { id: "potatoes", qty: 0.3 }, { id: "onions", qty: 0.1 },
      { id: "avocado", qty: 0.5 }
    ],
    notes: "Maize and beans served with fresh avocado"
  },
  {
    id: "beef_pilau",
    name: "Beef Pilau",
    type: "dinner",
    servings: 4,
    ingredients: [
      { id: "rice", qty: 0.6 }, { id: "beef", qty: 0.4 },
      { id: "onions", qty: 0.2 }, { id: "cooking_oil", qty: 0.1 },
      { id: "spices", qty: 0.3 }
    ],
    notes: "Spiced rice cooked with beef"
  },
  {
    id: "chicken_pilau",
    name: "Chicken Pilau",
    type: "dinner",
    servings: 4,
    ingredients: [
      { id: "rice", qty: 0.6 }, { id: "chicken", qty: 0.4 },
      { id: "onions", qty: 0.2 }, { id: "cooking_oil", qty: 0.1 },
      { id: "spices", qty: 0.3 }
    ],
    notes: "Kenyan spiced rice with chicken"
  },
  {
    id: "wali_wa_nazi",
    name: "Wali wa Nazi (Coconut Rice)",
    type: "dinner",
    servings: 4,
    ingredients: [
      { id: "rice", qty: 0.6 }, { id: "coconut_milk", qty: 0.7 },
      { id: "onions", qty: 0.1 }, { id: "salt", qty: 0.05 }
    ],
    notes: "Coastal rice gently cooked in coconut milk"
  },
  {
    id: "maharagwe_ya_nazi",
    name: "Maharagwe ya Nazi",
    type: "dinner",
    servings: 4,
    ingredients: [
      { id: "beans", qty: 0.4 }, { id: "coconut_milk", qty: 0.5 },
      { id: "tomatoes", qty: 0.2 }, { id: "onions", qty: 0.15 }
    ],
    notes: "Beans simmered in a coastal coconut sauce"
  },
  {
    id: "ndengu_curry",
    name: "Ndengu Curry",
    type: "dinner",
    servings: 4,
    ingredients: [
      { id: "ndengu", qty: 0.4 }, { id: "tomatoes", qty: 0.25 },
      { id: "onions", qty: 0.15 }, { id: "curry_powder", qty: 0.2 },
      { id: "cooking_oil", qty: 0.08 }
    ],
    notes: "Green grams in a gently spiced tomato stew"
  },
  {
    id: "njahi_stew",
    name: "Njahi Stew",
    type: "dinner",
    servings: 4,
    ingredients: [
      { id: "njahi", qty: 0.4 }, { id: "tomatoes", qty: 0.2 },
      { id: "onions", qty: 0.15 }, { id: "carrots", qty: 0.15 },
      { id: "cooking_oil", qty: 0.08 }
    ],
    notes: "Black beans simmered with vegetables"
  },
  {
    id: "lentil_curry",
    name: "Lentil Curry",
    type: "dinner",
    servings: 4,
    ingredients: [
      { id: "lentils", qty: 0.4 }, { id: "tomatoes", qty: 0.2 },
      { id: "onions", qty: 0.15 }, { id: "curry_powder", qty: 0.15 }
    ],
    notes: "Quick lentil stew with Kenyan pantry spices"
  },
  {
    id: "pumpkin_leaves_ugali",
    name: "Pumpkin Leaves with Ugali",
    type: "lunch",
    servings: 4,
    ingredients: [
      { id: "pumpkin_leaves", qty: 2 }, { id: "maize_flour", qty: 0.5 },
      { id: "tomatoes", qty: 0.2 }, { id: "onions", qty: 0.1 }
    ],
    notes: "Tender pumpkin leaves served with ugali"
  },
  {
    id: "managu_ugali",
    name: "Managu with Ugali",
    type: "lunch",
    servings: 4,
    ingredients: [
      { id: "managu", qty: 2 }, { id: "maize_flour", qty: 0.5 },
      { id: "milk", qty: 0.3 }, { id: "onions", qty: 0.1 }
    ],
    notes: "African nightshade greens with ugali"
  },
  {
    id: "kunde_ugali",
    name: "Kunde with Ugali",
    type: "lunch",
    servings: 4,
    ingredients: [
      { id: "kunde", qty: 2 }, { id: "maize_flour", qty: 0.5 },
      { id: "tomatoes", qty: 0.2 }, { id: "onions", qty: 0.1 }
    ],
    notes: "Cowpea leaves cooked with tomato and onion"
  },
  {
    id: "terere_ugali",
    name: "Terere with Ugali",
    type: "lunch",
    servings: 4,
    ingredients: [
      { id: "amaranth_leaves", qty: 2 }, { id: "maize_flour", qty: 0.5 },
      { id: "tomatoes", qty: 0.2 }, { id: "onions", qty: 0.1 }
    ],
    notes: "Amaranth greens served with ugali"
  },
  {
    id: "matoke_coconut",
    name: "Matoke ya Nazi",
    type: "dinner",
    servings: 4,
    ingredients: [
      { id: "matoke", qty: 0.8 }, { id: "coconut_milk", qty: 0.4 },
      { id: "tomatoes", qty: 0.2 }, { id: "onions", qty: 0.15 }
    ],
    notes: "Green bananas simmered in coconut sauce"
  },
  {
    id: "beef_stew_rice",
    name: "Beef Stew with Rice",
    type: "dinner",
    servings: 4,
    ingredients: [
      { id: "beef", qty: 0.4 }, { id: "rice", qty: 0.5 },
      { id: "tomatoes", qty: 0.25 }, { id: "onions", qty: 0.15 },
      { id: "carrots", qty: 0.15 }
    ],
    notes: "Home-style beef and vegetable stew"
  },
  {
    id: "fish_tomato_stew",
    name: "Tilapia Tomato Stew",
    type: "dinner",
    servings: 4,
    ingredients: [
      { id: "fish_tilapia", qty: 0.5 }, { id: "tomatoes", qty: 0.3 },
      { id: "onions", qty: 0.15 }, { id: "coriander", qty: 0.5 },
      { id: "lemon", qty: 0.2 }
    ],
    notes: "Tilapia simmered with fresh tomato and coriander"
  },
  {
    id: "kienyeji_chicken",
    name: "Kienyeji Chicken Stew",
    type: "dinner",
    servings: 4,
    ingredients: [
      { id: "chicken", qty: 0.6 }, { id: "tomatoes", qty: 0.3 },
      { id: "onions", qty: 0.2 }, { id: "coriander", qty: 0.5 },
      { id: "spices", qty: 0.2 }
    ],
    notes: "Chicken stew with tomato, onion, and herbs"
  },
  {
    id: "nyama_choma_kachumbari",
    name: "Nyama Choma with Kachumbari",
    type: "dinner",
    servings: 4,
    ingredients: [
      { id: "beef", qty: 0.7 }, { id: "tomatoes", qty: 0.2 },
      { id: "onions", qty: 0.1 }, { id: "lemon", qty: 0.2 },
      { id: "salt", qty: 0.05 }
    ],
    notes: "Grilled meat served with fresh tomato-onion salad"
  },
  {
    id: "fried_githeri",
    name: "Fried Githeri",
    type: "lunch",
    servings: 4,
    ingredients: [
      { id: "beans", qty: 0.3 }, { id: "maize_kernels", qty: 0.3 },
      { id: "tomatoes", qty: 0.2 }, { id: "onions", qty: 0.15 },
      { id: "cooking_oil", qty: 0.08 }
    ],
    notes: "Cooked maize and beans fried with tomato and onion"
  },
  {
    id: "vegetarian_mukimo",
    name: "Vegetarian Mukimo",
    type: "lunch",
    servings: 4,
    ingredients: [
      { id: "potatoes", qty: 0.8 }, { id: "maize_kernels", qty: 0.2 },
      { id: "peas", qty: 0.2 }, { id: "pumpkin_leaves", qty: 0.5 }
    ],
    notes: "Mashed potatoes with maize, peas, and greens"
  },
  {
    id: "irio",
    name: "Irio",
    type: "lunch",
    servings: 4,
    ingredients: [
      { id: "potatoes", qty: 0.7 }, { id: "peas", qty: 0.3 },
      { id: "maize_kernels", qty: 0.2 }, { id: "salt", qty: 0.05 }
    ],
    notes: "Central Kenyan mashed potatoes, peas, and maize"
  },
  {
    id: "chapati_beans_curry",
    name: "Chapati with Bean Curry",
    type: "dinner",
    servings: 4,
    ingredients: [
      { id: "wheat_flour", qty: 0.5 }, { id: "beans", qty: 0.35 },
      { id: "tomatoes", qty: 0.2 }, { id: "onions", qty: 0.15 },
      { id: "curry_powder", qty: 0.1 }
    ],
    notes: "Chapati served with spiced bean curry"
  },
  {
    id: "potato_pea_curry",
    name: "Potato and Pea Curry",
    type: "dinner",
    servings: 4,
    ingredients: [
      { id: "potatoes", qty: 0.6 }, { id: "peas", qty: 0.3 },
      { id: "tomatoes", qty: 0.2 }, { id: "onions", qty: 0.15 },
      { id: "curry_powder", qty: 0.15 }
    ],
    notes: "Potatoes and peas simmered in a mild curry"
  },
  {
    id: "cabbage_beef_stew",
    name: "Cabbage and Beef Stew",
    type: "dinner",
    servings: 4,
    ingredients: [
      { id: "cabbage", qty: 0.7 }, { id: "beef", qty: 0.35 },
      { id: "tomatoes", qty: 0.2 }, { id: "onions", qty: 0.15 }
    ],
    notes: "Cabbage and beef cooked together in a tomato stew"
  },
  {
    id: "spinach_lentils",
    name: "Spinach and Lentil Stew",
    type: "dinner",
    servings: 4,
    ingredients: [
      { id: "spinach", qty: 1.5 }, { id: "lentils", qty: 0.3 },
      { id: "tomatoes", qty: 0.2 }, { id: "onions", qty: 0.15 }
    ],
    notes: "Lentils and spinach simmered with tomato"
  },
  {
    id: "pumpkin_stew",
    name: "Pumpkin Stew",
    type: "dinner",
    servings: 4,
    ingredients: [
      { id: "pumpkin", qty: 0.6 }, { id: "tomatoes", qty: 0.2 },
      { id: "onions", qty: 0.15 }, { id: "coconut_milk", qty: 0.2 }
    ],
    notes: "Pumpkin pieces cooked in a light coconut and tomato sauce"
  },
  {
    id: "maize_beans_stew",
    name: "Maize and Beans Stew",
    type: "dinner",
    servings: 4,
    ingredients: [
      { id: "maize_kernels", qty: 0.35 }, { id: "beans", qty: 0.35 },
      { id: "tomatoes", qty: 0.2 }, { id: "onions", qty: 0.15 },
      { id: "carrots", qty: 0.1 }
    ],
    notes: "One-pot maize and bean stew"
  },
  {
    id: "cassava_stew",
    name: "Cassava and Bean Stew",
    type: "lunch",
    servings: 4,
    ingredients: [
      { id: "cassava", qty: 0.7 }, { id: "beans", qty: 0.3 },
      { id: "tomatoes", qty: 0.2 }, { id: "onions", qty: 0.15 }
    ],
    notes: "Cassava simmered with beans and vegetables"
  },
  {
    id: "mbaazi_coconut",
    name: "Mbaazi za Nazi",
    type: "dinner",
    servings: 4,
    ingredients: [
      { id: "pigeon_peas", qty: 0.4 }, { id: "coconut_milk", qty: 0.5 },
      { id: "onions", qty: 0.1 }, { id: "tomatoes", qty: 0.15 }
    ],
    notes: "Coastal pigeon peas cooked in coconut milk"
  },
  {
    id: "pasta_beef",
    name: "Pasta with Beef Tomato Sauce",
    type: "dinner",
    servings: 4,
    ingredients: [
      { id: "pasta", qty: 0.7 }, { id: "beef", qty: 0.3 },
      { id: "tomatoes", qty: 0.25 }, { id: "onions", qty: 0.15 }
    ],
    notes: "Pasta with a simple minced beef and tomato sauce"
  },
  {
    id: "cassava_breakfast",
    name: "Boiled Cassava",
    type: "breakfast",
    servings: 4,
    ingredients: [
      { id: "cassava", qty: 0.8 }, { id: "salt", qty: 0.03 }
    ],
    notes: "Boiled cassava served as a filling breakfast"
  },
  {
    id: "pumpkin_porridge",
    name: "Pumpkin Porridge",
    type: "breakfast",
    servings: 4,
    ingredients: [
      { id: "pumpkin", qty: 0.3 }, { id: "maize_flour", qty: 0.2 },
      { id: "milk", qty: 0.4 }, { id: "sugar", qty: 0.04 }
    ],
    notes: "Mild porridge with pumpkin and maize flour"
  },
  {
    id: "groundnut_sukuma",
    name: "Sukuma Wiki with Groundnuts",
    type: "lunch",
    servings: 4,
    ingredients: [
      { id: "sukuma_wiki", qty: 2 }, { id: "groundnuts", qty: 0.15 },
      { id: "tomatoes", qty: 0.2 }, { id: "onions", qty: 0.1 },
      { id: "maize_flour", qty: 0.5 }
    ],
    notes: "Greens cooked with groundnuts and served with ugali"
  },
  {
    id: "matoke_groundnut",
    name: "Matoke with Groundnut Sauce",
    type: "dinner",
    servings: 4,
    ingredients: [
      { id: "matoke", qty: 0.8 }, { id: "groundnuts", qty: 0.2 },
      { id: "tomatoes", qty: 0.2 }, { id: "onions", qty: 0.1 }
    ],
    notes: "Green bananas served with a groundnut sauce"
  },
  {
    id: "vegetable_pilau",
    name: "Vegetable Pilau",
    type: "dinner",
    servings: 4,
    ingredients: [
      { id: "rice", qty: 0.6 }, { id: "carrots", qty: 0.2 },
      { id: "peas", qty: 0.2 }, { id: "onions", qty: 0.15 },
      { id: "spices", qty: 0.2 }
    ],
    notes: "Spiced rice with vegetables"
  }
];

// ==================== SAMPLE VENDORS ====================
const DEFAULT_VENDORS = [
  {
    id: "v1",
    name: "Wanjiku Fresh Farm",
    owner: "Mary Wanjiku",
    phone: "0712 345 678",
    county: "Kiambu",
    location: "Githunguri",
    products: "Sukuma wiki, spinach, tomatoes, onions, eggs, bananas",
    delivery: "yes"
  },
  {
    id: "v2",
    name: "Kamau Poultry & Produce",
    owner: "James Kamau",
    phone: "0722 987 654",
    county: "Kiambu",
    location: "Ruiru Market",
    products: "Chicken, eggs, sukuma, cabbage, potatoes",
    delivery: "limited"
  },
  {
    id: "v3",
    name: "Ochieng Fish & Greens",
    owner: "Peter Ochieng",
    phone: "0701 112 233",
    county: "Nairobi",
    location: "Gikomba / Marikiti",
    products: "Tilapia, omena, sukuma wiki, tomatoes, onions",
    delivery: "no"
  },
  {
    id: "v4",
    name: "Njeri Organic Garden",
    owner: "Grace Njeri",
    phone: "0733 445 566",
    county: "Murang'a",
    location: "Kangema",
    products: "Ndengu, beans, njahi, sukuma, carrots, avocado",
    delivery: "yes"
  }
];