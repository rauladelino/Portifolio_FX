/************************************************************************
* SCRIPT DE TRATAMENTO DE DADOS PARA ANÁLISE DE PERFORMANCE LOGÍSTICA
* Objetivo: Criar uma tabela única com dados de pedidos,
* enriquecida com cálculos de tempo de entrega e status.
* Ferramenta: SQLite (DB Browser for SQLite)
* Autor: Raul Adelino
************************************************************************/

-- Utilizado a cláusula WITH para criar blocos temporários (CTEs).
-- Deixando a query muito mais organizada e fácil de ler.

-- CTE 1: BasePedidos
-- Objetivo: Unir as informações essenciais de pedidos e clientes.
WITH
BasePedidos AS (
	SELECT
		o.order_id,
		o.customer_id,
		c.customer_unique_id, -- ID único para identificar o mesmo cliente em compras diferentes
		c.customer_state, -- UF do cliente (destino da entrega)
		o.order_purchase_timestamp, -- Data e hora da compra
		o.order_delivered_customer_date, -- Data e hora da entrega real
		o.order_estimated_delivery_date -- Data e hora da entrega prometida
	FROM
		olist_orders_dataset AS o
	LEFT JOIN
		olist_customers_dataset AS c ON o.customer_id = c.customer_id
	WHERE
		o.order_status = 'delivered'
		AND o.order_delivered_customer_date IS NOT NULL
),

-- CTE 2: PedidosComItens
-- Objetivo: Acresentar a base de pedidos com dados dos itens, vendedores e produtos.

PedidosComItens AS (
	SELECT	
		bp.*, -- Seleciona todas as colunas da BasePedidos
		oi.seller_id,
		s.seller_state, -- UF do vendedor (origem da entrega)
		oi.product_id,
		p.product_category_name
	FROM	
		BasePedidos AS bp
	LEFT JOIN
		olist_order_items_dataset AS oi ON bp.order_id = oi.order_id
	LEFT JOIN
		olist_sellers_dataset AS s ON oi.seller_id = s.seller_id
	LEFT JOIN
		olist_products_dataset AS p ON oi.product_id = p.product_id
)

-- QUERY FINAL
-- Objetivo: Realizar os cálculos e criar as colunas para a análise.

SELECT 
	pci.*,

-- Calculando o tempo de entrega real em dias
	round(JULIANDAY(pci.order_delivered_customer_date) - JULIANDAY(pci.order_purchase_timestamp), 2) AS tempo_entrega_real_dias,
	
-- Calculando o etmpo de entrega prometido em dias.
-- O mesmo cálculo, mas usando a data estimada.
	round(JULIANDAY(pci.order_estimated_delivery_date) - JULIANDAY(pci.order_purchase_timestamp), 2) AS tempo_entrega_prometido_dias,
	
-- Identificar se houve atraso
-- Caso positivo = atraso, caso negativo = entrega adiantada.
	round(JULIANDAY(pci.order_delivered_customer_date) - JULIANDAY(pci.order_estimated_delivery_date), 2) AS diferenca_dias_entrega,

-- Criando coluna Status
-- Se a data real for posterior à estimada, o pedido está 'Atrasado'.
	CASE
		WHEN pci.order_delivered_customer_date > pci.order_estimated_delivery_date THEN 'Atrasado'
		ELSE 'No Prazo'
	END AS status_entrega
	
FROM
	PedidosComItens AS pci;
