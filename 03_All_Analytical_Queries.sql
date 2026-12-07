USE [PharmacyDW];
GO
--What are the sales figures per weekday and per medication?
SELECT 
    MedicineName AS Medication,
    SUM(CASE WHEN WeekdayName = 'Monday' THEN Quantity ELSE 0 END) AS [Monday],
    SUM(CASE WHEN WeekdayName = 'Tuesday' THEN Quantity ELSE 0 END) AS [Tuesday],
    SUM(CASE WHEN WeekdayName = 'Wednesday' THEN Quantity ELSE 0 END) AS [Wednesday],
    SUM(CASE WHEN WeekdayName = 'Thursday' THEN Quantity ELSE 0 END) AS [Thursday],
    SUM(CASE WHEN WeekdayName = 'Friday' THEN Quantity ELSE 0 END) AS [Friday],
    SUM(CASE WHEN WeekdayName = 'Saturday' THEN Quantity ELSE 0 END) AS [Saturday],
    SUM(CASE WHEN WeekdayName = 'Sunday' THEN Quantity ELSE 0 END) AS [Sunday]
FROM Fact_Sales f
JOIN Dim_Date d ON f.DateKey = d.DateKey
JOIN Dim_Medicine m ON f.MedicineKey = m.MedicineKey
GROUP BY MedicineName
ORDER BY MedicineName;
GO

-- 2. What is the total quantity sold per medication per month?
SELECT 
    MedicineName AS Medication,
    SUM(CASE WHEN MonthName = 'January' THEN Quantity ELSE 0 END) AS [January],
    SUM(CASE WHEN MonthName = 'February' THEN Quantity ELSE 0 END) AS [February],
    SUM(CASE WHEN MonthName = 'March' THEN Quantity ELSE 0 END) AS [March],
    SUM(CASE WHEN MonthName = 'April' THEN Quantity ELSE 0 END) AS [April],
    SUM(CASE WHEN MonthName = 'May' THEN Quantity ELSE 0 END) AS [May],
    SUM(CASE WHEN MonthName = 'June' THEN Quantity ELSE 0 END) AS [June],
    SUM(CASE WHEN MonthName = 'July' THEN Quantity ELSE 0 END) AS [July],
    SUM(CASE WHEN MonthName = 'August' THEN Quantity ELSE 0 END) AS [August],
    SUM(CASE WHEN MonthName = 'September' THEN Quantity ELSE 0 END) AS [September],
    SUM(CASE WHEN MonthName = 'October' THEN Quantity ELSE 0 END) AS [October],
    SUM(CASE WHEN MonthName = 'November' THEN Quantity ELSE 0 END) AS [November],
    SUM(CASE WHEN MonthName = 'December' THEN Quantity ELSE 0 END) AS [December]
FROM Fact_Sales f
JOIN Dim_Date d ON f.DateKey = d.DateKey
JOIN Dim_Medicine m ON f.MedicineKey = m.MedicineKey
GROUP BY MedicineName
ORDER BY MedicineName;
GO

-- 3. What is the quantity per active ingredient, by customer gender?
SELECT 
    m.ActiveIngredient,
    SUM(CASE WHEN c.Gender = 'M' THEN f.Quantity ELSE 0 END) AS [Male],
    SUM(CASE WHEN c.Gender = 'F' THEN f.Quantity ELSE 0 END) AS [Female]
FROM Fact_Sales f
JOIN Dim_Customer c ON f.CustomerKey = c.CustomerKey
JOIN Dim_Medicine m ON f.MedicineKey = m.MedicineKey
GROUP BY m.ActiveIngredient
ORDER BY m.ActiveIngredient;
GO

-- 4. What are the quantities sold, by active ingredient, by supplier (AIM)? 
SELECT 
    m.ActiveIngredient,
    SUM(CASE WHEN m.Supplier = 'A. Menarini Portugal' THEN f.Quantity ELSE 0 END) AS [A. Menarini Portugal],
    SUM(CASE WHEN m.Supplier = 'AbbVie, Lda' THEN f.Quantity ELSE 0 END) AS [AbbVie, Lda],
    SUM(CASE WHEN m.Supplier = 'Accord Healthcare' THEN f.Quantity ELSE 0 END) AS [Accord Healthcare],
    SUM(CASE WHEN m.Supplier = 'Anygen Pharmaceuticals' THEN f.Quantity ELSE 0 END) AS [Anygen Pharmaceuticals],
    SUM(CASE WHEN m.Supplier = 'Astellas Pharma' THEN f.Quantity ELSE 0 END) AS [Astellas Pharma],
    SUM(CASE WHEN m.Supplier = 'AstraZeneca' THEN f.Quantity ELSE 0 END) AS [AstraZeneca],
    SUM(CASE WHEN m.Supplier = 'Bayer Portugal' THEN f.Quantity ELSE 0 END) AS [Bayer Portugal],
    SUM(CASE WHEN m.Supplier = 'Bene Farmacêutica' THEN f.Quantity ELSE 0 END) AS [Bene Farmacêutica],
    SUM(CASE WHEN m.Supplier = 'Bluepharma' THEN f.Quantity ELSE 0 END) AS [Bluepharma],
    SUM(CASE WHEN m.Supplier = 'Boehringer Ingelheim' THEN f.Quantity ELSE 0 END) AS [Boehringer Ingelheim],
    SUM(CASE WHEN m.Supplier = 'Generis Farmacêutica' THEN f.Quantity ELSE 0 END) AS [Generis Farmacêutica],
    SUM(CASE WHEN m.Supplier = 'GlaxoSmithKline' THEN f.Quantity ELSE 0 END) AS [GlaxoSmithKline],
    SUM(CASE WHEN m.Supplier = 'Johnson & Johnson' THEN f.Quantity ELSE 0 END) AS [Johnson & Johnson],
    SUM(CASE WHEN m.Supplier = 'Laboratórios Vitória' THEN f.Quantity ELSE 0 END) AS [Laboratórios Vitória],
    SUM(CASE WHEN m.Supplier = 'Medinfar' THEN f.Quantity ELSE 0 END) AS [Medinfar],
    SUM(CASE WHEN m.Supplier = 'Merck' THEN f.Quantity ELSE 0 END) AS [Merck],
    SUM(CASE WHEN m.Supplier = 'Novartis' THEN f.Quantity ELSE 0 END) AS [Novartis],
    SUM(CASE WHEN m.Supplier = 'Pfizer' THEN f.Quantity ELSE 0 END) AS [Pfizer],
    SUM(CASE WHEN m.Supplier = 'Roche' THEN f.Quantity ELSE 0 END) AS [Roche],
    SUM(CASE WHEN m.Supplier = 'Sanofi' THEN f.Quantity ELSE 0 END) AS [Sanofi]
FROM Fact_Sales f
JOIN Dim_Medicine m ON f.MedicineKey = m.MedicineKey
GROUP BY m.ActiveIngredient
ORDER BY m.ActiveIngredient;
GO
