
-- --------------------------------------------------
-- Entity Designer DDL Script for SQL Server 2005, 2008, 2012 and Azure
-- --------------------------------------------------
-- Date Created: 11/06/2025 12:50:59
-- Generated from EDMX file: E:\BankWeb\BankWeb\Models\BankModel.edmx
-- --------------------------------------------------

SET QUOTED_IDENTIFIER OFF;
GO
USE [BankDBEntities];
GO
IF SCHEMA_ID(N'dbo') IS NULL EXECUTE(N'CREATE SCHEMA [dbo]');
GO

-- --------------------------------------------------
-- Dropping existing FOREIGN KEY constraints
-- --------------------------------------------------

IF OBJECT_ID(N'[dbo].[FK__Account__BranchI__276EDEB3]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[Account] DROP CONSTRAINT [FK__Account__BranchI__276EDEB3];
GO
IF OBJECT_ID(N'[dbo].[FK__Account__Corpora__29572725]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[Account] DROP CONSTRAINT [FK__Account__Corpora__29572725];
GO
IF OBJECT_ID(N'[dbo].[FK__Account__Custome__267ABA7A]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[Account] DROP CONSTRAINT [FK__Account__Custome__267ABA7A];
GO
IF OBJECT_ID(N'[dbo].[FK__BranchMas__Corpo__060DEAE8]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[BranchMaster] DROP CONSTRAINT [FK__BranchMas__Corpo__060DEAE8];
GO
IF OBJECT_ID(N'[dbo].[FK__Customer__Branch__1FCDBCEB]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[Customer] DROP CONSTRAINT [FK__Customer__Branch__1FCDBCEB];
GO
IF OBJECT_ID(N'[dbo].[FK__Customer__Corpor__1ED998B2]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[Customer] DROP CONSTRAINT [FK__Customer__Corpor__1ED998B2];
GO
IF OBJECT_ID(N'[dbo].[FK__KYC__AccountNumb__30F848ED]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[KYC] DROP CONSTRAINT [FK__KYC__AccountNumb__30F848ED];
GO
IF OBJECT_ID(N'[dbo].[FK__KYC__CustomerId__1B0907CE]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[KYC] DROP CONSTRAINT [FK__KYC__CustomerId__1B0907CE];
GO
IF OBJECT_ID(N'[dbo].[FK__Transacti__Accou__2E1BDC42]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[Transactions] DROP CONSTRAINT [FK__Transacti__Accou__2E1BDC42];
GO

-- --------------------------------------------------
-- Dropping existing tables
-- --------------------------------------------------

IF OBJECT_ID(N'[dbo].[Account]', 'U') IS NOT NULL
    DROP TABLE [dbo].[Account];
GO
IF OBJECT_ID(N'[dbo].[BranchMaster]', 'U') IS NOT NULL
    DROP TABLE [dbo].[BranchMaster];
GO
IF OBJECT_ID(N'[dbo].[CorporateMaster]', 'U') IS NOT NULL
    DROP TABLE [dbo].[CorporateMaster];
GO
IF OBJECT_ID(N'[dbo].[Customer]', 'U') IS NOT NULL
    DROP TABLE [dbo].[Customer];
GO
IF OBJECT_ID(N'[dbo].[KYC]', 'U') IS NOT NULL
    DROP TABLE [dbo].[KYC];
GO
IF OBJECT_ID(N'[dbo].[Transactions]', 'U') IS NOT NULL
    DROP TABLE [dbo].[Transactions];
GO

-- --------------------------------------------------
-- Creating all tables
-- --------------------------------------------------

-- Creating table 'CorporateMasters'
CREATE TABLE [dbo].[CorporateMasters] (
    [CorporateId] int IDENTITY(1,1) NOT NULL,
    [CorporateName] nvarchar(100)  NOT NULL,
    [Email] nvarchar(100)  NULL,
    [Address] nvarchar(250)  NULL
);
GO

-- Creating table 'Accounts'
CREATE TABLE [dbo].[Accounts] (
    [AccountNumber] bigint  NOT NULL,
    [CustomerId] int  NULL,
    [AccountType] nvarchar(50)  NULL,
    [BranchId] int  NULL,
    [OpeningBalance] decimal(18,2)  NULL,
    [CreatedDate] datetime  NULL,
    [CorporateId] int  NULL
);
GO

-- Creating table 'BranchMasters'
CREATE TABLE [dbo].[BranchMasters] (
    [BranchId] int IDENTITY(1,1) NOT NULL,
    [BranchName] nvarchar(100)  NOT NULL,
    [IFSC] nvarchar(20)  NOT NULL,
    [Location] nvarchar(150)  NULL,
    [CorporateId] int  NULL
);
GO

-- Creating table 'Customers'
CREATE TABLE [dbo].[Customers] (
    [CustomerId] int IDENTITY(1,1) NOT NULL,
    [Name] nvarchar(100)  NOT NULL,
    [Phone] nvarchar(15)  NULL,
    [Email] nvarchar(100)  NULL,
    [Address] nvarchar(250)  NULL,
    [Aadhar] nvarchar(20)  NULL,
    [PAN] nvarchar(20)  NULL,
    [DOB] datetime  NULL,
    [CorporateId] int  NULL,
    [BranchId] int  NULL
);
GO

-- Creating table 'KYCs'
CREATE TABLE [dbo].[KYCs] (
    [KYCId] int IDENTITY(1,1) NOT NULL,
    [CustomerId] int  NULL,
    [PANFile] nvarchar(200)  NULL,
    [AadharFile] nvarchar(200)  NULL,
    [VerificationStatus] nvarchar(50)  NULL,
    [VerifiedDate] datetime  NULL,
    [AccountNumber] bigint  NULL
);
GO

-- Creating table 'Transactions'
CREATE TABLE [dbo].[Transactions] (
    [TransactionId] int IDENTITY(1,1) NOT NULL,
    [AccountNumber] bigint  NULL,
    [TransactionType] nvarchar(10)  NULL,
    [Amount] decimal(18,2)  NULL,
    [TransactionDate] datetime  NULL,
    [BalanceAfterTransaction] decimal(18,2)  NULL
);
GO

-- --------------------------------------------------
-- Creating all PRIMARY KEY constraints
-- --------------------------------------------------

-- Creating primary key on [CorporateId] in table 'CorporateMasters'
ALTER TABLE [dbo].[CorporateMasters]
ADD CONSTRAINT [PK_CorporateMasters]
    PRIMARY KEY CLUSTERED ([CorporateId] ASC);
GO

-- Creating primary key on [AccountNumber] in table 'Accounts'
ALTER TABLE [dbo].[Accounts]
ADD CONSTRAINT [PK_Accounts]
    PRIMARY KEY CLUSTERED ([AccountNumber] ASC);
GO

-- Creating primary key on [BranchId] in table 'BranchMasters'
ALTER TABLE [dbo].[BranchMasters]
ADD CONSTRAINT [PK_BranchMasters]
    PRIMARY KEY CLUSTERED ([BranchId] ASC);
GO

-- Creating primary key on [CustomerId] in table 'Customers'
ALTER TABLE [dbo].[Customers]
ADD CONSTRAINT [PK_Customers]
    PRIMARY KEY CLUSTERED ([CustomerId] ASC);
GO

-- Creating primary key on [KYCId] in table 'KYCs'
ALTER TABLE [dbo].[KYCs]
ADD CONSTRAINT [PK_KYCs]
    PRIMARY KEY CLUSTERED ([KYCId] ASC);
GO

-- Creating primary key on [TransactionId] in table 'Transactions'
ALTER TABLE [dbo].[Transactions]
ADD CONSTRAINT [PK_Transactions]
    PRIMARY KEY CLUSTERED ([TransactionId] ASC);
GO

-- --------------------------------------------------
-- Creating all FOREIGN KEY constraints
-- --------------------------------------------------

-- Creating foreign key on [BranchId] in table 'Accounts'
ALTER TABLE [dbo].[Accounts]
ADD CONSTRAINT [FK__Account__BranchI__0F975522]
    FOREIGN KEY ([BranchId])
    REFERENCES [dbo].[BranchMasters]
        ([BranchId])
    ON DELETE NO ACTION ON UPDATE NO ACTION;

-- Creating non-clustered index for FOREIGN KEY 'FK__Account__BranchI__0F975522'
CREATE INDEX [IX_FK__Account__BranchI__0F975522]
ON [dbo].[Accounts]
    ([BranchId]);
GO

-- Creating foreign key on [CustomerId] in table 'Accounts'
ALTER TABLE [dbo].[Accounts]
ADD CONSTRAINT [FK__Account__Custome__0EA330E9]
    FOREIGN KEY ([CustomerId])
    REFERENCES [dbo].[Customers]
        ([CustomerId])
    ON DELETE NO ACTION ON UPDATE NO ACTION;

-- Creating non-clustered index for FOREIGN KEY 'FK__Account__Custome__0EA330E9'
CREATE INDEX [IX_FK__Account__Custome__0EA330E9]
ON [dbo].[Accounts]
    ([CustomerId]);
GO

-- Creating foreign key on [CorporateId] in table 'BranchMasters'
ALTER TABLE [dbo].[BranchMasters]
ADD CONSTRAINT [FK__BranchMas__Corpo__060DEAE8]
    FOREIGN KEY ([CorporateId])
    REFERENCES [dbo].[CorporateMasters]
        ([CorporateId])
    ON DELETE NO ACTION ON UPDATE NO ACTION;

-- Creating non-clustered index for FOREIGN KEY 'FK__BranchMas__Corpo__060DEAE8'
CREATE INDEX [IX_FK__BranchMas__Corpo__060DEAE8]
ON [dbo].[BranchMasters]
    ([CorporateId]);
GO

-- Creating foreign key on [CustomerId] in table 'KYCs'
ALTER TABLE [dbo].[KYCs]
ADD CONSTRAINT [FK__KYC__CustomerId__1B0907CE]
    FOREIGN KEY ([CustomerId])
    REFERENCES [dbo].[Customers]
        ([CustomerId])
    ON DELETE NO ACTION ON UPDATE NO ACTION;

-- Creating non-clustered index for FOREIGN KEY 'FK__KYC__CustomerId__1B0907CE'
CREATE INDEX [IX_FK__KYC__CustomerId__1B0907CE]
ON [dbo].[KYCs]
    ([CustomerId]);
GO

-- Creating foreign key on [BranchId] in table 'Customers'
ALTER TABLE [dbo].[Customers]
ADD CONSTRAINT [FK__Customer__Branch__1FCDBCEB]
    FOREIGN KEY ([BranchId])
    REFERENCES [dbo].[BranchMasters]
        ([BranchId])
    ON DELETE NO ACTION ON UPDATE NO ACTION;

-- Creating non-clustered index for FOREIGN KEY 'FK__Customer__Branch__1FCDBCEB'
CREATE INDEX [IX_FK__Customer__Branch__1FCDBCEB]
ON [dbo].[Customers]
    ([BranchId]);
GO

-- Creating foreign key on [CorporateId] in table 'Customers'
ALTER TABLE [dbo].[Customers]
ADD CONSTRAINT [FK__Customer__Corpor__1ED998B2]
    FOREIGN KEY ([CorporateId])
    REFERENCES [dbo].[CorporateMasters]
        ([CorporateId])
    ON DELETE NO ACTION ON UPDATE NO ACTION;

-- Creating non-clustered index for FOREIGN KEY 'FK__Customer__Corpor__1ED998B2'
CREATE INDEX [IX_FK__Customer__Corpor__1ED998B2]
ON [dbo].[Customers]
    ([CorporateId]);
GO

-- Creating foreign key on [CorporateId] in table 'Accounts'
ALTER TABLE [dbo].[Accounts]
ADD CONSTRAINT [FK__Account__Corpora__21B6055D]
    FOREIGN KEY ([CorporateId])
    REFERENCES [dbo].[CorporateMasters]
        ([CorporateId])
    ON DELETE NO ACTION ON UPDATE NO ACTION;

-- Creating non-clustered index for FOREIGN KEY 'FK__Account__Corpora__21B6055D'
CREATE INDEX [IX_FK__Account__Corpora__21B6055D]
ON [dbo].[Accounts]
    ([CorporateId]);
GO

-- Creating foreign key on [AccountNumber] in table 'Transactions'
ALTER TABLE [dbo].[Transactions]
ADD CONSTRAINT [FK__Transacti__Accou__2E1BDC42]
    FOREIGN KEY ([AccountNumber])
    REFERENCES [dbo].[Accounts]
        ([AccountNumber])
    ON DELETE NO ACTION ON UPDATE NO ACTION;

-- Creating non-clustered index for FOREIGN KEY 'FK__Transacti__Accou__2E1BDC42'
CREATE INDEX [IX_FK__Transacti__Accou__2E1BDC42]
ON [dbo].[Transactions]
    ([AccountNumber]);
GO

-- Creating foreign key on [AccountNumber] in table 'KYCs'
ALTER TABLE [dbo].[KYCs]
ADD CONSTRAINT [FK__KYC__AccountNumb__30F848ED]
    FOREIGN KEY ([AccountNumber])
    REFERENCES [dbo].[Accounts]
        ([AccountNumber])
    ON DELETE NO ACTION ON UPDATE NO ACTION;

-- Creating non-clustered index for FOREIGN KEY 'FK__KYC__AccountNumb__30F848ED'
CREATE INDEX [IX_FK__KYC__AccountNumb__30F848ED]
ON [dbo].[KYCs]
    ([AccountNumber]);
GO

-- --------------------------------------------------
-- Script has ended
-- --------------------------------------------------