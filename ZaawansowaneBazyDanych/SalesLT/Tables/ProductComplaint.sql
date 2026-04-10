CREATE TABLE [SalesLT].[ProductComplaint] (
    [ComplaintID]   INT            IDENTITY (1, 1) NOT NULL,
    [ProductID]     INT            NOT NULL,
    [SalesOrderID]  INT            NOT NULL,
    [ComplaintDate] DATETIME       DEFAULT (getdate()) NOT NULL,
    [Description]   NVARCHAR (500) NULL,
    [Status]        VARCHAR (20)   DEFAULT ('Open') NOT NULL,
    [Priority]      TINYINT        DEFAULT ((3)) NOT NULL,
    [IsResolved]    BIT            DEFAULT ((0)) NOT NULL,
    CONSTRAINT [PK_ProductComplaint] PRIMARY KEY CLUSTERED ([ComplaintID] ASC),
    CONSTRAINT [FK_Complaint_Order] FOREIGN KEY ([SalesOrderID]) REFERENCES [SalesLT].[SalesOrderHeader] ([SalesOrderID]),
    CONSTRAINT [FK_Complaint_Product] FOREIGN KEY ([ProductID]) REFERENCES [SalesLT].[Product] ([ProductID])
);


GO
CREATE NONCLUSTERED INDEX [IX_Complaint_Product_Covering]
    ON [SalesLT].[ProductComplaint]([ProductID] ASC)
    INCLUDE([ComplaintDate], [Status]);


GO
CREATE NONCLUSTERED INDEX [IX_Complaint_Open]
    ON [SalesLT].[ProductComplaint]([Priority] ASC, [ComplaintDate] ASC) WHERE ([IsResolved]=(0));

