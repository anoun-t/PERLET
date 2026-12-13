
INSERT OR IGNORE INTO Categories (category_name)
VALUES
    ('Men'),
    ('The essentials'),
    ('features');

INSERT INTO Products (title, category_id, price, image)
SELECT 'Cotton T-Shirt', category_id, 59.99,
'https://image.uniqlo.com/UQ/ST3/WesternCommon/imagesgoods/467134/item/goods_00_467134_3x4.jpg?width=600'
FROM Categories WHERE category_name = 'The essentials'
AND NOT EXISTS (
    SELECT 1 FROM Products WHERE title = 'Cotton T-Shirt'
);

INSERT INTO Products (title, category_id, price, image)
SELECT 'Linen shirt', category_id, 129.99,
'https://image.uniqlo.com/UQ/ST3/WesternCommon/imagesgoods/477181/sub/goods_477181_sub14_3x4.jpg'
FROM Categories WHERE category_name = 'The essentials'
AND NOT EXISTS (
    SELECT 1 FROM Products WHERE title = 'Linen shirt'
);

INSERT INTO Products (title, category_id, price, image)
SELECT 'Classic Denim Jacket', category_id, 159.99,
'https://images.unsplash.com/photo-1611312449408-fcece27cdbb7?q=80&w=1569&auto=format&fit=crop'
FROM Categories WHERE category_name = 'The essentials'
AND NOT EXISTS (
    SELECT 1 FROM Products WHERE title = 'Classic Denim Jacket'
);

INSERT INTO Products (title, category_id, price, image)
SELECT 'Wool Navy Sweater', category_id, 119.99,
'https://images.unsplash.com/photo-1611312449297-a69dc9c3987b?q=80&w=1598&auto=format&fit=crop'
FROM Categories WHERE category_name = 'The essentials'
AND NOT EXISTS (
    SELECT 1 FROM Products WHERE title = 'Wool Navy Sweater'
);

INSERT INTO Products (title, category_id, price, image)
SELECT 'Casual Navy Polo', category_id, 69.99,
'https://media.gq-magazine.co.uk/photos/611cbe6a01ef16ab956fa703/master/w_1600,c_limit/DT_Sunspel5.png'
FROM Categories WHERE category_name = 'The essentials'
AND NOT EXISTS (
    SELECT 1 FROM Products WHERE title = 'Casual Navy Polo'
);

INSERT INTO Products (title, category_id, price, image)
SELECT 'Aqua Tee', category_id, 59.99,
'https://i.pinimg.com/1200x/92/c6/8f/92c68ffd0dde6246115b3bebe3e9ed19.jpg'
FROM Categories WHERE category_name = 'features'
AND NOT EXISTS (
    SELECT 1 FROM Products WHERE title = 'Aqua Tee'
);

INSERT INTO Products (title, category_id, price, image)
SELECT 'Ground Tee', category_id, 59.99,
'https://i.etsystatic.com/69222562/r/il/f1d329/8894919228/il_600x600.8894919228_534e.jpg'
FROM Categories WHERE category_name = 'features'
AND NOT EXISTS (
    SELECT 1 FROM Products WHERE title = 'Ground Tee'
);

INSERT INTO Products (title, category_id, price, image)
SELECT 'Cody Tee', category_id, 59.99,
'https://ih1.redbubble.net/image.6243736626.3301/ssrco,classic_tee,flatlay_01,fafafa:ca443f4786,front,tall_portrait,x1000.1.webp'
FROM Categories WHERE category_name = 'features'
AND NOT EXISTS (
    SELECT 1 FROM Products WHERE title = 'Cody Tee'
);
