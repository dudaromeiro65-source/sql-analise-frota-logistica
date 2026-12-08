# Análise Operacional de Frota e Logística com SQL

Projeto prático desenvolvido para consolidar fundamentos de modelagem relacional, integridade de dados e consultas analíticas em **MySQL / MariaDB**, simulando o controle de viagens, auditoria de entregas, gestão de abastecimentos e cálculo de eficiência energética (**km/L**) de uma operação logística.

## Contexto do Problema
Em operações de transporte, planilhas isoladas dificultam o cruzamento entre rotas executadas e consumo real na bomba. Este projeto estrutura um banco relacional para responder a perguntas críticas da rotina operacional:
* Quais rotas apresentaram atrasos ou cancelamentos?
* Qual o rendimento real (**km/L**) e o custo exato de combustível por viagem e por modelo de veículo?
* Quais caminhões estão operando abaixo da meta mínima de rendimento?
* Existem viagens registradas sem nota de abastecimento lançada no sistema?

## Estrutura do Repositório
* **`01_setup_mysql.sql`**: Criação do banco de dados (`utf8mb4`), definição da tabela `viagens_frota` (`PRIMARY KEY`) e carga inicial das viagens.
* **`02_analise_mysql.sql`**: Conjunto de 6 consultas exploratórias focadas em auditoria de status de entrega, filtros de frota e ranking inicial de custos.
* **`03_setup_abastecimentos.sql`**: Criação da tabela relacional `abastecimentos` vinculada às viagens (`FOREIGN KEY` com `CONSTRAINT` de integridade referencial) e inserção dos registros de odômetro, litragem e preço por litro.
* **`04_analise_eficiencia.sql`**: Consultas relacionais cruzando viagens e abastecimentos para cálculo de média ponderada (`km/L`), custo real na bomba, alerta de baixo desempenho e auditoria de lançamentos pendentes.

## Habilidades Técnicas Aplicadas
* **Modelagem & Integridade (DDL / DML):** `CREATE DATABASE`, `CREATE TABLE`, `PRIMARY KEY`, `FOREIGN KEY`, `CONSTRAINT`, `NOT NULL`, `ALTER TABLE`, `INSERT INTO`.
* **Cruzamento de Tabelas (Joins):** `INNER JOIN` e `LEFT JOIN` (com filtro `IS NULL` para auditoria de registros órfãos).
* **Agregação & Métricas de Negócio:** `GROUP BY`, `HAVING`, `SUM`, `COUNT`, `ROUND` e expressões matemáticas entre colunas.
* **Filtros & Ordenação:** `WHERE`, `IN`, `BETWEEN`, `AND`, `!=`, `LIKE`, `DISTINCT`, `ORDER BY` (`ASC` / `DESC`), `LIMIT` e `OFFSET`.

## Principais Resultados Extraídos
* **Gargalos de Entrega:** 30% das viagens registradas apresentaram status crítico (`Atrasada` ou `Cancelada`), concentradas em rotas dentro do Rio Grande do Sul.
* **Rendimento por Categoria de Frota:** Veículos urbanos leves (*Mercedes-Benz Accelo* e *VW Delivery*) mantiveram média acima de **3,60 km/L**, enquanto carretas rodoviárias pesadas (*Scania R450* e *Volvo FH 540*) operaram na faixa de **2,94 a 3,08 km/L**.
* **Auditoria de Processo:** Identificação automática via `LEFT JOIN` de viagens sem cupom de abastecimento vinculado, evitando distorções no fechamento mensal de custos.

## Como Executar
1. Inicie o serviço **MySQL** no seu ambiente local (XAMPP, MySQL Workbench ou DBeaver).
2. Execute `01_setup_mysql.sql` para criar o banco `logistica_frota` e popular `viagens_frota`.
3. Execute `02_analise_mysql.sql` para rodar as análises operacionais de rotas.
4. Execute `03_setup_abastecimentos.sql` para criar e popular a tabela vinculada `abastecimentos`.
5. Execute `04_analise_eficiencia.sql` para visualizar os indicadores de rendimento (`km/L`), custo real e auditoria de abastecimentos.

## Evolução do Projeto
* [x] Estruturar banco inicial (`viagens_frota`) e consultas de auditoria de rotas e custos.
* [x] Adicionar tabela relacional `abastecimentos` com chave estrangeira (`FOREIGN KEY`), controle de odômetro (`km_inicial` / `km_final`) e preço por litro para cálculo real de `km/L`.
* [ ] Conectar a base tratada ao **Power Query / Excel** ou **Looker Studio** para construção de painel visual de indicadores (KPIs).
