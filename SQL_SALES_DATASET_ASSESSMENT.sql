-- =====================================================================
-- WEEK 2: SQL FOR DATA ANALYSIS  (PostgreSQL)
-- Student Name : MD FAISAL IQUBAL
-- Dataset      : SQL_Sales_Dataset
-- =====================================================================

-- PART 1: CREATE DATABASE AND TABLES

DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS sales;


CREATE TABLE sales (
  order_id      INT PRIMARY KEY,
  customer_name VARCHAR(50),
  order_date    DATE,
  category      VARCHAR(30),
  sub_category  VARCHAR(30),
  product_name  VARCHAR(60),
  quantity      INT,
  unit_price    INT,
  total_price   INT,
  region        VARCHAR(20)
);

SELECT * FROM Sales;

CREATE TABLE customers (
  customer_id   INT PRIMARY KEY,
  customer_name VARCHAR(50),
  region        VARCHAR(20)
);

CREATE TABLE products (
  product_id   INT PRIMARY KEY,
  product_name VARCHAR(60),
  category     VARCHAR(30),
  sub_category VARCHAR(30),
  unit_price   INT
);

CREATE TABLE orders (
  order_id    INT PRIMARY KEY,
  customer_id INT,
  product_id  INT,
  order_date  DATE,
  quantity    INT,
  total_price INT,
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
  FOREIGN KEY (product_id)  REFERENCES products(product_id)
);


INSERT INTO customers (customer_id, customer_name, region) VALUES
  (1, 'Caleb Davis', 'West'),
  (2, 'Misty Herrera', 'South'),
  (3, 'Rick Soto', 'East'),
  (4, 'Sean Haas', 'South'),
  (5, 'Ann Hall', 'North'),
  (6, 'Michelle White', 'South'),
  (7, 'Breanna Gonzalez', 'East'),
  (8, 'Angela Rivera', 'West'),
  (9, 'Emily Anderson', 'North'),
  (10, 'Laura Anderson', 'East'),
  (11, 'Ryan Smith', 'South'),
  (12, 'Valerie Hooper', 'West'),
  (13, 'Kyle Kirby', 'South'),
  (14, 'Barry Johnson', 'East'),
  (15, 'Dawn Edwards', 'South'),
  (16, 'Kylie Cox', 'East'),
  (17, 'Rachel Wilson', 'West'),
  (18, 'Tracy Williams', 'South'),
  (19, 'Richard Paul', 'North'),
  (20, 'Debbie Turner', 'West'),
  (21, 'Roy Stewart', 'North'),
  (22, 'Michelle Lucero', 'North'),
  (23, 'Benjamin Meadows', 'East'),
  (24, 'Nicholas Ruiz', 'East'),
  (25, 'Jodi Smith', 'East'),
  (26, 'Michael Meyer', 'South'),
  (27, 'Kerry Moore', 'South'),
  (28, 'Luis Ward', 'North'),
  (29, 'Abigail Powell', 'West'),
  (30, 'Nicholas Wallace', 'East'),
  (31, 'Ashley Joyce DVM', 'South'),
  (32, 'Robert Lewis', 'North'),
  (33, 'Mary Stewart', 'East'),
  (34, 'Emily Ray', 'North'),
  (35, 'James Smith', 'East'),
  (36, 'Bradley Wilson', 'West'),
  (37, 'John Hughes', 'West'),
  (38, 'Eric Anderson', 'West'),
  (39, 'Walter Pearson', 'North'),
  (40, 'Robert Bennett', 'West'),
  (41, 'Emily Collins', 'North'),
  (42, 'Neil Brown', 'South'),
  (43, 'David Norris', 'South'),
  (44, 'Matthew Leon', 'South'),
  (45, 'Becky Carrillo', 'North'),
  (46, 'Denise Wilson', 'South'),
  (47, 'Julian White', 'East'),
  (48, 'Larry Martinez', 'South'),
  (49, 'Debra Swanson', 'East'),
  (50, 'Melissa Ruiz', 'South');
INSERT INTO customers (customer_id, customer_name, region) VALUES
  (51, 'Laura Ramos', 'South'),
  (52, 'David Skinner', 'South'),
  (53, 'William Koch', 'North'),
  (54, 'Christine Bauer', 'West'),
  (55, 'Sharon Martinez', 'South'),
  (56, 'Whitney Levine', 'North'),
  (57, 'William Garcia', 'East'),
  (58, 'Matthew Conrad', 'South'),
  (59, 'Tara Garner', 'East'),
  (60, 'Miss Rebecca Levine', 'East'),
  (61, 'Rebecca Lozano', 'South'),
  (62, 'Sharon Cunningham', 'South'),
  (63, 'Jessica Hernandez', 'East'),
  (64, 'Jacob Henry', 'South'),
  (65, 'Brandon Rivera', 'North'),
  (66, 'Garrett Guerrero', 'West'),
  (67, 'Robert Lopez', 'South'),
  (68, 'Lauren Hill', 'West'),
  (69, 'Michael Taylor', 'South'),
  (70, 'Michele Wilson', 'South'),
  (71, 'Patrick Watson', 'West'),
  (72, 'Mr. Daniel Grant', 'West'),
  (73, 'Laura Hayes', 'South'),
  (74, 'Katie Jackson', 'West'),
  (75, 'Cassandra Wilkinson', 'West'),
  (76, 'Vanessa Matthews', 'East'),
  (77, 'Robert Horn', 'West'),
  (78, 'Amy Davis', 'East'),
  (79, 'Robin Fuller', 'West'),
  (80, 'Christopher Baker', 'West'),
  (81, 'James Ali', 'North'),
  (82, 'Mrs. Wendy Lin', 'North'),
  (83, 'Kenneth Lee', 'West'),
  (84, 'Erin Barker', 'South'),
  (85, 'Karen Ryan', 'South'),
  (86, 'Shelly Snyder', 'East'),
  (87, 'Michael Gutierrez', 'North'),
  (88, 'Jennifer Alexander', 'West'),
  (89, 'Gina Mckee', 'South'),
  (90, 'Maria Collins', 'North'),
  (91, 'Emily Bennett', 'East'),
  (92, 'Michael Saunders', 'East'),
  (93, 'Kevin Anderson', 'South'),
  (94, 'Kathleen Wilkins', 'West'),
  (95, 'Brittany Ray', 'West'),
  (96, 'Pam Tapia', 'North'),
  (97, 'Daniel Torres', 'East'),
  (98, 'Daniel Carter', 'North'),
  (99, 'Mary Garrett', 'East'),
  (100, 'Amanda Reeves', 'South');
INSERT INTO customers (customer_id, customer_name, region) VALUES
  (101, 'Meagan Mata', 'South'),
  (102, 'Cynthia Wright', 'North'),
  (103, 'Brittany Leblanc', 'East'),
  (104, 'Tracey Johnson', 'South'),
  (105, 'Brian Butler', 'North'),
  (106, 'George Hamilton', 'West'),
  (107, 'Tiffany Kerr', 'North'),
  (108, 'Stacy Brown', 'North'),
  (109, 'Joshua Myers', 'East'),
  (110, 'Scott Romero', 'East'),
  (111, 'John Martin', 'South'),
  (112, 'Willie Foster', 'West'),
  (113, 'Robert Kelley', 'South'),
  (114, 'Ronnie Brown', 'North'),
  (115, 'Stephanie Martinez', 'West'),
  (116, 'Gary Osborn', 'East'),
  (117, 'Ms. Sheila Davis MD', 'East'),
  (118, 'Michael Lyons', 'West'),
  (119, 'Joshua Nelson', 'East'),
  (120, 'Anna Brown', 'North'),
  (121, 'Rick Sanford', 'South'),
  (122, 'Amanda Woods', 'South'),
  (123, 'Courtney Ellis', 'South'),
  (124, 'Derrick Barry', 'East'),
  (125, 'Lori Thomas', 'South'),
  (126, 'Lynn Garrison', 'East'),
  (127, 'Zachary Jones', 'South'),
  (128, 'Mary Baldwin', 'East'),
  (129, 'Gregory Miller', 'South'),
  (130, 'Natalie Murphy', 'East'),
  (131, 'Tiffany Cook', 'East'),
  (132, 'Matthew Ross', 'North'),
  (133, 'Paul Kennedy', 'East'),
  (134, 'Aaron Mendoza', 'North'),
  (135, 'Sandra Taylor DDS', 'South'),
  (136, 'Richard Cooley', 'South'),
  (137, 'Natalie Kirby', 'West'),
  (138, 'Matthew Reese', 'South'),
  (139, 'Brian Long', 'South'),
  (140, 'Miguel Finley', 'East'),
  (141, 'Scott Johnston', 'West'),
  (142, 'Alicia Reynolds', 'East'),
  (143, 'Trevor Stuart', 'West'),
  (144, 'Matthew Arias', 'South'),
  (145, 'Antonio Roth', 'West'),
  (146, 'Sheila Booker', 'North'),
  (147, 'Anna Stone', 'South'),
  (148, 'Angela Jackson', 'West'),
  (149, 'Joshua Moore', 'South'),
  (150, 'Todd Barnes', 'North');
INSERT INTO customers (customer_id, customer_name, region) VALUES
  (151, 'Laura Maynard', 'East'),
  (152, 'Sara Morgan', 'South'),
  (153, 'Christopher Gillespie', 'South'),
  (154, 'Brandon Hoffman', 'South'),
  (155, 'Christine Watkins', 'South'),
  (156, 'Andrew Lopez', 'South'),
  (157, 'Deborah Glover', 'West'),
  (158, 'Patricia Gill', 'East'),
  (159, 'Timothy Conrad', 'South'),
  (160, 'Alan Barker', 'North'),
  (161, 'Michelle Beltran', 'East'),
  (162, 'Katherine Baker', 'North'),
  (163, 'Wayne Lucas', 'West'),
  (164, 'Tiffany Baker', 'North'),
  (165, 'Mark Jones', 'South'),
  (166, 'Stephen Holloway', 'East'),
  (167, 'Eric Floyd', 'East'),
  (168, 'Julie Adams', 'East'),
  (169, 'Megan Charles', 'West'),
  (170, 'Margaret Barton', 'North'),
  (171, 'Joshua Kim', 'South'),
  (172, 'David Dominguez', 'South'),
  (173, 'Molly Hall', 'West'),
  (174, 'Brenda Stuart', 'South'),
  (175, 'Kimberly Alvarado', 'North'),
  (176, 'David Bennett', 'North'),
  (177, 'Christine Kelly', 'South'),
  (178, 'Jenna Walker', 'East'),
  (179, 'Jennifer Ferguson', 'North'),
  (180, 'Alexander Cox DDS', 'West'),
  (181, 'Hailey Cobb', 'East'),
  (182, 'Christine Clay', 'East'),
  (183, 'Shannon Brown', 'West'),
  (184, 'Sarah Browning', 'East'),
  (185, 'Gina Bush', 'South'),
  (186, 'Christopher Bartlett', 'South'),
  (187, 'Maxwell Goodman', 'North'),
  (188, 'Katherine Wilson', 'South'),
  (189, 'Elizabeth Morse', 'West'),
  (190, 'Laura Smith', 'North'),
  (191, 'Christopher Meyer', 'East'),
  (192, 'Tim Gross', 'West'),
  (193, 'Scott Smith', 'North'),
  (194, 'Evan Henry', 'South'),
  (195, 'Eric Bell', 'East'),
  (196, 'Dylan Baxter', 'South'),
  (197, 'Brandon Callahan', 'East'),
  (198, 'Angela Stanton', 'South'),
  (199, 'Marissa Aguilar', 'West'),
  (200, 'Timothy Wheeler', 'West');

INSERT INTO products (product_id, product_name, category, sub_category, unit_price) VALUES
  (1, 'Jeans Try', 'Clothing', 'Jeans', 1197),
  (2, 'Jeans New', 'Clothing', 'Jeans', 1509),
  (3, 'Shoes Us', 'Clothing', 'Shoes', 1046),
  (4, 'Desk Section', 'Furniture', 'Desk', 292),
  (5, 'Cabinet Center', 'Furniture', 'Cabinet', 548),
  (6, 'Desk Point', 'Furniture', 'Desk', 2729),
  (7, 'Bread Black', 'Grocery', 'Bread', 4356),
  (8, 'Chair Believe', 'Furniture', 'Chair', 2971),
  (9, 'Mobile Evening', 'Electronics', 'Mobile', 701),
  (10, 'Snacks Capital', 'Grocery', 'Snacks', 4454),
  (11, 'Laptop Find', 'Electronics', 'Laptop', 4917),
  (12, 'Couch Charge', 'Furniture', 'Couch', 1759),
  (13, 'Juice Country', 'Grocery', 'Juice', 781),
  (14, 'Juice Staff', 'Grocery', 'Juice', 2754),
  (15, 'Juice Quality', 'Grocery', 'Juice', 737),
  (16, 'Jeans Few', 'Clothing', 'Jeans', 1559),
  (17, 'Bread Skin', 'Grocery', 'Bread', 2413),
  (18, 'Jeans Song', 'Clothing', 'Jeans', 3222),
  (19, 'Cabinet Almost', 'Furniture', 'Cabinet', 4966),
  (20, 'Snacks Some', 'Grocery', 'Snacks', 4499),
  (21, 'Mobile Change', 'Electronics', 'Mobile', 2660),
  (22, 'Shirt Carry', 'Clothing', 'Shirt', 732),
  (23, 'Shoes Job', 'Clothing', 'Shoes', 2056),
  (24, 'Cabinet Treatment', 'Furniture', 'Cabinet', 262),
  (25, 'Bread Pass', 'Grocery', 'Bread', 4511),
  (26, 'Chair Continue', 'Furniture', 'Chair', 1360),
  (27, 'Bread Baby', 'Grocery', 'Bread', 2262),
  (28, 'Desk Financial', 'Furniture', 'Desk', 1711),
  (29, 'Shoes Hear', 'Clothing', 'Shoes', 2195),
  (30, 'Milk Young', 'Grocery', 'Milk', 1305),
  (31, 'Headphones Your', 'Electronics', 'Headphones', 2864),
  (32, 'Couch Back', 'Furniture', 'Couch', 1142),
  (33, 'Bread Too', 'Grocery', 'Bread', 1054),
  (34, 'Laptop Sea', 'Electronics', 'Laptop', 2564),
  (35, 'Snacks Article', 'Grocery', 'Snacks', 548),
  (36, 'Bread Something', 'Grocery', 'Bread', 1006),
  (37, 'Couch Four', 'Furniture', 'Couch', 2671),
  (38, 'Cabinet Him', 'Furniture', 'Cabinet', 3500),
  (39, 'Laptop Member', 'Electronics', 'Laptop', 253),
  (40, 'Desk Show', 'Furniture', 'Desk', 2697),
  (41, 'Juice Together', 'Grocery', 'Juice', 998),
  (42, 'Chair Debate', 'Furniture', 'Chair', 847),
  (43, 'Shoes Far', 'Clothing', 'Shoes', 3445),
  (44, 'Jacket Camera', 'Clothing', 'Jacket', 2410),
  (45, 'Tablet Property', 'Electronics', 'Tablet', 1351),
  (46, 'Snacks Positive', 'Grocery', 'Snacks', 3160),
  (47, 'Chair Amount', 'Furniture', 'Chair', 1397),
  (48, 'Snacks Live', 'Grocery', 'Snacks', 1029),
  (49, 'Chair Who', 'Furniture', 'Chair', 2006),
  (50, 'Shoes Seem', 'Clothing', 'Shoes', 1900);
INSERT INTO products (product_id, product_name, category, sub_category, unit_price) VALUES
  (51, 'Mobile Democrat', 'Electronics', 'Mobile', 1892),
  (52, 'Jacket Ready', 'Clothing', 'Jacket', 496),
  (53, 'Bread Support', 'Grocery', 'Bread', 3550),
  (54, 'Shirt Community', 'Clothing', 'Shirt', 270),
  (55, 'Couch Mother', 'Furniture', 'Couch', 3885),
  (56, 'Mobile Part', 'Electronics', 'Mobile', 4750),
  (57, 'Cabinet Worker', 'Furniture', 'Cabinet', 1201),
  (58, 'Milk Town', 'Grocery', 'Milk', 4977),
  (59, 'Jeans Food', 'Clothing', 'Jeans', 203),
  (60, 'Shirt Look', 'Clothing', 'Shirt', 4794),
  (61, 'Chair Evening', 'Furniture', 'Chair', 390),
  (62, 'Bread Theory', 'Grocery', 'Bread', 3153),
  (63, 'Shoes Care', 'Clothing', 'Shoes', 3208),
  (64, 'Tablet Job', 'Electronics', 'Tablet', 4327),
  (65, 'Tablet Idea', 'Electronics', 'Tablet', 3337),
  (66, 'Couch View', 'Furniture', 'Couch', 4216),
  (67, 'Jeans Cut', 'Clothing', 'Jeans', 4553),
  (68, 'Laptop Staff', 'Electronics', 'Laptop', 3649),
  (69, 'Couch Sign', 'Furniture', 'Couch', 2763),
  (70, 'Mobile Body', 'Electronics', 'Mobile', 2320),
  (71, 'Desk Would', 'Furniture', 'Desk', 4710),
  (72, 'Cabinet American', 'Furniture', 'Cabinet', 4448),
  (73, 'Cabinet Rich', 'Furniture', 'Cabinet', 2151),
  (74, 'Headphones Within', 'Electronics', 'Headphones', 4663),
  (75, 'Laptop Value', 'Electronics', 'Laptop', 2431),
  (76, 'Laptop Land', 'Electronics', 'Laptop', 203),
  (77, 'Tablet Improve', 'Electronics', 'Tablet', 1188),
  (78, 'Chair Food', 'Furniture', 'Chair', 263),
  (79, 'Snacks Into', 'Grocery', 'Snacks', 247),
  (80, 'Jacket Exactly', 'Clothing', 'Jacket', 549),
  (81, 'Headphones Above', 'Electronics', 'Headphones', 972),
  (82, 'Desk Place', 'Furniture', 'Desk', 990),
  (83, 'Jacket Realize', 'Clothing', 'Jacket', 3486),
  (84, 'Couch Thank', 'Furniture', 'Couch', 1533),
  (85, 'Cabinet Instead', 'Furniture', 'Cabinet', 870),
  (86, 'Cabinet These', 'Furniture', 'Cabinet', 2067),
  (87, 'Headphones Just', 'Electronics', 'Headphones', 949),
  (88, 'Mobile All', 'Electronics', 'Mobile', 1432),
  (89, 'Cabinet Occur', 'Furniture', 'Cabinet', 2396),
  (90, 'Tablet My', 'Electronics', 'Tablet', 3040),
  (91, 'Laptop International', 'Electronics', 'Laptop', 4298),
  (92, 'Couch Need', 'Furniture', 'Couch', 3773),
  (93, 'Shoes Himself', 'Clothing', 'Shoes', 2664),
  (94, 'Bread Thousand', 'Grocery', 'Bread', 4479),
  (95, 'Tablet Get', 'Electronics', 'Tablet', 3230),
  (96, 'Bread Wide', 'Grocery', 'Bread', 4005),
  (97, 'Tablet Contain', 'Electronics', 'Tablet', 3698),
  (98, 'Headphones Career', 'Electronics', 'Headphones', 643),
  (99, 'Milk Executive', 'Grocery', 'Milk', 1830),
  (100, 'Jeans Family', 'Clothing', 'Jeans', 4419);
INSERT INTO products (product_id, product_name, category, sub_category, unit_price) VALUES
  (101, 'Headphones Professional', 'Electronics', 'Headphones', 442),
  (102, 'Tablet Matter', 'Electronics', 'Tablet', 629),
  (103, 'Shirt Civil', 'Clothing', 'Shirt', 1864),
  (104, 'Tablet Left', 'Electronics', 'Tablet', 2895),
  (105, 'Headphones Should', 'Electronics', 'Headphones', 3585),
  (106, 'Juice Sort', 'Grocery', 'Juice', 97),
  (107, 'Desk Fill', 'Furniture', 'Desk', 4569),
  (108, 'Chair Security', 'Furniture', 'Chair', 4643),
  (109, 'Snacks Recognize', 'Grocery', 'Snacks', 243),
  (110, 'Juice Particularly', 'Grocery', 'Juice', 3121),
  (111, 'Mobile Choice', 'Electronics', 'Mobile', 3426),
  (112, 'Shoes Church', 'Clothing', 'Shoes', 2149),
  (113, 'Shirt Southern', 'Clothing', 'Shirt', 1417),
  (114, 'Milk Seek', 'Grocery', 'Milk', 2418),
  (115, 'Milk Position', 'Grocery', 'Milk', 4322),
  (116, 'Tablet Word', 'Electronics', 'Tablet', 3236),
  (117, 'Cabinet Alone', 'Furniture', 'Cabinet', 3843),
  (118, 'Milk Ball', 'Grocery', 'Milk', 1568),
  (119, 'Mobile Budget', 'Electronics', 'Mobile', 2734),
  (120, 'Chair Finally', 'Furniture', 'Chair', 1556),
  (121, 'Chair After', 'Furniture', 'Chair', 4579),
  (122, 'Tablet Forward', 'Electronics', 'Tablet', 2398),
  (123, 'Bread Society', 'Grocery', 'Bread', 3487),
  (124, 'Snacks Energy', 'Grocery', 'Snacks', 1473),
  (125, 'Mobile Student', 'Electronics', 'Mobile', 545),
  (126, 'Snacks Wish', 'Grocery', 'Snacks', 4794),
  (127, 'Laptop Concern', 'Electronics', 'Laptop', 2162),
  (128, 'Chair Open', 'Furniture', 'Chair', 2834),
  (129, 'Jacket Image', 'Clothing', 'Jacket', 2822),
  (130, 'Mobile Protect', 'Electronics', 'Mobile', 79),
  (131, 'Chair High', 'Furniture', 'Chair', 3372),
  (132, 'Cabinet Car', 'Furniture', 'Cabinet', 3063),
  (133, 'Jeans Perhaps', 'Clothing', 'Jeans', 515),
  (134, 'Milk Official', 'Grocery', 'Milk', 2037),
  (135, 'Cabinet Whom', 'Furniture', 'Cabinet', 3981),
  (136, 'Cabinet Much', 'Furniture', 'Cabinet', 1227),
  (137, 'Shirt Discuss', 'Clothing', 'Shirt', 86),
  (138, 'Chair That', 'Furniture', 'Chair', 3508),
  (139, 'Shirt Throughout', 'Clothing', 'Shirt', 877),
  (140, 'Couch Fire', 'Furniture', 'Couch', 844),
  (141, 'Juice Usually', 'Grocery', 'Juice', 3539),
  (142, 'Snacks Religious', 'Grocery', 'Snacks', 745),
  (143, 'Cabinet If', 'Furniture', 'Cabinet', 2106),
  (144, 'Laptop Skill', 'Electronics', 'Laptop', 3488),
  (145, 'Headphones Against', 'Electronics', 'Headphones', 297),
  (146, 'Laptop Resource', 'Electronics', 'Laptop', 1831),
  (147, 'Snacks Season', 'Grocery', 'Snacks', 1796),
  (148, 'Milk Establish', 'Grocery', 'Milk', 1503),
  (149, 'Cabinet Office', 'Furniture', 'Cabinet', 2307),
  (150, 'Chair Hope', 'Furniture', 'Chair', 4519);
INSERT INTO products (product_id, product_name, category, sub_category, unit_price) VALUES
  (151, 'Headphones Cold', 'Electronics', 'Headphones', 4997),
  (152, 'Desk Put', 'Furniture', 'Desk', 2344),
  (153, 'Snacks Budget', 'Grocery', 'Snacks', 283),
  (154, 'Laptop Next', 'Electronics', 'Laptop', 4009),
  (155, 'Juice Bar', 'Grocery', 'Juice', 4996),
  (156, 'Headphones Too', 'Electronics', 'Headphones', 1649),
  (157, 'Chair Push', 'Furniture', 'Chair', 593),
  (158, 'Jacket Song', 'Clothing', 'Jacket', 3915),
  (159, 'Milk Little', 'Grocery', 'Milk', 4903),
  (160, 'Mobile Employee', 'Electronics', 'Mobile', 363),
  (161, 'Desk Me', 'Furniture', 'Desk', 4719),
  (162, 'Shoes Visit', 'Clothing', 'Shoes', 3176),
  (163, 'Chair Impact', 'Furniture', 'Chair', 2876),
  (164, 'Jeans And', 'Clothing', 'Jeans', 2583),
  (165, 'Tablet Most', 'Electronics', 'Tablet', 1032),
  (166, 'Chair Red', 'Furniture', 'Chair', 1304),
  (167, 'Tablet Big', 'Electronics', 'Tablet', 3926),
  (168, 'Snacks Message', 'Grocery', 'Snacks', 4444),
  (169, 'Jeans Card', 'Clothing', 'Jeans', 4462),
  (170, 'Chair Anyone', 'Furniture', 'Chair', 2528),
  (171, 'Chair Close', 'Furniture', 'Chair', 2140),
  (172, 'Shoes Each', 'Clothing', 'Shoes', 2902),
  (173, 'Headphones Staff', 'Electronics', 'Headphones', 1847),
  (174, 'Laptop Picture', 'Electronics', 'Laptop', 3982),
  (175, 'Desk Prevent', 'Furniture', 'Desk', 4536),
  (176, 'Desk Bag', 'Furniture', 'Desk', 2717),
  (177, 'Jacket Executive', 'Clothing', 'Jacket', 668),
  (178, 'Couch Tonight', 'Furniture', 'Couch', 4199),
  (179, 'Mobile Him', 'Electronics', 'Mobile', 209),
  (180, 'Jacket Indeed', 'Clothing', 'Jacket', 1464),
  (181, 'Jacket Heart', 'Clothing', 'Jacket', 4285),
  (182, 'Cabinet Poor', 'Furniture', 'Cabinet', 3057),
  (183, 'Headphones Receive', 'Electronics', 'Headphones', 4594),
  (184, 'Laptop Stock', 'Electronics', 'Laptop', 1511),
  (185, 'Laptop Environment', 'Electronics', 'Laptop', 3466),
  (186, 'Bread Strong', 'Grocery', 'Bread', 3087),
  (187, 'Shoes Seven', 'Clothing', 'Shoes', 4077),
  (188, 'Snacks Turn', 'Grocery', 'Snacks', 500),
  (189, 'Desk Discussion', 'Furniture', 'Desk', 3346),
  (190, 'Shoes Science', 'Clothing', 'Shoes', 1358),
  (191, 'Milk Best', 'Grocery', 'Milk', 4665),
  (192, 'Bread By', 'Grocery', 'Bread', 4799),
  (193, 'Milk Factor', 'Grocery', 'Milk', 727),
  (194, 'Bread City', 'Grocery', 'Bread', 2351),
  (195, 'Headphones The', 'Electronics', 'Headphones', 2202),
  (196, 'Jeans Sound', 'Clothing', 'Jeans', 798),
  (197, 'Snacks Lead', 'Grocery', 'Snacks', 3116),
  (198, 'Cabinet None', 'Furniture', 'Cabinet', 1396),
  (199, 'Milk Listen', 'Grocery', 'Milk', 461),
  (200, 'Shirt Area', 'Clothing', 'Shirt', 2299);

INSERT INTO orders (order_id, customer_id, product_id, order_date, quantity, total_price) VALUES
  (1000, 1, 1, '2025-01-31', 2, 2394),
  (1001, 2, 2, '2025-05-05', 9, 13581),
  (1002, 3, 3, '2025-06-09', 5, 5230),
  (1003, 4, 4, '2025-02-27', 10, 2920),
  (1004, 5, 5, '2025-06-01', 2, 1096),
  (1005, 6, 6, '2025-02-07', 2, 5458),
  (1006, 7, 7, '2025-04-09', 6, 26136),
  (1007, 8, 8, '2025-06-18', 7, 20797),
  (1008, 9, 9, '2025-02-28', 10, 7010),
  (1009, 10, 10, '2025-02-03', 1, 4454),
  (1010, 11, 11, '2025-01-07', 2, 9834),
  (1011, 12, 12, '2025-03-16', 10, 17590),
  (1012, 13, 13, '2025-01-26', 10, 7810),
  (1013, 14, 14, '2025-04-20', 1, 2754),
  (1014, 15, 15, '2025-05-30', 7, 5159),
  (1015, 16, 16, '2025-05-05', 3, 4677),
  (1016, 17, 17, '2025-04-04', 2, 4826),
  (1017, 18, 18, '2025-03-14', 3, 9666),
  (1018, 19, 19, '2025-05-15', 6, 29796),
  (1019, 20, 20, '2025-03-22', 10, 44990),
  (1020, 21, 21, '2025-02-25', 5, 13300),
  (1021, 22, 22, '2025-04-21', 2, 1464),
  (1022, 23, 23, '2025-04-30', 10, 20560),
  (1023, 24, 24, '2025-06-16', 1, 262),
  (1024, 25, 25, '2025-01-30', 6, 27066),
  (1025, 26, 26, '2025-03-16', 2, 2720),
  (1026, 27, 27, '2025-01-09', 8, 18096),
  (1027, 28, 28, '2025-04-17', 1, 1711),
  (1028, 29, 29, '2025-05-23', 1, 2195),
  (1029, 30, 30, '2025-04-14', 9, 11745),
  (1030, 31, 31, '2025-05-11', 9, 25776),
  (1031, 32, 32, '2025-04-10', 4, 4568),
  (1032, 33, 33, '2025-01-06', 6, 6324),
  (1033, 34, 34, '2025-05-17', 6, 15384),
  (1034, 35, 35, '2025-02-09', 7, 3836),
  (1035, 36, 36, '2025-06-20', 9, 9054),
  (1036, 37, 37, '2025-01-23', 5, 13355),
  (1037, 38, 38, '2025-01-12', 1, 3500),
  (1038, 39, 39, '2025-03-02', 1, 253),
  (1039, 40, 40, '2025-02-16', 5, 13485),
  (1040, 41, 41, '2025-06-01', 7, 6986),
  (1041, 42, 42, '2025-03-15', 1, 847),
  (1042, 43, 43, '2025-06-10', 7, 24115),
  (1043, 44, 44, '2025-01-16', 1, 2410),
  (1044, 45, 45, '2025-01-15', 4, 5404),
  (1045, 46, 46, '2025-04-24', 2, 6320),
  (1046, 47, 47, '2025-01-24', 10, 13970),
  (1047, 48, 48, '2025-02-23', 5, 5145),
  (1048, 49, 49, '2025-01-24', 3, 6018),
  (1049, 50, 50, '2025-04-11', 7, 13300);
INSERT INTO orders (order_id, customer_id, product_id, order_date, quantity, total_price) VALUES
  (1050, 51, 51, '2025-02-26', 3, 5676),
  (1051, 52, 52, '2025-06-13', 3, 1488),
  (1052, 53, 53, '2025-03-24', 5, 17750),
  (1053, 54, 54, '2025-05-06', 9, 2430),
  (1054, 55, 55, '2025-01-13', 1, 3885),
  (1055, 56, 56, '2025-05-03', 2, 9500),
  (1056, 57, 57, '2025-04-23', 1, 1201),
  (1057, 58, 58, '2025-06-03', 2, 9954),
  (1058, 59, 59, '2025-04-03', 5, 1015),
  (1059, 60, 60, '2025-02-28', 6, 28764),
  (1060, 61, 61, '2025-04-19', 1, 390),
  (1061, 62, 62, '2025-05-01', 9, 28377),
  (1062, 63, 63, '2025-05-21', 7, 22456),
  (1063, 64, 64, '2025-06-12', 1, 4327),
  (1064, 65, 65, '2025-01-18', 2, 6674),
  (1065, 66, 66, '2025-03-20', 6, 25296),
  (1066, 67, 67, '2025-05-15', 2, 9106),
  (1067, 68, 68, '2025-03-22', 8, 29192),
  (1068, 69, 69, '2025-03-09', 1, 2763),
  (1069, 70, 70, '2025-06-07', 9, 20880),
  (1070, 71, 71, '2025-01-07', 8, 37680),
  (1071, 72, 72, '2025-03-29', 4, 17792),
  (1072, 73, 73, '2025-06-06', 7, 15057),
  (1073, 74, 74, '2024-12-30', 2, 9326),
  (1074, 75, 75, '2025-03-13', 9, 21879),
  (1075, 76, 76, '2025-02-15', 4, 812),
  (1076, 77, 77, '2025-06-01', 4, 4752),
  (1077, 78, 78, '2025-06-19', 9, 2367),
  (1078, 79, 79, '2025-01-20', 4, 988),
  (1079, 80, 80, '2025-04-12', 5, 2745),
  (1080, 81, 81, '2025-02-17', 2, 1944),
  (1081, 82, 82, '2025-03-11', 3, 2970),
  (1082, 83, 83, '2025-05-06', 7, 24402),
  (1083, 84, 84, '2025-02-05', 3, 4599),
  (1084, 85, 85, '2025-04-09', 9, 7830),
  (1085, 86, 86, '2025-02-15', 9, 18603),
  (1086, 87, 87, '2025-05-12', 1, 949),
  (1087, 88, 88, '2025-03-05', 6, 8592),
  (1088, 89, 89, '2025-02-02', 4, 9584),
  (1089, 90, 90, '2025-02-21', 4, 12160),
  (1090, 91, 91, '2025-04-05', 1, 4298),
  (1091, 92, 92, '2025-01-13', 4, 15092),
  (1092, 93, 93, '2025-06-16', 8, 21312),
  (1093, 94, 94, '2025-02-03', 6, 26874),
  (1094, 95, 95, '2025-06-01', 6, 19380),
  (1095, 96, 96, '2025-04-29', 3, 12015),
  (1096, 97, 97, '2025-04-19', 7, 25886),
  (1097, 98, 98, '2025-04-30', 2, 1286),
  (1098, 99, 99, '2025-06-08', 3, 5490),
  (1099, 100, 100, '2025-04-21', 5, 22095);
INSERT INTO orders (order_id, customer_id, product_id, order_date, quantity, total_price) VALUES
  (1100, 101, 101, '2025-05-25', 2, 884),
  (1101, 102, 102, '2025-01-22', 1, 629),
  (1102, 103, 103, '2025-06-05', 4, 7456),
  (1103, 104, 104, '2025-05-12', 4, 11580),
  (1104, 105, 105, '2025-05-31', 5, 17925),
  (1105, 106, 106, '2025-06-06', 10, 970),
  (1106, 107, 107, '2025-03-31', 3, 13707),
  (1107, 108, 108, '2025-01-17', 1, 4643),
  (1108, 109, 109, '2025-04-14', 1, 243),
  (1109, 110, 110, '2025-05-08', 3, 9363),
  (1110, 111, 111, '2025-04-14', 8, 27408),
  (1111, 112, 112, '2025-02-06', 9, 19341),
  (1112, 113, 113, '2025-04-30', 3, 4251),
  (1113, 114, 114, '2025-02-14', 9, 21762),
  (1114, 115, 115, '2025-06-01', 8, 34576),
  (1115, 116, 116, '2024-12-24', 9, 29124),
  (1116, 117, 117, '2025-03-19', 6, 23058),
  (1117, 118, 118, '2025-01-10', 9, 14112),
  (1118, 119, 119, '2025-04-10', 5, 13670),
  (1119, 120, 120, '2025-04-11', 3, 4668),
  (1120, 121, 121, '2025-05-12', 9, 41211),
  (1121, 122, 122, '2025-02-03', 2, 4796),
  (1122, 123, 123, '2025-01-27', 8, 27896),
  (1123, 124, 124, '2025-04-18', 2, 2946),
  (1124, 125, 125, '2025-06-20', 1, 545),
  (1125, 126, 126, '2025-05-14', 10, 47940),
  (1126, 127, 127, '2025-05-31', 10, 21620),
  (1127, 128, 128, '2025-05-14', 1, 2834),
  (1128, 129, 129, '2025-02-21', 8, 22576),
  (1129, 130, 130, '2025-01-01', 1, 79),
  (1130, 131, 131, '2025-03-02', 3, 10116),
  (1131, 132, 132, '2025-01-20', 6, 18378),
  (1132, 133, 133, '2025-03-19', 6, 3090),
  (1133, 134, 134, '2025-06-11', 2, 4074),
  (1134, 135, 135, '2025-01-17', 7, 27867),
  (1135, 136, 136, '2025-03-28', 5, 6135),
  (1136, 137, 137, '2025-03-16', 7, 602),
  (1137, 138, 138, '2025-05-12', 6, 21048),
  (1138, 139, 139, '2025-05-09', 10, 8770),
  (1139, 140, 140, '2025-02-14', 1, 844),
  (1140, 141, 141, '2025-03-03', 3, 10617),
  (1141, 142, 142, '2025-01-10', 1, 745),
  (1142, 143, 143, '2025-03-02', 9, 18954),
  (1143, 144, 144, '2025-06-22', 7, 24416),
  (1144, 145, 145, '2025-05-24', 3, 891),
  (1145, 146, 146, '2025-06-09', 7, 12817),
  (1146, 147, 147, '2025-01-17', 10, 17960),
  (1147, 148, 148, '2025-03-15', 9, 13527),
  (1148, 149, 149, '2025-03-31', 8, 18456),
  (1149, 150, 150, '2025-02-04', 8, 36152);
INSERT INTO orders (order_id, customer_id, product_id, order_date, quantity, total_price) VALUES
  (1150, 151, 151, '2025-03-28', 2, 9994),
  (1151, 152, 152, '2025-05-09', 2, 4688),
  (1152, 153, 153, '2025-03-05', 7, 1981),
  (1153, 154, 154, '2024-12-26', 6, 24054),
  (1154, 155, 155, '2025-06-18', 4, 19984),
  (1155, 156, 156, '2025-04-17', 3, 4947),
  (1156, 157, 157, '2025-01-17', 1, 593),
  (1157, 158, 158, '2025-03-23', 7, 27405),
  (1158, 159, 159, '2025-01-14', 6, 29418),
  (1159, 160, 160, '2025-06-18', 3, 1089),
  (1160, 161, 161, '2025-03-23', 9, 42471),
  (1161, 162, 162, '2025-06-02', 2, 6352),
  (1162, 163, 163, '2025-04-14', 1, 2876),
  (1163, 164, 164, '2025-01-02', 1, 2583),
  (1164, 165, 165, '2025-03-30', 3, 3096),
  (1165, 166, 166, '2025-03-12', 4, 5216),
  (1166, 167, 167, '2025-02-17', 1, 3926),
  (1167, 168, 168, '2025-03-07', 7, 31108),
  (1168, 169, 169, '2025-03-26', 10, 44620),
  (1169, 170, 170, '2025-04-21', 7, 17696),
  (1170, 171, 171, '2025-06-24', 7, 14980),
  (1171, 172, 172, '2025-03-06', 8, 23216),
  (1172, 173, 173, '2025-05-08', 1, 1847),
  (1173, 174, 174, '2025-04-29', 1, 3982),
  (1174, 175, 175, '2025-04-06', 7, 31752),
  (1175, 176, 176, '2025-04-17', 9, 24453),
  (1176, 177, 177, '2025-02-02', 9, 6012),
  (1177, 178, 178, '2025-05-03', 1, 4199),
  (1178, 179, 179, '2025-02-28', 4, 836),
  (1179, 180, 180, '2025-05-01', 8, 11712),
  (1180, 181, 181, '2025-02-19', 6, 25710),
  (1181, 182, 182, '2025-02-04', 2, 6114),
  (1182, 183, 183, '2025-01-26', 6, 27564),
  (1183, 184, 184, '2025-01-24', 1, 1511),
  (1184, 185, 185, '2025-03-08', 9, 31194),
  (1185, 186, 186, '2025-05-20', 3, 9261),
  (1186, 187, 187, '2025-04-20', 2, 8154),
  (1187, 188, 188, '2025-05-26', 1, 500),
  (1188, 189, 189, '2025-01-19', 2, 6692),
  (1189, 190, 190, '2025-03-26', 9, 12222),
  (1190, 191, 191, '2025-01-18', 8, 37320),
  (1191, 192, 192, '2025-03-19', 3, 14397),
  (1192, 193, 193, '2025-04-02', 1, 727),
  (1193, 194, 194, '2025-01-19', 7, 16457),
  (1194, 195, 195, '2025-04-07', 2, 4404),
  (1195, 196, 196, '2025-02-15', 7, 5586),
  (1196, 197, 197, '2025-02-26', 3, 9348),
  (1197, 198, 198, '2025-06-16', 1, 1396),
  (1198, 199, 199, '2025-06-02', 6, 2766),
  (1199, 200, 200, '2025-01-29', 4, 9196);


SELECT COUNT(*) AS total_rows FROM sales;


-- ---------------- A. Basic Queries: SELECT, DISTINCT, LIMIT ----------------

-- A1: Saara data dekho (pe 10 rows)
SELECT *
FROM sales
LIMIT 10;

-- A2: Sirf kuch columns chuno
SELECT customer_name, category, total_price
FROM sales
LIMIT 10;

-- A3: Unique values (DISTINCT)
SELECT DISTINCT category
FROM sales;

-- A4: Total rows gino (COUNT)
SELECT COUNT(*) AS total_orders
FROM sales;


-- ---------------- B. WHERE: Data Filter Karna ----------------

-- B1: Ek condition (=)
SELECT order_id, customer_name, category, total_price
FROM sales
WHERE category = 'Electronics'
LIMIT 5;

-- B2: Number comparison (>)
SELECT order_id, customer_name, total_price
FROM sales
WHERE total_price > 40000
ORDER BY total_price DESC;

-- B3: AND (dono condition sach ho)
SELECT order_id, customer_name, category, region, total_price
FROM sales
WHERE region = 'South' AND category = 'Grocery'
LIMIT 5;

-- B4: OR / IN (koi ek sahi ho)
SELECT order_id, customer_name, region, total_price
FROM sales
WHERE region IN ('East', 'West')
LIMIT 5;

-- B5: BETWEEN (range)
SELECT order_id, customer_name, order_date, total_price
FROM sales
WHERE order_date BETWEEN '2025-01-01' AND '2025-01-31'
ORDER BY order_date;

-- B6: LIKE (pattern search)
SELECT order_id, customer_name
FROM sales
WHERE customer_name LIKE 'A%'
LIMIT 5;


-- ---------------- C. ORDER BY aur Aggregations (SUM, AVG, COUNT) ----------------

-- C1: Sabse bade 5 orders
SELECT order_id, customer_name, total_price
FROM sales
ORDER BY total_price DESC
LIMIT 5;

-- C2: Saare aggregates ek saath
SELECT COUNT(*)         AS total_orders,
       SUM(total_price) AS total_revenue,
       AVG(total_price) AS avg_order_value,
       MIN(total_price) AS smallest_order,
       MAX(total_price) AS largest_order
FROM sales;


-- ---------------- D. GROUP BY aur HAVING ----------------

-- D1: Category-wise orders, revenue, average
SELECT category,
       COUNT(*)         AS orders,
       SUM(total_price) AS revenue,
       ROUND(AVG(total_price), 2) AS avg_order_value
FROM sales
GROUP BY category
ORDER BY revenue DESC;

-- D2: Region-wise revenue
SELECT region,
       COUNT(*)         AS orders,
       SUM(total_price) AS revenue
FROM sales
GROUP BY region
ORDER BY revenue DESC;

-- D3: Month-wise revenue
SELECT DATE_FORMAT(order_date, '%Y-%m') AS order_month,
       COUNT(*)         AS orders,
       SUM(total_price) AS revenue
FROM sales
GROUP BY order_month
ORDER BY order_month;

-- D4: HAVING (group ke baad filter)
SELECT sub_category,
       SUM(total_price) AS revenue
FROM sales
GROUP BY sub_category
HAVING SUM(total_price) > 150000
ORDER BY revenue DESC;


-- ---------------- E. Assignment: Top Customers aur Average Order Value ----------------

-- E1: Top 10 customers (kul kharch ke hisaab se)
SELECT customer_name,
       COUNT(*)         AS orders,
       SUM(total_price) AS total_spent
FROM sales
GROUP BY customer_name
ORDER BY total_spent DESC
LIMIT 10;

-- E2: Overall Average Order Value
SELECT ROUND(AVG(total_price), 2) AS avg_order_value
FROM sales;

-- E3: Category-wise Average Order Value
SELECT category,
       ROUND(AVG(total_price), 2) AS avg_order_value
FROM sales
GROUP BY category
ORDER BY avg_order_value DESC;

-- E4: Region-wise Average Order Value
SELECT region,
       ROUND(AVG(total_price), 2) AS avg_order_value
FROM sales
GROUP BY region
ORDER BY avg_order_value DESC;

-- E5: Top 5 customers region ke saath (JOIN ke sath)
SELECT c.customer_name, c.region,
       SUM(o.total_price) AS total_spent
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name, c.region
ORDER BY total_spent DESC
LIMIT 5;


-- ---------------- F. JOINS ----------------

-- F1: INNER JOIN: orders + customers
SELECT o.order_id, c.customer_name, c.region, o.total_price
FROM orders o
INNER JOIN customers c
        ON o.customer_id = c.customer_id
LIMIT 10;

-- F2: 3 tables ka JOIN
SELECT o.order_id, c.customer_name, p.product_name,
       p.category, o.quantity, o.total_price
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products  p ON o.product_id  = p.product_id
ORDER BY o.total_price DESC
LIMIT 10;

-- F3: Category-wise revenue (JOIN + GROUP BY)
SELECT p.category,
       COUNT(*)           AS orders,
       SUM(o.total_price) AS revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.category
ORDER BY revenue DESC;

-- F4: LEFT JOIN: jin customers ne June 2025 me order nahi kiya
SELECT COUNT(*) AS customers_without_june_order
FROM customers c
LEFT JOIN orders o
       ON c.customer_id = o.customer_id
      AND o.order_date >= '2025-06-01'
WHERE o.order_id IS NULL;


-- ---------------- G. Subqueries ----------------

-- G1: Average se bade orders
SELECT order_id, customer_name, total_price
FROM sales
WHERE total_price > (SELECT AVG(total_price) FROM sales)
ORDER BY total_price DESC
LIMIT 10;

-- G2: IN subquery: Electronics kharidne wale customers
SELECT customer_name, region
FROM customers
WHERE customer_id IN (
      SELECT o.customer_id
      FROM orders o
      JOIN products p ON o.product_id = p.product_id
      WHERE p.category = 'Electronics')
LIMIT 10;

-- G3: Correlated subquery: apne region ke average se bada order
SELECT s.customer_name, s.region, s.total_price
FROM sales s
WHERE s.total_price > (SELECT AVG(total_price)
                       FROM sales
                       WHERE region = s.region)
ORDER BY s.total_price DESC
LIMIT 10;

-- G4: FROM me subquery: average se zyada revenue wali categories
SELECT category, revenue
FROM (SELECT category, SUM(total_price) AS revenue
      FROM sales
      GROUP BY category) AS t
WHERE revenue > (SELECT AVG(revenue)
                 FROM (SELECT SUM(total_price) AS revenue
                       FROM sales
                       GROUP BY category) AS x);


-- ---------------- H. CASE Statements ----------------

-- H1: Order ko Small / Medium / Large label karo
SELECT order_id, customer_name, total_price,
       CASE
         WHEN total_price >= 20000 THEN 'Large'
         WHEN total_price >= 5000  THEN 'Medium'
         ELSE 'Small'
       END AS order_size
FROM sales
LIMIT 10;

-- H2: Har size ke kitne orders
SELECT CASE
         WHEN total_price >= 20000 THEN 'Large'
         WHEN total_price >= 5000  THEN 'Medium'
         ELSE 'Small'
       END AS order_size,
       COUNT(*)         AS orders,
       SUM(total_price) AS revenue
FROM sales
GROUP BY order_size
ORDER BY revenue DESC;

-- H3: Customer tier: Gold / Silver / Bronze
SELECT customer_name, total_price,
       CASE
         WHEN total_price >= 30000 THEN 'Gold'
         WHEN total_price >= 10000 THEN 'Silver'
         ELSE 'Bronze'
       END AS tier
FROM sales
ORDER BY total_price DESC
LIMIT 10;

-- H4: CASE + SUM: region ko columns bana do (pivot jaisa)
SELECT category,
  SUM(CASE WHEN region = 'North' THEN total_price ELSE 0 END) AS north,
  SUM(CASE WHEN region = 'South' THEN total_price ELSE 0 END) AS south,
  SUM(CASE WHEN region = 'East'  THEN total_price ELSE 0 END) AS east,
  SUM(CASE WHEN region = 'West'  THEN total_price ELSE 0 END) AS west
FROM sales
GROUP BY category;


-- ---------------- I. Bonus: Window Function ----------------

-- I1: Har category ka top customer (RANK)
SELECT category, customer_name, total_price, rnk
FROM (SELECT category, customer_name, total_price,
             RANK() OVER (PARTITION BY category
                          ORDER BY total_price DESC) AS rnk
      FROM sales) AS t
WHERE rnk = 1;