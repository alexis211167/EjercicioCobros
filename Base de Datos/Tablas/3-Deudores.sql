USE [Cobros]
GO

/****** Object:  Table [dbo].[Deudores]    Script Date: 01/06/2026 08:42:23 a. m. ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[Deudores](
	[IdDeudor] [int] NOT NULL,
	[RazonSocial] [varchar](100) NOT NULL,
	[Representante] [varchar](100) NOT NULL,
	[RFC] [char](13) NOT NULL,
	[Telefono1] [char](10) NOT NULL,
	[Telefono2] [char](10) NULL,
	[Telefono3] [char](10) NULL,
	[IdEstatus] [tinyint] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[IdDeudor] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[Deudores]  WITH CHECK ADD  CONSTRAINT [FK_Deudores_Estatus] FOREIGN KEY([IdEstatus])
REFERENCES [dbo].[EstatusDeudores] ([IdEstatus])
GO

ALTER TABLE [dbo].[Deudores] CHECK CONSTRAINT [FK_Deudores_Estatus]
GO


