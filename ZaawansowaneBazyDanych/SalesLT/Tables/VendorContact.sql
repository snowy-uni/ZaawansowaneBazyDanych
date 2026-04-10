CREATE TABLE [SalesLT].[VendorContact] (
    [ContactID]  INT            IDENTITY (1, 1) NOT NULL,
    [VendorID]   INT            NOT NULL,
    [CustomerID] INT            NULL,
    [FirstName]  NVARCHAR (50)  NOT NULL,
    [LastName]   NVARCHAR (50)  NOT NULL,
    [Email]      NVARCHAR (100) NULL,
    [Phone]      NVARCHAR (25)  NULL,
    [IsPrimary]  BIT            DEFAULT ((0)) NOT NULL,
    CONSTRAINT [PK_VendorContact] PRIMARY KEY CLUSTERED ([ContactID] ASC),
    CONSTRAINT [FK_VContact_Customer] FOREIGN KEY ([CustomerID]) REFERENCES [SalesLT].[Customer] ([CustomerID]),
    CONSTRAINT [FK_VContact_Vendor] FOREIGN KEY ([VendorID]) REFERENCES [SalesLT].[Vendor] ([VendorID])
);

