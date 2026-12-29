# RetailPro - Proyecto de Data Analytics

## Descripción
Proyecto académico desarrollado en Coderhouse para analizar
ventas, clientes, productos y categorías de TechStore.

El objetivo es transformar datos comerciales en información
útil para la toma de decisiones.

## Herramientas utilizadas
- SQL Server
- SQL Server Management Studio (SSMS)
- Power BI
- Power Query
- DAX

## Preguntas de negocio
- ¿Qué productos generan mayores ingresos?
- ¿Cómo evolucionan las ventas en el tiempo?
- ¿Cuáles son los productos más vendidos?
- ¿Cómo se distribuyen las ventas por región?

## Archivos SQL
- ventas_tech_db.sql: creación de tablas y carga de datos.
- m4_Consultas_negocio.sql: facturación mensual, ranking
  de productos y clientes recurrentes.
- m5_consultas_joins.sql: combinación de tablas mediante
  INNER JOIN, LEFT JOIN y UNION ALL.

## Cómo ejecutar los scripts
1. Abrir SQL Server Management Studio.
2. Conectarse a una instancia de SQL Server.
3. Ejecutar ventas_tech_db.sql para crear la base.
4. Ejecutar m4_Consultas_negocio.sql para obtener métricas.
5. Ejecutar m5_consultas_joins.sql para cruzar las tablas.

## Medidas desarrolladas en Power BI
- Total Ventas
- Ventas Online
- Ventas YTD
- Ventas LY
- % Crecimiento Anual

Estas medidas permiten analizar facturación,
ventas por canal y evolución temporal del negocio.

## Objetivo final
Construir un dashboard ejecutivo que permita
identificar oportunidades comerciales y mejorar
la toma de decisiones.
