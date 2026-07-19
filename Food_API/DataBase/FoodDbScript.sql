USE [Food]
GO
/****** Object:  Table [dbo].[FoodMaster]    Script Date: 19-07-2026 2.37.52 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[FoodMaster](
	[FoodId] [int] IDENTITY(1,1) NOT NULL,
	[FoodCode] [varchar](20) NOT NULL,
	[FoodName] [varchar](100) NOT NULL,
	[Category] [varchar](50) NOT NULL,
	[Description] [varchar](250) NULL,
	[Price] [decimal](18, 2) NOT NULL,
	[Quantity] [int] NOT NULL,
	[UOM] [varchar](20) NOT NULL,
	[IsAvailable] [bit] NOT NULL,
	[IsActive] [bit] NOT NULL,
	[CreatedBy] [varchar](100) NULL,
	[CreatedDate] [datetime] NULL,
	[UpdatedBy] [varchar](100) NULL,
	[UpdatedDate] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[FoodId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[FoodMaster] ON 
GO
INSERT [dbo].[FoodMaster] ([FoodId], [FoodCode], [FoodName], [Category], [Description], [Price], [Quantity], [UOM], [IsAvailable], [IsActive], [CreatedBy], [CreatedDate], [UpdatedBy], [UpdatedDate]) VALUES (1, N'VG001', N'Curd Rice', N'Veg', N'Blended rice', CAST(95.00 AS Decimal(18, 2)), 20, N'Plate', 1, 1, N'admin', CAST(N'2026-07-02T00:00:00.000' AS DateTime), N'DESKTOP-RRIC29Q\Acer', CAST(N'2026-07-16T20:36:34.250' AS DateTime))
GO
INSERT [dbo].[FoodMaster] ([FoodId], [FoodCode], [FoodName], [Category], [Description], [Price], [Quantity], [UOM], [IsAvailable], [IsActive], [CreatedBy], [CreatedDate], [UpdatedBy], [UpdatedDate]) VALUES (2, N'NV002', N'Mutton Curry', N'Non-Veg', N'Slow cooked mutton in traditional spices', CAST(320.00 AS Decimal(18, 2)), 15, N'Plate', 1, 1, N'admin', CAST(N'2026-07-07T00:00:00.000' AS DateTime), N'DESKTOP-RRIC29Q\Acer', CAST(N'2026-07-16T20:36:44.287' AS DateTime))
GO
INSERT [dbo].[FoodMaster] ([FoodId], [FoodCode], [FoodName], [Category], [Description], [Price], [Quantity], [UOM], [IsAvailable], [IsActive], [CreatedBy], [CreatedDate], [UpdatedBy], [UpdatedDate]) VALUES (3, N'BV002', N'Cold Coffee', N'Beverage', N'Chilled coffee with milk and ice cream', CAST(90.00 AS Decimal(18, 2)), 40, N'Glass', 1, 1, N'admin', CAST(N'2026-07-11T00:00:00.000' AS DateTime), N'DESKTOP-RRIC29Q\Acer', CAST(N'2026-07-16T15:56:52.170' AS DateTime))
GO
INSERT [dbo].[FoodMaster] ([FoodId], [FoodCode], [FoodName], [Category], [Description], [Price], [Quantity], [UOM], [IsAvailable], [IsActive], [CreatedBy], [CreatedDate], [UpdatedBy], [UpdatedDate]) VALUES (4, N'DS005', N'Ice Cream', N'Dessert', N'Vanilla ice cream scoop', CAST(50.00 AS Decimal(18, 2)), 60, N'Scoop', 1, 1, N'admin', CAST(N'2026-07-12T00:00:00.000' AS DateTime), N'DESKTOP-RRIC29Q\Acer', CAST(N'2026-07-18T12:08:23.133' AS DateTime))
GO
INSERT [dbo].[FoodMaster] ([FoodId], [FoodCode], [FoodName], [Category], [Description], [Price], [Quantity], [UOM], [IsAvailable], [IsActive], [CreatedBy], [CreatedDate], [UpdatedBy], [UpdatedDate]) VALUES (10, N'VG007', N'Veg Fried Rice', N'Veg', N'Fried rice prepared with fresh vegetables and sauces', CAST(150.00 AS Decimal(18, 2)), 40, N'Plate', 1, 1, N'admin', CAST(N'2026-07-16T00:00:00.000' AS DateTime), N'DESKTOP-RRIC29Q\Acer', CAST(N'2026-07-18T12:08:34.947' AS DateTime))
GO
INSERT [dbo].[FoodMaster] ([FoodId], [FoodCode], [FoodName], [Category], [Description], [Price], [Quantity], [UOM], [IsAvailable], [IsActive], [CreatedBy], [CreatedDate], [UpdatedBy], [UpdatedDate]) VALUES (11, N'VG008', N'Chapati With Veg Curry', N'Veg', N'Soft chapati served with mixed vegetable curry', CAST(100.00 AS Decimal(18, 2)), 50, N'PLATE', 1, 1, N'admin', CAST(N'2026-07-16T00:00:00.000' AS DateTime), NULL, NULL)
GO
INSERT [dbo].[FoodMaster] ([FoodId], [FoodCode], [FoodName], [Category], [Description], [Price], [Quantity], [UOM], [IsAvailable], [IsActive], [CreatedBy], [CreatedDate], [UpdatedBy], [UpdatedDate]) VALUES (12, N'VG009', N'Paneer Tikka', N'Veg', N'Grilled paneer cubes with Indian spices', CAST(180.00 AS Decimal(18, 2)), 25, N'PLATE', 1, 1, N'admin', CAST(N'2026-07-16T00:00:00.000' AS DateTime), NULL, NULL)
GO
INSERT [dbo].[FoodMaster] ([FoodId], [FoodCode], [FoodName], [Category], [Description], [Price], [Quantity], [UOM], [IsAvailable], [IsActive], [CreatedBy], [CreatedDate], [UpdatedBy], [UpdatedDate]) VALUES (13, N'VG010', N'Veg Manchurian', N'Veg', N'Fried vegetable balls tossed in Manchurian sauce', CAST(170.00 AS Decimal(18, 2)), 30, N'PLATE', 1, 1, N'admin', CAST(N'2026-07-16T00:00:00.000' AS DateTime), NULL, NULL)
GO
INSERT [dbo].[FoodMaster] ([FoodId], [FoodCode], [FoodName], [Category], [Description], [Price], [Quantity], [UOM], [IsAvailable], [IsActive], [CreatedBy], [CreatedDate], [UpdatedBy], [UpdatedDate]) VALUES (14, N'NV007', N'Chicken Tandoori', N'Non-Veg', N'Roasted chicken marinated with traditional spices', CAST(350.00 AS Decimal(18, 2)), 20, N'PLATE', 1, 1, N'admin', CAST(N'2026-07-16T00:00:00.000' AS DateTime), NULL, NULL)
GO
INSERT [dbo].[FoodMaster] ([FoodId], [FoodCode], [FoodName], [Category], [Description], [Price], [Quantity], [UOM], [IsAvailable], [IsActive], [CreatedBy], [CreatedDate], [UpdatedBy], [UpdatedDate]) VALUES (15, N'NV008', N'Chicken Noodles', N'Non-Veg', N'Stir fried noodles cooked with chicken and vegetables', CAST(190.00 AS Decimal(18, 2)), 35, N'PLATE', 1, 1, N'admin', CAST(N'2026-07-16T00:00:00.000' AS DateTime), NULL, NULL)
GO
INSERT [dbo].[FoodMaster] ([FoodId], [FoodCode], [FoodName], [Category], [Description], [Price], [Quantity], [UOM], [IsAvailable], [IsActive], [CreatedBy], [CreatedDate], [UpdatedBy], [UpdatedDate]) VALUES (16, N'NV009', N'Mutton Biryani', N'Non-Veg', N'Basmati rice cooked with spicy mutton pieces', CAST(320.00 AS Decimal(18, 2)), 18, N'PLATE', 1, 1, N'admin', CAST(N'2026-07-16T00:00:00.000' AS DateTime), NULL, NULL)
GO
INSERT [dbo].[FoodMaster] ([FoodId], [FoodCode], [FoodName], [Category], [Description], [Price], [Quantity], [UOM], [IsAvailable], [IsActive], [CreatedBy], [CreatedDate], [UpdatedBy], [UpdatedDate]) VALUES (17, N'NV010', N'Chicken Burger', N'Non-Veg', N'Burger with crispy chicken patty and sauces', CAST(220.00 AS Decimal(18, 2)), 25, N'Plate', 1, 1, N'admin', CAST(N'2026-07-16T00:00:00.000' AS DateTime), N'DESKTOP-RRIC29Q\Acer', CAST(N'2026-07-16T15:55:21.947' AS DateTime))
GO
INSERT [dbo].[FoodMaster] ([FoodId], [FoodCode], [FoodName], [Category], [Description], [Price], [Quantity], [UOM], [IsAvailable], [IsActive], [CreatedBy], [CreatedDate], [UpdatedBy], [UpdatedDate]) VALUES (18, N'BV007', N'Chocolate Milkshake', N'Beverage', N'Cold milkshake blended with chocolate flavour', CAST(130.00 AS Decimal(18, 2)), 35, N'glass', 1, 1, N'admin', CAST(N'2026-07-16T00:00:00.000' AS DateTime), N'DESKTOP-RRIC29Q\Acer', CAST(N'2026-07-16T15:54:13.910' AS DateTime))
GO
INSERT [dbo].[FoodMaster] ([FoodId], [FoodCode], [FoodName], [Category], [Description], [Price], [Quantity], [UOM], [IsAvailable], [IsActive], [CreatedBy], [CreatedDate], [UpdatedBy], [UpdatedDate]) VALUES (19, N'BV008', N'Orange Juice', N'Beverage', N'Fresh orange juice with ice cubes', CAST(80.00 AS Decimal(18, 2)), 45, N'Liter', 0, 0, N'admin', CAST(N'2026-07-16T00:00:00.000' AS DateTime), N'DESKTOP-RRIC29Q\Acer', CAST(N'2026-07-16T15:58:07.893' AS DateTime))
GO
INSERT [dbo].[FoodMaster] ([FoodId], [FoodCode], [FoodName], [Category], [Description], [Price], [Quantity], [UOM], [IsAvailable], [IsActive], [CreatedBy], [CreatedDate], [UpdatedBy], [UpdatedDate]) VALUES (20, N'BV009', N'Rose Milk', N'Beverage', N'Chilled milk mixed with rose flavour', CAST(70.00 AS Decimal(18, 2)), 40, N'GLASS', 1, 1, N'admin', CAST(N'2026-07-16T00:00:00.000' AS DateTime), NULL, NULL)
GO
INSERT [dbo].[FoodMaster] ([FoodId], [FoodCode], [FoodName], [Category], [Description], [Price], [Quantity], [UOM], [IsAvailable], [IsActive], [CreatedBy], [CreatedDate], [UpdatedBy], [UpdatedDate]) VALUES (21, N'DS009', N'Rasmalai', N'Dessert', N'Soft cheese dumplings soaked in sweet milk', CAST(120.00 AS Decimal(18, 2)), 20, N'PLATE', 1, 1, N'admin', CAST(N'2026-07-16T00:00:00.000' AS DateTime), NULL, NULL)
GO
INSERT [dbo].[FoodMaster] ([FoodId], [FoodCode], [FoodName], [Category], [Description], [Price], [Quantity], [UOM], [IsAvailable], [IsActive], [CreatedBy], [CreatedDate], [UpdatedBy], [UpdatedDate]) VALUES (22, N'DS010', N'Chocolate Cake', N'Dessert', N'Soft chocolate cake with cream topping', CAST(250.00 AS Decimal(18, 2)), 15, N'PIECE', 1, 1, N'admin', CAST(N'2026-07-16T00:00:00.000' AS DateTime), NULL, NULL)
GO
INSERT [dbo].[FoodMaster] ([FoodId], [FoodCode], [FoodName], [Category], [Description], [Price], [Quantity], [UOM], [IsAvailable], [IsActive], [CreatedBy], [CreatedDate], [UpdatedBy], [UpdatedDate]) VALUES (24, N'SN005', N'French Fries', N'Snacks', N'Crispy potato fries with seasoning', CAST(110.00 AS Decimal(18, 2)), 50, N'PLATE', 1, 1, N'admin', CAST(N'2026-07-16T00:00:00.000' AS DateTime), NULL, NULL)
GO
INSERT [dbo].[FoodMaster] ([FoodId], [FoodCode], [FoodName], [Category], [Description], [Price], [Quantity], [UOM], [IsAvailable], [IsActive], [CreatedBy], [CreatedDate], [UpdatedBy], [UpdatedDate]) VALUES (26, N'KP001', N'Kothu Parotta', N'Non-Veg', N' parotta and chicken', CAST(100.00 AS Decimal(18, 2)), 90, N'Plate', 1, 1, N'DESKTOP-RRIC29Q\Acer', CAST(N'2026-07-19T11:50:49.993' AS DateTime), N'DESKTOP-RRIC29Q\Acer', CAST(N'2026-07-19T11:51:11.570' AS DateTime))
GO
SET IDENTITY_INSERT [dbo].[FoodMaster] OFF
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ__FoodMast__58AA23F83FFF04B6]    Script Date: 19-07-2026 2.37.52 PM ******/
ALTER TABLE [dbo].[FoodMaster] ADD UNIQUE NONCLUSTERED 
(
	[FoodCode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[FoodMaster] ADD  DEFAULT ((0)) FOR [Quantity]
GO
ALTER TABLE [dbo].[FoodMaster] ADD  DEFAULT ((1)) FOR [IsAvailable]
GO
ALTER TABLE [dbo].[FoodMaster] ADD  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[FoodMaster] ADD  DEFAULT (getdate()) FOR [CreatedDate]
GO
/****** Object:  StoredProcedure [dbo].[sp_FoodMaster_Delete]    Script Date: 19-07-2026 2.37.52 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
 CREATE PROCEDURE [dbo].[sp_FoodMaster_Delete]
(
    @FoodId INT
)
AS
BEGIN
    DELETE FROM FoodMaster
    WHERE FoodId = @FoodId;
END;
GO
/****** Object:  StoredProcedure [dbo].[sp_FoodMaster_GetAll]    Script Date: 19-07-2026 2.37.52 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[sp_FoodMaster_GetAll]
AS
BEGIN
    SELECT
        FoodId,
        FoodCode,
        FoodName,
        Category,
        Description,
        Price,
        Quantity,
        UOM,
        IsAvailable,
        IsActive,
        CreatedBy,
        CreatedDate,
        UpdatedBy,
        UpdatedDate
    FROM FoodMaster
    ORDER BY FoodId;
END;
GO
/****** Object:  StoredProcedure [dbo].[sp_FoodMaster_GetById]    Script Date: 19-07-2026 2.37.52 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
  CREATE PROCEDURE [dbo].[sp_FoodMaster_GetById]
(
    @FoodId INT
)
AS
BEGIN
    SELECT
        FoodId,
        FoodCode,
        FoodName,
        Category,
        Description,
        Price,
        Quantity,
        UOM,
        IsAvailable,
        IsActive,
        CreatedBy,
        CreatedDate,
        UpdatedBy,
        UpdatedDate
    FROM FoodMaster
    WHERE FoodId = @FoodId;
END;
GO
/****** Object:  StoredProcedure [dbo].[sp_FoodMaster_GetPaged]    Script Date: 19-07-2026 2.37.52 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
create PROCEDURE [dbo].[sp_FoodMaster_GetPaged]
 
    @FoodCode     VARCHAR(20) = NULL,
    @FoodName     VARCHAR(100) = NULL,
    @Category     VARCHAR(50) = NULL,
    @PageNumber   INT = 1,
    @PageSize     INT = 10
 
AS
BEGIN
 
    SET NOCOUNT ON;
 
    -- Default paging
    IF (@PageNumber <= 0) SET @PageNumber = 1;
    IF (@PageSize <= 0) SET @PageSize = 10;
 
    DECLARE @Offset INT = (@PageNumber - 1) * @PageSize;
 
    -- Main Data
    SELECT
        FoodId,
        FoodCode,
        FoodName,
        Category,
        [Description],
        Price,
        Quantity,
        UOM,
        IsAvailable,
        IsActive,
        CreatedBy,
        CreatedDate,
        UpdatedBy,
        UpdatedDate,
        COUNT(*) OVER() AS TotalRecords
 
    FROM dbo.FoodMaster
 
    WHERE
        (@FoodCode IS NULL OR FoodCode LIKE '%' + @FoodCode + '%')
        AND (@FoodName IS NULL OR FoodName LIKE '%' + @FoodName + '%')
        AND (@Category IS NULL OR Category LIKE '%' + @Category + '%')
 
    ORDER BY FoodId ASC
 
    OFFSET @Offset ROWS
    FETCH NEXT @PageSize ROWS ONLY;
 
    -- Total Count (For Pagination)
    SELECT
        COUNT(1) AS TotalRecords
    FROM dbo.FoodMaster
    WHERE
        (@FoodCode IS NULL OR FoodCode LIKE '%' + @FoodCode + '%')
        AND (@FoodName IS NULL OR FoodName LIKE '%' + @FoodName + '%')
        AND (@Category IS NULL OR Category LIKE '%' + @Category + '%');
 
END
GO
/****** Object:  StoredProcedure [dbo].[sp_FoodMaster_insert]    Script Date: 19-07-2026 2.37.52 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[sp_FoodMaster_insert]
(
    @FoodCode VARCHAR(20),
    @FoodName VARCHAR(100),
    @Category VARCHAR(50),
    @Description VARCHAR(250),
    @Price DECIMAL(18,2),
    @Quantity INT,
    @UOM VARCHAR(20),
    @IsAvailable BIT,
    @IsActive BIT
)
AS
BEGIN
    INSERT INTO FoodMaster
    (
        FoodCode,
        FoodName,
        Category,
        Description,
        Price,
        Quantity,
        UOM,
        IsAvailable,
        IsActive,
        CreatedBy,
        CreatedDate
    )
    VALUES
    (
        @FoodCode,
        @FoodName,
        @Category,
        @Description,
        @Price,
        @Quantity,
        @UOM,
        @IsAvailable,
        @IsActive,
        SYSTEM_USER,
        GETDATE()
    );
END;
GO
/****** Object:  StoredProcedure [dbo].[sp_foodmaster_update]    Script Date: 19-07-2026 2.37.52 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[sp_foodmaster_update]
(
    @FoodId INT,
    @FoodCode VARCHAR(20),
    @FoodName VARCHAR(100),
    @Category VARCHAR(50),
    @Description VARCHAR(250),
    @Price DECIMAL(18,2),
    @Quantity INT,
    @UOM VARCHAR(20),
    @IsAvailable BIT,
    @IsActive BIT
)
AS
BEGIN
    UPDATE FoodMaster
    SET
        FoodCode     = @FoodCode,
        FoodName     = @FoodName,
        Category     = @Category,
        Description  = @Description,
        Price        = @Price,
        Quantity     = @Quantity,
        UOM          = @UOM,
        IsAvailable  = @IsAvailable,
        IsActive     = @IsActive,
        UpdatedBy    = SYSTEM_USER,
        UpdatedDate  = GETDATE()
    WHERE FoodId = @FoodId;
END;
GO
