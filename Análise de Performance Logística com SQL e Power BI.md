Análise de Performance Logística com SQL e Power BI | Projeto de Portfólio
Este projeto realiza uma análise completa da performance de entregas de uma operação de e-commerce, com o objetivo de identificar os principais fatores que geram atrasos e propor soluções baseadas em dados.

📊 Dashboard Interativo
O resultado final da análise foi consolidado em um dashboard interativo no Power BI, que permite a exploração dos dados e dos insights gerados.

➡️ Acessar o Dashboard Interativo no Power BI

(Observação: O acesso pode requerer login no Power BI. O dashboard foi publicado para visualização pública.)

📄 Fonte dos Dados
A base de dados utilizada neste projeto é o Dataset Público de E-commerce da Olist, uma coleção de dados reais e anonimizados de mais de 100.000 pedidos realizados no Brasil.

Origem: Kaggle - Brazilian E-Commerce Public Dataset by Olist

Estrutura: Os dados são relacionais e estão distribuídos em múltiplas tabelas (pedidos, clientes, itens, vendedores, etc.), simulando um ambiente de banco de dados corporativo real.

🛠️ Ferramentas Utilizadas
Banco de Dados: SQLite

Linguagem de Análise: SQL

Visualização de Dados: Microsoft Power BI

👨‍💻 Descrição do Processo em SQL
O arquivo analise_logistica.sql contém todo o código utilizado para o tratamento e a preparação dos dados (ETL). O processo foi estruturado com Common Table Expressions (CTEs) para garantir clareza e organização, e as seguintes etapas foram realizadas:

Integração de Dados:

Foram unidas 5 tabelas principais (orders, customers, order_items, sellers e products) utilizando LEFT JOIN para criar uma visão consolidada de cada pedido.

Limpeza e Filtragem:

A base foi filtrada para incluir apenas pedidos com o status 'delivered', pois são os únicos relevantes para a análise de tempo de entrega.

Criação de Novas Métricas (Feature Engineering):

Foram calculadas colunas essenciais para a análise de negócio, incluindo:

tempo_entrega_real_dias: O número de dias entre a data da compra e a data em que o cliente recebeu o produto.

diferenca_dias_entrega: A diferença em dias entre a entrega real e a data estimada, sendo um valor positivo sinônimo de atraso.

status_entrega: Uma coluna categórica ('Atrasado' ou 'No Prazo') criada com uma instrução CASE WHEN para facilitar a segmentação e a criação de visuais.

O resultado final do script SQL é uma tabela única (flat table), limpa, enriquecida e pronta para ser consumida por uma ferramenta de BI como o Power BI.