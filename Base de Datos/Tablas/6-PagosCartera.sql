USE [Cobros]
GO

/****** Object:  Table [dbo].[PagosCartera]    Script Date: 01/06/2026 08:44:01 a. m. ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[PagosCartera](
	[IdPago] [int] NOT NULL,
	[IdCartera] [int] NOT NULL,
	[FechaPago] [date] NOT NULL,
	[Monto] [money] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[IdPago] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[PagosCartera]  WITH CHECK ADD  CONSTRAINT [FK_PagosCartera_Cartera] FOREIGN KEY([IdCartera])
REFERENCES [dbo].[CarteraVencida] ([IdCartera])
GO

ALTER TABLE [dbo].[PagosCartera] CHECK CONSTRAINT [FK_PagosCartera_Cartera]
GO


