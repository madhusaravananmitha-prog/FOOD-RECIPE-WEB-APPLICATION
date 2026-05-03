-- ============================================================
--  FlavorBase — MySQL Schema & Seed Data
--  Run: mysql -u root -p < schema.sql
-- ============================================================

CREATE DATABASE IF NOT EXISTS flavorbase CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE flavorbase;

DROP TABLE IF EXISTS recipes;

CREATE TABLE recipes (
    id           INT AUTO_INCREMENT PRIMARY KEY,
    name         VARCHAR(200)  NOT NULL,
    cuisine      VARCHAR(100)  NOT NULL,
    category     VARCHAR(80)   NOT NULL,
    cook_time    INT           NOT NULL COMMENT 'minutes',
    servings     INT           NOT NULL DEFAULT 2,
    ingredients  TEXT          NOT NULL,
    instructions TEXT          NOT NULL,
    rating       DECIMAL(2,1)  NOT NULL DEFAULT 4.0,
    emoji        VARCHAR(10)   NOT NULL DEFAULT '🍽️',
    created_at   TIMESTAMP     DEFAULT CURRENT_TIMESTAMP
);

-- Full-text index for fast search
ALTER TABLE recipes ADD FULLTEXT INDEX ft_search (name, ingredients, cuisine);

-- ─── SEED DATA ─────────────────────────────────────────────

INSERT INTO recipes (name, cuisine, category, cook_time, servings, ingredients, instructions, rating, emoji) VALUES

('Chicken Tikka Masala',  'Indian',   'Dinner',    45, 4,
 'Chicken breast 500g, yogurt 1 cup, tikka masala paste 3 tbsp, tomato puree 400ml, cream 100ml, onion 1, garlic 4 cloves, ginger 1 inch, oil 2 tbsp, coriander leaves',
 '1. Marinate chicken in yogurt and spices for 30 min.\n2. Grill or pan-fry until charred.\n3. Sauté onion, garlic, ginger in oil.\n4. Add masala paste and tomato puree, simmer 10 min.\n5. Add chicken and cream, simmer 10 min.\n6. Garnish with coriander.',
 4.9, '🍛'),

('Spaghetti Carbonara',   'Italian',  'Dinner',    25, 2,
 'Spaghetti 200g, pancetta 100g, eggs 2, parmesan 60g, pecorino 30g, garlic 1 clove, black pepper, salt',
 '1. Cook spaghetti al dente.\n2. Fry pancetta until crispy.\n3. Mix eggs, parmesan, pecorino and pepper.\n4. Toss hot pasta with pancetta off heat.\n5. Add egg mixture quickly, toss to coat.\n6. Serve immediately.',
 4.8, '🍝'),

('Greek Salad Bowl',      'Greek',    'Lunch',     10, 2,
 'Tomatoes 3, cucumber 1, red onion ½, kalamata olives ½ cup, feta cheese 150g, olive oil 3 tbsp, oregano 1 tsp, lemon juice 1 tbsp, salt, pepper',
 '1. Chop tomatoes, cucumber, and onion.\n2. Combine all vegetables in a bowl.\n3. Add olives and crumbled feta.\n4. Drizzle with olive oil and lemon juice.\n5. Season with oregano, salt, pepper.\n6. Toss gently and serve.',
 4.7, '🥗'),

('Salmon Teriyaki Bento', 'Japanese', 'Dinner',    30, 1,
 'Salmon fillet 200g, soy sauce 3 tbsp, mirin 2 tbsp, sake 1 tbsp, sugar 1 tsp, sesame oil 1 tsp, spring onion, sesame seeds, steamed rice 1 cup',
 '1. Mix soy sauce, mirin, sake, sugar for teriyaki.\n2. Marinate salmon 15 min.\n3. Pan-fry salmon skin-side down 4 min.\n4. Flip, pour remaining marinade, glaze 3 min.\n5. Serve over steamed rice.\n6. Garnish with spring onion and sesame.',
 4.8, '🍱'),

('Pad Thai',              'Thai',     'Dinner',    20, 2,
 'Rice noodles 200g, prawns 150g, eggs 2, bean sprouts 1 cup, spring onion 3, tamarind paste 2 tbsp, fish sauce 2 tbsp, sugar 1 tbsp, peanuts ¼ cup, lime 1, chilli flakes',
 '1. Soak rice noodles in warm water 20 min.\n2. Stir fry prawns in hot wok.\n3. Push aside, scramble eggs.\n4. Add noodles and sauce (tamarind, fish sauce, sugar).\n5. Toss with bean sprouts and spring onion.\n6. Serve with peanuts and lime.',
 4.8, '🍜'),

('Shawarma Wrap',         'Middle Eastern', 'Lunch', 35, 2,
 'Chicken thigh 400g, shawarma spice mix 2 tbsp, yogurt 2 tbsp, garlic 3 cloves, lemon juice 2 tbsp, flatbread 2, lettuce, tomato, cucumber, tahini sauce',
 '1. Marinate chicken in spices, yogurt, garlic, lemon 2h.\n2. Grill or pan fry until cooked through.\n3. Slice thinly.\n4. Warm flatbread.\n5. Add lettuce, tomato, cucumber.\n6. Top with chicken and drizzle tahini.',
 4.7, '🥙'),

('Tiramisu',              'Italian',  'Dessert',   40, 6,
 'Mascarpone 500g, eggs 4, sugar 100g, espresso 300ml, ladyfingers 200g, cocoa powder, marsala wine 2 tbsp',
 '1. Separate eggs. Beat yolks with sugar until pale.\n2. Fold in mascarpone.\n3. Whip egg whites to stiff peaks, fold in.\n4. Mix espresso and marsala.\n5. Dip ladyfingers briefly, layer in dish.\n6. Spread cream, repeat. Dust with cocoa. Chill 4h.',
 4.9, '🍰'),

('Avocado Toast',         'American', 'Breakfast', 10, 1,
 'Sourdough bread 2 slices, ripe avocado 1, lemon juice 1 tbsp, chilli flakes, sea salt, olive oil 1 tsp, poached eggs 2 (optional)',
 '1. Toast sourdough until golden.\n2. Mash avocado with lemon juice and salt.\n3. Spread on toast.\n4. Drizzle olive oil, sprinkle chilli flakes.\n5. Top with poached eggs if desired.\n6. Serve immediately.',
 4.5, '🥑'),

('Butter Chicken',        'Indian',   'Dinner',    50, 4,
 'Chicken 600g, butter 50g, onion 2, garlic 5 cloves, ginger 2 inch, tomatoes 4, cream 150ml, kashmiri chilli 2 tsp, garam masala 1 tsp, cumin 1 tsp, salt',
 '1. Cook onion, garlic, ginger in butter.\n2. Add tomatoes and spices, cook 15 min.\n3. Blend sauce until smooth.\n4. Add chicken pieces, simmer 20 min.\n5. Stir in cream, simmer 5 min.\n6. Serve with naan or rice.',
 4.9, '🧆'),

('Caesar Salad',          'American', 'Lunch',     15, 2,
 'Romaine lettuce 1 head, parmesan 50g, croutons 1 cup, caesar dressing 4 tbsp, lemon juice 1 tbsp, anchovy paste 1 tsp, garlic 1 clove, black pepper',
 '1. Wash and tear romaine lettuce.\n2. Make dressing: blend anchovy, garlic, lemon, dressing.\n3. Toss lettuce with dressing.\n4. Add croutons and parmesan shavings.\n5. Season with black pepper.\n6. Serve chilled.',
 4.6, '🥬'),

('Mango Lassi',           'Indian',   'Breakfast', 5,  2,
 'Ripe mango 1, yogurt 1 cup, milk ½ cup, sugar 2 tbsp, cardamom powder ¼ tsp, ice cubes, rose water 1 tsp (optional)',
 '1. Peel and chop mango.\n2. Add mango, yogurt, milk, sugar to blender.\n3. Add cardamom and rose water.\n4. Blend until smooth.\n5. Pour over ice.\n6. Garnish with pinch of cardamom.',
 4.7, '🥭'),

('Veggie Stir Fry',       'Chinese',  'Dinner',    15, 2,
 'Mixed vegetables 400g, tofu 200g, soy sauce 3 tbsp, sesame oil 1 tbsp, garlic 3 cloves, ginger 1 inch, cornstarch 1 tsp, spring onion, sesame seeds',
 '1. Press and cube tofu, pan fry until golden.\n2. Stir fry vegetables in hot wok 3 min.\n3. Add garlic and ginger.\n4. Mix soy sauce and cornstarch, add to wok.\n5. Add tofu and sesame oil.\n6. Garnish with spring onion and sesame.',
 4.5, '🥦');
