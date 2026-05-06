# Setup and Run Guide

## Prerequisites
- Visual Studio Community (2022 recommended)
- .NET Framework 4.0 targeting pack or upgrade to .NET Framework 4.8
- SQL Server (Express is fine) and SSMS

## Step 1: Create the Database
Open SSMS and run the script below in a new query window.

```sql
IF DB_ID(N'sales') IS NULL
BEGIN
    CREATE DATABASE sales;
END
GO

USE sales;
GO

IF OBJECT_ID(N'dbo.Users_Table', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Users_Table (
        UserId INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        UserName NVARCHAR(100) NOT NULL,
        Pwd NVARCHAR(100) NOT NULL,
        Role NVARCHAR(50) NOT NULL,
        CreatedUserId INT NULL
    );
END
GO

IF OBJECT_ID(N'dbo.OppType_Table', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.OppType_Table (
        OppId INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        Name NVARCHAR(100) NOT NULL,
        CreatedByUserId INT NULL
    );
END
GO

IF OBJECT_ID(N'dbo.Client_Table', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Client_Table (
        Id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        Name NVARCHAR(200) NOT NULL,
        CreatedUserId INT NOT NULL,
        [timestamp] DATETIME NOT NULL,
        CType INT NULL,
        ChanceToClose NVARCHAR(50) NULL,
        EBudget NVARCHAR(50) NULL,
        Duration NVARCHAR(50) NULL,
        ContactName NVARCHAR(100) NULL,
        ContactMobile NVARCHAR(50) NULL,
        Description NVARCHAR(500) NULL,
        Notes NVARCHAR(500) NULL
    );
END
GO

IF OBJECT_ID(N'dbo.Proposal_Table', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Proposal_Table (
        Id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        Name NVARCHAR(200) NOT NULL,
        CreatedUserId INT NOT NULL,
        [timestamp] DATETIME NOT NULL,
        ChanceToClose NVARCHAR(50) NULL,
        EBudget NVARCHAR(50) NULL,
        Duration NVARCHAR(50) NULL,
        ContactName NVARCHAR(100) NULL,
        ContactMobile NVARCHAR(50) NULL,
        Description NVARCHAR(500) NULL,
        Notes NVARCHAR(500) NULL,
        Amount FLOAT NULL,
        Revenue FLOAT NULL,
        [status] BIT NOT NULL DEFAULT(0),
        RejectionReason NVARCHAR(200) NULL
    );
END
GO

IF OBJECT_ID(N'dbo.Project_Table', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Project_Table (
        ProjId INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        ProjectName NVARCHAR(200) NOT NULL,
        ProjectManager INT NOT NULL,
        [timestamp] DATETIME NOT NULL,
        Amount FLOAT NULL,
        Revenue FLOAT NULL,
        Description NVARCHAR(500) NULL,
        [status] BIT NOT NULL DEFAULT(0),
        LaunchDate DATETIME NULL,
        Duration NVARCHAR(50) NULL,
        ContactName NVARCHAR(100) NULL,
        ContactMobile NVARCHAR(50) NULL,
        Notes NVARCHAR(500) NULL
    );
END
GO

IF OBJECT_ID(N'dbo.Announcement_table', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Announcement_table (
        Id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        Message NVARCHAR(500) NOT NULL,
        [datetime] DATETIME NOT NULL,
        CreatedUserId INT NOT NULL
    );
END
GO

IF OBJECT_ID(N'dbo.fn_getType', N'FN') IS NULL
BEGIN
    EXEC('CREATE FUNCTION dbo.fn_getType(@OppId INT)
    RETURNS NVARCHAR(100)
    AS
    BEGIN
        DECLARE @name NVARCHAR(100);
        SELECT @name = Name FROM dbo.OppType_Table WHERE OppId = @OppId;
        RETURN ISNULL(@name, '''');
    END');
END
GO

IF OBJECT_ID(N'dbo.fn_getUserName', N'FN') IS NULL
BEGIN
    EXEC('CREATE FUNCTION dbo.fn_getUserName(@UserId INT)
    RETURNS NVARCHAR(100)
    AS
    BEGIN
        DECLARE @name NVARCHAR(100);
        SELECT @name = UserName FROM dbo.Users_Table WHERE UserId = @UserId;
        RETURN ISNULL(@name, '''');
    END');
END
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Users_Table WHERE UserName = 'admin')
BEGIN
    INSERT INTO dbo.Users_Table (UserName, Pwd, Role, CreatedUserId)
    VALUES ('admin', 'admin@123', 'Admin', NULL);
END
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Users_Table WHERE UserName = 'manager1')
BEGIN
    INSERT INTO dbo.Users_Table (UserName, Pwd, Role, CreatedUserId)
    VALUES ('manager1', 'manager123', 'Manager', 1);
END
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Users_Table WHERE UserName = 'sales1')
BEGIN
    INSERT INTO dbo.Users_Table (UserName, Pwd, Role, CreatedUserId)
    VALUES ('sales1', 'sales123', 'Sales', 1);
END
GO
```

## Step 2: Update the Connection String
Edit [Sales Management Portal/web.config](Sales%20Management%20Portal/web.config) and ensure both connection strings point to your SQL Server instance.

Examples:
- Local default instance:
  - `Data Source=.;Initial Catalog=sales;Integrated Security=True`
- SQL Express:
  - `Data Source=.\SQLEXPRESS;Initial Catalog=sales;Integrated Security=True`

## Step 3: Open and Run in Visual Studio
1. Open Visual Studio.
2. File -> Open -> Web Site.
3. Select the Sales Management Portal folder.
4. Right-click [Sales Management Portal/Login.aspx](Sales%20Management%20Portal/Login.aspx) and choose Set As Start Page.
5. Press F5.

## Test Logins
- admin / admin@123
- manager1 / manager123
- sales1 / sales123

## Common Errors and Fixes
- 403.14 Forbidden: open `Login.aspx` or set the start page.
- SQL Error 26 or network path not found: fix the server name in web.config.
- No announcements: login as sales and add one in [Sales Management Portal/Comments.aspx](Sales%20Management%20Portal/Comments.aspx).
