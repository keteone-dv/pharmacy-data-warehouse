USE [PharmacyDW];
GO

DROP TABLE IF EXISTS aux_pharmacy_names;
DROP TABLE IF EXISTS aux_pharmacy_ingredients;
DROP TABLE IF EXISTS aux_pharmacy_suppliers;
DROP TABLE IF EXISTS aux_pharmacy_customers;
GO


CREATE TABLE aux_pharmacy_names (
    id_aux INT PRIMARY KEY,
    medicine_name VARCHAR(50)
);

CREATE TABLE aux_pharmacy_ingredients (
    id_aux INT PRIMARY KEY,
    ingredient_name VARCHAR(50)
);

CREATE TABLE aux_pharmacy_suppliers (
    id_aux INT PRIMARY KEY,
    supplier_name VARCHAR(50)
);

CREATE TABLE aux_pharmacy_customers (
    id_aux INT PRIMARY KEY,
    first_name VARCHAR(30),
    gender CHAR(1)
);
GO

INSERT INTO aux_pharmacy_names VALUES
(51, 'Aspirina Plus'), (52, 'Ibuprofen Max'), (53, 'Paracetamol Extra'),
(54, 'Omeprazol Forte'), (55, 'Simvastatina 40mg'), (56, 'Metformina 1000mg'),
(57, 'Losartan 100mg'), (58, 'Amlodipina 10mg'), (59, 'Bisoprolol 10mg'),
(60, 'Calcio Forte'), (61, 'Vitamina C 500mg'), (62, 'Vitamina D 1000UI'),
(63, 'Ferro Complex'), (64, 'Magnesio 500mg'), (65, 'Zinco 50mg'),
(66, 'Probiotico Forte'), (67, 'Omega 3 1000mg'), (68, 'GripalNix'),
(69, 'GripalCare'), (70, 'Tylenol Forte'), (71, 'Benuron Max'),
(72, 'Brufen 800mg'), (73, 'Atorvastatina 20mg'), (74, 'Rosuvastatina 10mg'),
(75, 'Valsartan 160mg'), (76, 'Pantoprazol 40mg'), (77, 'Hydroclorotiazida 25mg'),
(78, 'Glibenclamida 5mg'), (79, 'Multivitamin Senior'), (80, 'Calcio + Magnesio'),
(81, 'Vitamin B Complex'), (82, 'Acid Folic'), (83, 'Antigripal'),
(84, 'Antiallergic'), (85, 'Cough Syrup'), (86, 'Nasal Spray'),
(87, 'Eye Drops'), (88, 'Cream Dermatologic'), (89, 'Antiseptic'),
(90, 'Bandages'), (91, 'Thermometer'), (92, 'Mask Surgical'),
(93, 'Alcohol Gel'), (94, 'Syringe'), (95, 'Cotton'),
(96, 'Gauze'), (97, 'Scissors'), (98, 'Tweezers'),
(99, 'First Aid Kit'), (100, 'Medical Gloves');
GO


INSERT INTO aux_pharmacy_ingredients VALUES
(1, 'Acetylsalicylic Acid'), (2, 'Ibuprofen'), (3, 'Paracetamol'),
(4, 'Iron Supplement'), (5, 'Vitamin C'), (6, 'Vitamin D'),
(7, 'Omeprazole'), (8, 'Pantoprazole'), (9, 'Simvastatin'),
(10, 'Metformin'), (11, 'Losartan'), (12, 'Amlodipine'),
(13, 'Bisoprolol'), (14, 'Calcium'), (15, 'Magnesium');


INSERT INTO aux_pharmacy_suppliers VALUES
(1, 'A. Menarini Portugal'), (2, 'AbbVie, Lda'), (3, 'Bayer Portugal'),
(4, 'Bene Farmacêutica'), (5, 'Johnson & Johnson'), (6, 'Accord Healthcare'),
(7, 'Generis Farmacêutica'), (8, 'Medinfar'), (9, 'Anygen Pharmaceuticals'),
(10, 'Bluepharma'), (11, 'Laboratórios Vitória'), (12, 'Astellas Pharma'),
(13, 'Novartis'), (14, 'Pfizer'), (15, 'Roche'),
(16, 'Sanofi'), (17, 'Merck'), (18, 'GlaxoSmithKline'),
(19, 'AstraZeneca'), (20, 'Boehringer Ingelheim');


INSERT INTO aux_pharmacy_customers VALUES
(41, 'Luís', 'M'), (42, 'Mariana', 'F'), (43, 'Filipe', 'M'),
(44, 'Helena', 'F'), (45, 'Bruno', 'M'), (46, 'Isabel', 'F'),
(47, 'Nuno', 'M'), (48, 'Adriana', 'F'), (49, 'Jorge', 'M'),
(50, 'Sandra', 'F'), (51, 'Alex', 'M'), (52, 'Mónica', 'F'),
(53, 'Rafael', 'M'), (54, 'Cristina', 'F'), (55, 'Daniel', 'M'),
(56, 'Liliana', 'F'), (57, 'Marco', 'M'), (58, 'Vanessa', 'F'),
(59, 'Fernando', 'M'), (60, 'Tânia', 'F'), (61, 'Arménio', 'M'),
(62, 'Olívia', 'F'), (63, 'Gil', 'M'), (64, 'Nádia', 'F'),
(65, 'Hélder', 'M'), (66, 'Érica', 'F'), (67, 'Ivo', 'M'),
(68, 'Lúcia', 'F'), (69, 'Emanuel', 'M'), (70, 'Anabela', 'F'),
(71, 'Xavier', 'M'), (72, 'Débora', 'F'), (73, 'Wilson', 'M'),
(74, 'Mélanie', 'F'), (75, 'César', 'M'), (76, 'Lurdes', 'F'),
(77, 'Edgar', 'M'), (78, 'Fátima', 'F'), (79, 'Valter', 'M'),
(80, 'Rosa', 'F'), (81, 'Nelson', 'M'), (82, 'Alice', 'F'),
(83, 'Dario', 'M'), (84, 'Noémia', 'F'), (85, 'Flávio', 'M'),
(86, 'Celeste', 'F'), (87, 'Artur', 'M'), (88, 'Eunice', 'F'),
(89, 'Gaspar', 'M'), (90, 'Lina', 'F'), (91, 'Ismael', 'M'),
(92, 'Nair', 'F'), (93, 'Leandro', 'M'), (94, 'Odete', 'F'),
(95, 'Mauro', 'M'), (96, 'Verónica', 'F'), (97, 'Telmo', 'M'),
(98, 'Xénia', 'F'), (99, 'Vítor', 'M'), (100, 'Yara', 'F');
GO


CREATE PROCEDURE populate_pharmacy_medicine (@numRecords INT)
AS
BEGIN
    DECLARE @medicine_count INT, @ingredient_count INT, @supplier_count INT;
    
    -- Get actual counts from auxiliary tables
    SELECT @medicine_count = COUNT(*) FROM aux_pharmacy_names;
    SELECT @ingredient_count = COUNT(*) FROM aux_pharmacy_ingredients;
    SELECT @supplier_count = COUNT(*) FROM aux_pharmacy_suppliers ;
    
  
    DECLARE @array_medicine TABLE (rowid INT, medicine_name VARCHAR(50));
    DECLARE @array_ingredient TABLE (rowid INT, ingredient_name VARCHAR(50));
    DECLARE @array_supplier TABLE (rowid INT, supplier_name VARCHAR(50));
    
    DECLARE @i INT = 1;
    DECLARE @tmpMedicine VARCHAR(50);
    DECLARE @tmpIngredient VARCHAR(50);
    DECLARE @tmpSupplier VARCHAR(50);
    DECLARE @random1 INT, @random2 INT, @random3 INT;
    
    -- Load auxiliary data
    -- Number rows 1..N so a random number in 1..N always matches a row
    -- (the id_aux values do not start at 1, e.g. medicine names use 51-100)
    INSERT INTO @array_medicine SELECT ROW_NUMBER() OVER (ORDER BY id_aux), medicine_name FROM aux_pharmacy_names;
    INSERT INTO @array_ingredient SELECT ROW_NUMBER() OVER (ORDER BY id_aux), ingredient_name FROM aux_pharmacy_ingredients;
    INSERT INTO @array_supplier SELECT ROW_NUMBER() OVER (ORDER BY id_aux), supplier_name FROM aux_pharmacy_suppliers;
    
    -- Clear existing data
    DELETE FROM Dim_Medicine;
    
    WHILE @i <= @numRecords
    BEGIN
        -- Random medicine 
        SET @random1 = CAST(RAND() * @medicine_count AS INT) + 1;
        SELECT @tmpMedicine = medicine_name FROM @array_medicine WHERE rowid = @random1;
        
        -- Random ingredient 
        SET @random2 = CAST(RAND() * @ingredient_count AS INT) + 1;
        SELECT @tmpIngredient = ingredient_name FROM @array_ingredient WHERE rowid = @random2;
        
        -- Random supplier 
        SET @random3 = CAST(RAND() * @supplier_count AS INT) + 1;
        SELECT @tmpSupplier = supplier_name FROM @array_supplier WHERE rowid = @random3;
        
        -- Insert into dimension table
        INSERT INTO Dim_Medicine (MedicineKey, MedicineName, ActiveIngredient, Supplier)
        VALUES (@i, @tmpMedicine, @tmpIngredient, @tmpSupplier);
        
        SET @i = @i + 1;
    END
    
END;
GO

-- Procedure 2: Populate Dim_Customer 
CREATE PROCEDURE populate_pharmacy_customer (@numRecords INT)
AS
BEGIN
    DECLARE @customer_count INT;
    
    -- Get actual number of customers in auxiliary table
    SELECT @customer_count = COUNT(*) FROM aux_pharmacy_customers;
    
    DECLARE @array_customer TABLE (rowid INT, first_name VARCHAR(30), gender CHAR(1));
    
    DECLARE @i INT = 1;
    DECLARE @tmpName VARCHAR(30);
    DECLARE @tmpGender CHAR(1);
    DECLARE @random INT;
    DECLARE @customerName VARCHAR(50);
    
    -- Load auxiliary data
    -- Number rows 1..N so a random number in 1..N always matches a row
    INSERT INTO @array_customer SELECT ROW_NUMBER() OVER (ORDER BY id_aux), first_name, gender FROM aux_pharmacy_customers;
    
    -- Clear existing data
    DELETE FROM Dim_Customer;
    
    WHILE @i <= @numRecords
    BEGIN
        -- Random customer 
        SET @random = CAST(RAND() * @customer_count AS INT) + 1;
        
        SELECT @tmpName = first_name, @tmpGender = gender 
        FROM @array_customer 
        WHERE rowid = @random;
        
        -- Create full name
        SET @customerName = @tmpName + ' ' + 
            CASE @tmpGender 
                WHEN 'F' THEN 'Silva' 
                ELSE 'Santos' 
            END;
        
        -- Insert into dimension table
        INSERT INTO Dim_Customer (CustomerKey, CustomerName, Gender)
        VALUES (@i, @customerName, @tmpGender);
        
        SET @i = @i + 1;
    END
END;
GO

-- Procedure 3: Populate Dim_Date 
CREATE PROCEDURE populate_pharmacy_date (@year INT = 2024)
AS
BEGIN
    DECLARE @StartDate DATE = DATEFROMPARTS(@year, 1, 1);
    DECLARE @EndDate DATE = DATEFROMPARTS(@year, 12, 31);
    
    -- Clear existing data
    DELETE FROM Dim_Date;
    
    WHILE @StartDate <= @EndDate
    BEGIN
        INSERT INTO Dim_Date (DateKey, FullDate, WeekdayName, MonthName, Semester)
        VALUES (
            CAST(CONVERT(VARCHAR(8), @StartDate, 112) AS INT),
            @StartDate,
            DATENAME(WEEKDAY, @StartDate),
            DATENAME(MONTH, @StartDate),
            CASE WHEN MONTH(@StartDate) BETWEEN 1 AND 6 THEN 1 ELSE 2 END
        );
        
        SET @StartDate = DATEADD(DAY, 1, @StartDate);
    END
    
    DECLARE @rows INT = (SELECT COUNT(*) FROM Dim_Date);
    PRINT 'Dim_Date populated for year ' + CAST(@year AS VARCHAR) + ': ' + CAST(@rows AS VARCHAR) + ' records';
END;
GO

-- Procedure 4: Populate Fact_Sales 

CREATE PROCEDURE populate_pharmacy_sales (@numSales INT, @maxItems INT, @maxQuantity INT)
AS
BEGIN
    DELETE FROM Fact_Sales;
    
    DECLARE @i INT = 1;
    DECLARE @totalRecords INT = 0;
    
    WHILE @i <= @numSales
    BEGIN
        -- Random number of items for this sale 
        DECLARE @itemsInThisSale INT = CAST(RAND() * @maxItems AS INT) + 1;
        DECLARE @j INT = 0;
        
        -- Random date and customer for this sale
        DECLARE @randomDateKey INT, @randomCustomer INT;
        
        SELECT TOP 1 @randomDateKey = DateKey FROM Dim_Date ORDER BY NEWID();
        SELECT TOP 1 @randomCustomer = CustomerKey FROM Dim_Customer ORDER BY NEWID();
        
        -- For each item in the sale
        WHILE @j < @itemsInThisSale
        BEGIN
            -- Each item gets a DIFFERENT random medicine
            DECLARE @randomMedicine INT, @randomQuantity INT;
            
            SELECT TOP 1 @randomMedicine = MedicineKey FROM Dim_Medicine ORDER BY NEWID();
            SET @randomQuantity = CAST(RAND() * @maxQuantity AS INT) + 1;
            
            INSERT INTO Fact_Sales (DateKey, CustomerKey, MedicineKey, Quantity, SaleDateKey)
            VALUES (@randomDateKey, @randomCustomer, @randomMedicine, @randomQuantity, @randomDateKey);
            
            SET @j = @j + 1;
            SET @totalRecords = @totalRecords + 1;
        END
        
        SET @i = @i + 1;
    END
    
END;
GO


DELETE FROM Fact_Sales;  
DELETE FROM Dim_Medicine;
DELETE FROM Dim_Customer;
DELETE FROM Dim_Date;    
GO
-- 1. Populate date dimension (2024)
EXEC populate_pharmacy_date 2024;
GO

-- 2. Populate customer dimension 
EXEC populate_pharmacy_customer 100;
GO

-- 3. Populate medicine dimension 
EXEC populate_pharmacy_medicine 100;
GO

-- 4. Populate sales fact table
EXEC populate_pharmacy_sales 800, 5, 25;
GO

