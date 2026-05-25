-- ============================================================
-- Script khôi phục CSDL: CoffeeShopDB
-- Project: CoffeeShopMVC (ASP.NET Core 8 + EF Core 8)
-- Tạo tự động từ Migrations
-- ============================================================

USE master;
GO

-- 1. Tạo database (nếu chưa có)
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = N'CoffeeShopDB')
BEGIN
    CREATE DATABASE CoffeeShopDB;
    PRINT 'Database CoffeeShopDB đã được tạo.';
END
ELSE
BEGIN
    PRINT 'Database CoffeeShopDB đã tồn tại, tiếp tục cài đặt bảng.';
END
GO

USE CoffeeShopDB;
GO

-- ============================================================
-- 2. Tạo bảng __EFMigrationsHistory (bắt buộc để EF Core hoạt động)
-- ============================================================
IF NOT EXISTS (SELECT * FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = '__EFMigrationsHistory')
BEGIN
    CREATE TABLE [__EFMigrationsHistory] (
        [MigrationId]    NVARCHAR(150) NOT NULL,
        [ProductVersion] NVARCHAR(32)  NOT NULL,
        CONSTRAINT [PK___EFMigrationsHistory] PRIMARY KEY ([MigrationId])
    );
    PRINT 'Bảng __EFMigrationsHistory đã được tạo.';
END
GO

-- ============================================================
-- 3. Tạo bảng Products
-- ============================================================
IF NOT EXISTS (SELECT * FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'Products')
BEGIN
    CREATE TABLE [Products] (
        [Id]               INT             NOT NULL IDENTITY(1,1),
        [Name]             NVARCHAR(MAX)   NULL,
        [Detail]           NVARCHAR(MAX)   NULL,
        [ImageUrl]         NVARCHAR(MAX)   NULL,
        [Price]            DECIMAL(18,2)   NOT NULL,
        [IsTrendingProduct] BIT            NOT NULL DEFAULT 0,
        CONSTRAINT [PK_Products] PRIMARY KEY ([Id])
    );
    PRINT 'Bảng Products đã được tạo.';
END
GO

-- ============================================================
-- 4. Xóa dữ liệu cũ (nếu bảng đã có data từ lần trước)
-- ============================================================
IF EXISTS (SELECT 1 FROM [Products])
BEGIN
    SET IDENTITY_INSERT [Products] OFF;
    DELETE FROM [Products];
    DBCC CHECKIDENT ('[Products]', RESEED, 0);
    PRINT 'Đã xóa dữ liệu cũ trong bảng Products.';
END
GO

-- ============================================================
-- 5. Insert dữ liệu seed (trạng thái cuối sau tất cả Migration)
-- ============================================================
SET IDENTITY_INSERT [Products] ON;

INSERT INTO [Products] ([Id], [Name], [Detail], [ImageUrl], [Price], [IsTrendingProduct])
VALUES
(
    1,
    N'America',
    N'Lorem ipsum dolor sit amet, consectetur adipiscing
                            elit. Proin euismod, velit vel bibendum bibendum, quam velit dictum nibh, quis facilisis
                            lorem sem eget ante. Aliquam erat volutpat. Integer id semper leo. Sed tincidunt enim eget
                            nulla varius, et tincidunt mauris ornare. Sed aliquet aliquet risus, vitae accumsan ligula
                            congue eu. Sed euismod, risus a faucibus tempus, est erat malesuada augue, euismod euismod
                            massa quam a magna. Integer id ante id ipsum tincidunt bibendum. Sed euismod, risus a
                            faucibus tempus, est erat malesuada augue, euismod euismod massa quam a magna.',
    N'https://insanelygoodrecipes.com/wp-content/uploads/2020/07/Cup-Of-Creamy-Coffee-1024x536.webp',
    25.00,
    1  -- IsTrendingProduct = true
),
(
    2,
    N'Vietnam',
    N'Lorem ipsum dolor sit amet, consectetur adipiscing
                            elit. Proin euismod, velit vel bibendum bibendum, quam velit dictum nibh, quis facilisis
                            lorem sem eget ante. Aliquam erat volutpat. Integer id semper leo. Sed tincidunt enim eget
                            nulla varius, et tincidunt mauris ornare. Sed aliquet aliquet risus, vitae accumsan ligula
                            congue eu. Sed euismod, risus a faucibus tempus, est erat malesuada augue, euismod euismod
                            massa quam a magna. Integer id ante id ipsum tincidunt bibendum. Sed euismod, risus a
                            faucibus tempus, est erat malesuada augue, euismod euismod massa quam a magna.',
    N'https://insanelygoodrecipes.com/wp-content/uploads/2020/07/Cup-Of-Creamy-Coffee-1024x536.webp',
    20.00,
    1  -- IsTrendingProduct = true
),
(
    3,
    N'United Kingdom',
    N'Lorem ipsum dolor sit amet, consectetur adipiscing
                            elit. Proin euismod, velit vel bibendum bibendum, quam velit dictum nibh, quis facilisis
                            lorem sem eget ante. Aliquam erat volutpat. Integer id semper leo. Sed tincidunt enim eget
                            nulla varius, et tincidunt mauris ornare. Sed aliquet aliquet risus, vitae accumsan ligula
                            congue eu. Sed euismod, risus a faucibus tempus, est erat malesuada augue, euismod euismod
                            massa quam a magna. Integer id ante id ipsum tincidunt bibendum. Sed euismod, risus a
                            faucibus tempus, est erat malesuada augue, euismod euismod massa quam a magna.',
    N'https://insanelygoodrecipes.com/wp-content/uploads/2020/07/Cup-Of-Creamy-Coffee-1024x536.webp',
    15.00,
    1  -- IsTrendingProduct = true
),
(
    4,
    N'India',
    N'Lorem ipsum dolor sit amet, consectetur adipiscing
                            elit. Proin euismod, velit vel bibendum bibendum, quam velit dictum nibh, quis facilisis
                            lorem sem eget ante. Aliquam erat volutpat. Integer id semper leo. Sed tincidunt enim eget
                            nulla varius, et tincidunt mauris ornare. Sed aliquet aliquet risus, vitae accumsan ligula
                            congue eu. Sed euismod, risus a faucibus tempus, est erat malesuada augue, euismod euismod
                            massa quam a magna. Integer id ante id ipsum tincidunt bibendum. Sed euismod, risus a
                            faucibus tempus, est erat malesuada augue, euismod euismod massa quam a magna.',
    N'https://insanelygoodrecipes.com/wp-content/uploads/2020/07/Cup-Of-Creamy-Coffee-1024x536.webp',
    15.00,
    0  -- IsTrendingProduct = false
),
(
    5,
    N'Russian',
    N'Lorem ipsum dolor sit amet, consectetur adipiscing
                            elit. Proin euismod, velit vel bibendum bibendum, quam velit dictum nibh, quis facilisis
                            lorem sem eget ante. Aliquam erat volutpat. Integer id semper leo. Sed tincidunt enim eget
                            nulla varius, et tincidunt mauris ornare. Sed aliquet aliquet risus, vitae accumsan ligula
                            congue eu. Sed euismod, risus a faucibus tempus, est erat malesuada augue, euismod euismod
                            massa quam a magna. Integer id ante id ipsum tincidunt bibendum. Sed euismod, risus a
                            faucibus tempus, est erat malesuada augue, euismod euismod massa quam a magna.',
    N'https://insanelygoodrecipes.com/wp-content/uploads/2020/07/Cup-Of-Creamy-Coffee-1024x536.webp',
    25.00,
    0  -- IsTrendingProduct = false
),
(
    6,
    N'France',
    N'Lorem ipsum dolor sit amet, consectetur adipiscing
                            elit. Proin euismod, velit vel bibendum bibendum, quam velit dictum nibh, quis facilisis
                            lorem sem eget ante. Aliquam erat volutpat. Integer id semper leo. Sed tincidunt enim eget
                            nulla varius, et tincidunt mauris ornare. Sed aliquet aliquet risus, vitae accumsan ligula
                            congue eu. Sed euismod, risus a faucibus tempus, est erat malesuada augue, euismod euismod
                            massa quam a magna. Integer id ante id ipsum tincidunt bibendum. Sed euismod, risus a
                            faucibus tempus, est erat malesuada augue, euismod euismod massa quam a magna.',
    N'https://insanelygoodrecipes.com/wp-content/uploads/2020/07/Cup-Of-Creamy-Coffee-1024x536.webp',
    35.00,
    0  -- IsTrendingProduct = false
);

SET IDENTITY_INSERT [Products] OFF;
PRINT 'Đã insert 6 sản phẩm vào bảng Products.';
GO

-- ============================================================
-- 6. Ghi lịch sử Migration vào __EFMigrationsHistory
--    (để EF Core không chạy lại Migration khi khởi động app)
-- ============================================================
DELETE FROM [__EFMigrationsHistory];

INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
VALUES
('20260508020116_FirstCreate',         '8.0.0'),
('20260508020735_seeddata',            '8.0.0'),
('20260511022320_UpdateDetail',        '8.0.0'),
('20260511053549_UpdateTrendingProducts', '8.0.0');

PRINT 'Đã ghi lịch sử 4 Migration vào __EFMigrationsHistory.';
GO

-- ============================================================
-- 7. Kiểm tra kết quả
-- ============================================================
PRINT '=== Kiểm tra dữ liệu Products ===';
SELECT Id, Name, Price, IsTrendingProduct,
       LEFT(Detail, 50) + '...' AS DetailPreview,
       ImageUrl
FROM [Products]
ORDER BY Id;

PRINT '=== Kiểm tra Migration History ===';
SELECT * FROM [__EFMigrationsHistory];

PRINT '============================================';
PRINT 'HOÀN TẤT! Database CoffeeShopDB đã được khôi phục.';
PRINT 'Connection String: Server=.;Database=CoffeeShopDB;Integrated Security=True;TrustServerCertificate=True;';
PRINT '============================================';
GO
