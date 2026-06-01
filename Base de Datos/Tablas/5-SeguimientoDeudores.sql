USE [Cobros]
GO

/****** Object:  Table [dbo].[SeguimientoDeudores]    Script Date: 01/06/2026 08:43:35 a. m. ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[SeguimientoDeudores](
	[IdSeguimiento] [int] NOT NULL,
	[IdCobrador] [smallint] NOT NULL,
	[IdDeudor] [int] NOT NULL,
	[FechaLlamada] [datetime] NOT NULL,
	[Telefono] [char](10) NOT NULL,
	[Contesto] [bit] NOT NULL,
	[Notas] [varchar](200) NULL,
PRIMARY KEY CLUSTERED 
(
	[IdSeguimiento] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[SeguimientoDeudores]  WITH CHECK ADD  CONSTRAINT [FK_Seguimiento_Cobradores] FOREIGN KEY([IdCobrador])
REFERENCES [dbo].[Cobradores] ([IdCobrador])
GO

ALTER TABLE [dbo].[SeguimientoDeudores] CHECK CONSTRAINT [FK_Seguimiento_Cobradores]
GO

ALTER TABLE [dbo].[SeguimientoDeudores]  WITH CHECK ADD  CONSTRAINT [FK_Seguimiento_Deudores] FOREIGN KEY([IdDeudor])
REFERENCES [dbo].[Deudores] ([IdDeudor])
GO

ALTER TABLE [dbo].[SeguimientoDeudores] CHECK CONSTRAINT [FK_Seguimiento_Deudores]
GO


