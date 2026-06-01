USE [Cobros]
GO

/****** Object:  Table [dbo].[CarteraVencida]    Script Date: 01/06/2026 08:43:00 a. m. ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[CarteraVencida](
	[IdCartera] [int] NOT NULL,
	[FechaAdquisicion] [date] NOT NULL,
	[IdDeudor] [int] NOT NULL,
	[MontoAdquisicion] [money] NOT NULL,
	[MontoDeudor] [money] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[IdCartera] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[CarteraVencida]  WITH CHECK ADD  CONSTRAINT [FK_CarteraVencida_Deudores] FOREIGN KEY([IdDeudor])
REFERENCES [dbo].[Deudores] ([IdDeudor])
GO

ALTER TABLE [dbo].[CarteraVencida] CHECK CONSTRAINT [FK_CarteraVencida_Deudores]
GO


