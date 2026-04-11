-- ============================================
-- Create the "foods" table
-- ============================================
CREATE TABLE foods (
  
  -- Unique ID for each food item
  -- AUTO_INCREMENT means it automatically increases (1, 2, 3, ...)
  id INT NOT NULL AUTO_INCREMENT,
  name VARCHAR(255),
  description TEXT,
  price DECIMAL(6,2),
  quantity INT,
  favorite TINYINT(1),
  stars DECIMAL(2,1),
  imageUrl VARCHAR(255),
  cookTime VARCHAR(20),
  tags TEXT,
  PRIMARY KEY (id)
);


-- ============================================
-- Insert data into the foods table
-- ============================================
INSERT INTO foods (id, name, description, price, quantity, favorite, stars, imageUrl, cookTime, tags) VALUES

(1, 'Orange Juice', 'Freshly squeezed orange juice — crisp, tangy, and full of sunshine.', 4.00, 0, 0, 4.5, '/assets/foods/drink-1.jpg', '0-5', 'Drink,Orange,Breakfast,Juice'),
(2, 'French Toast', 'Two scrambled eggs, two strips of crispy bacon, and two savory sausage links — the ultimate breakfast trio.', 10.00, 0, 1, 4.7, '/assets/foods/food-1.jpg', '10-12', 'Toast,Breakfast,French,Sweet'),
(3, 'Eggs, Bacon, & Sausage', 'Two scrambled eggs, two strips of crispy bacon, and two savory sausage links — the ultimate breakfast trio.', 8.00, 0, 0, 3.5, '/assets/foods/food-2.jpg', '5-8', 'Meat,Breakfast,Eggs'),
(4, 'Waffles', 'One large Belgian-style waffle, golden and fluffy, served with syrup and butter on the side.', 7.00, 0, 1, 3.3, '/assets/foods/food-3.jpg', '8-12', 'Waffles,Breakfast,Sweet'),
(5, 'Pancakes', 'A hearty stack of three fluffy pancakes, served warm with maple syrup and a pat of butter.', 10.00, 0, 0, 5.0, '/assets/foods/food-4.jpg', '6-8', 'Pancakes,Breakfast,Sweet'),
(6, 'Chocolate Biscuits & Gravy', 'Two buttery biscuits smothered in rich, sweet chocolate gravy — a bold Southern twist.', 9.00, 0, 1, 5.0, '/assets/foods/food-5.jpg', '12-15', 'Biscuit,Gravy,Breakfast,Chocolate,Sweet'),
(7, 'Biscuits & Gravy', 'Two buttery biscuits topped with creamy, peppered sausage gravy — a savory breakfast favorite.', 9.00, 0, 1, 4.7, '/assets/foods/food-6.jpg', '12-15', 'Biscuit,Gravy,Breakfast'),
(8, 'Coffee', 'Fresh brewed coffee served hot and bold.', 6.00, 0, 1, 4.0, '/assets/foods/drink-2.jpg', '3-5', 'Coffee,Drink,Breakfast'),
(9, 'Cinnamon Roll', 'One large, gooey cinnamon roll swirled with sweet cinnamon and topped with a velvety vanilla glaze.', 7.00, 0, 1, 5.0, '/assets/foods/food-7.jpg', '5-10', 'Cinnamon Roll,Roll,Breakfast,Cinnamon,Sweet'),
(10, 'Avocado Toast', 'Crispy toasted bread topped with smashed avocado, chili flakes, and lemon zest.', 9.00, 0, 1, 4.6, '/assets/foods/food-8.jpg', '5-8', 'Toast,Breakfast,Avocado'),
(11, 'Omelette', 'Three-egg omelette stuffed with cheese, peppers, and ham.', 8.00, 0, 0, 4.3, '/assets/foods/food-9.jpg', '7-10', 'Eggs,Breakfast,Omelette,Cheese'),
(12, 'Yogurt Parfait', 'Creamy vanilla yogurt layered with granola and fresh berries.', 6.00, 0, 0, 4.9, '/assets/foods/food-10.jpg', '2-4', 'Yogurt,Breakfast,Fruit,Granola'),
(13, 'Bagel with Cream Cheese', 'Freshly toasted bagel served with a rich layer of cream cheese.', 5.00, 0, 1, 4.0, '/assets/foods/food-11.jpg', '3-5', 'Bagel,Breakfast,Cream Cheese'),
(14, 'Breakfast Burrito', 'A warm tortilla stuffed with eggs, sausage, cheese, and salsa.', 9.00, 0, 1, 4.5, '/assets/foods/food-12.jpg', '8-12', 'Burrito,Breakfast,Eggs,Meat'),
(15, 'Fruit Salad', 'A fresh mix of melon, berries, banana, and pineapple.', 6.00, 0, 0, 4.2, '/assets/foods/food-13.jpg', '1-3', 'Fruit,Breakfast,Healthy'),
(16, 'Breakfast Sandwich', 'Fluffy eggs, crispy bacon, and melted cheese on a toasted English muffin.', 8.00, 0, 1, 4.6, '/assets/foods/food-14.jpg', '5-7', 'Sandwich,Breakfast,Meat,Eggs,Cheese'),
(17, 'Hash Browns', 'Golden crispy shredded potatoes, fried to perfection.', 4.00, 0, 0, 4.2, '/assets/foods/food-15.jpg', '4-6', 'Potatoes,Breakfast,Side'),
(18, 'Scrambled Eggs', 'Light and fluffy scrambled eggs seasoned with herbs.', 5.00, 0, 1, 4.0, '/assets/foods/food-16.jpg', '3-5', 'Eggs,Breakfast,Simple'),
(19, 'English Muffin', 'Warm toasted English muffin served with butter and jam.', 3.00, 0, 0, 3.8, '/assets/foods/food-17.jpg', '2-3', 'Muffin,Breakfast,Bread'),
(20, 'Blueberry Muffin', 'Moist muffin loaded with fresh blueberries and topped with sugar crystals.', 4.00, 0, 1, 4.5, '/assets/foods/food-18.jpg', '5-7', 'Muffin,Breakfast,Sweet,Berry'),
(21, 'Banana Bread', 'Thick slice of soft banana bread, lightly toasted and buttery.', 4.00, 0, 1, 4.3, '/assets/foods/food-19.jpg', '3-5', 'Bread,Breakfast,Sweet,Banana'),
(22, 'Tofu Scramble', 'Seasoned tofu with peppers, onions, and spinach — a vegan take on scrambled eggs.', 7.00, 0, 0, 4.4, '/assets/foods/food-20.jpg', '5-7', 'Vegan,Breakfast,Tofu,Vegetarian'),
(23, 'Breakfast Quesadilla', 'Grilled tortilla with scrambled eggs, cheese, and sausage.', 9.00, 0, 1, 4.6, '/assets/foods/food-21.jpg', '7-9', 'Quesadilla,Breakfast,Eggs,Cheese,Meat'),
(24, 'Peanut Butter Toast', 'Whole wheat toast with a generous layer of peanut butter and banana slices.', 5.00, 0, 1, 4.2, '/assets/foods/food-22.jpg', '2-3', 'Toast,Breakfast,Peanut Butter,Banana'),
(25, 'Protein Smoothie', 'Strawberry and banana smoothie blended with Greek yogurt and protein.', 6.00, 0, 0, 4.5, '/assets/foods/food-23.jpg', '1-2', 'Smoothie,Breakfast,Fruit,Healthy,Drink');