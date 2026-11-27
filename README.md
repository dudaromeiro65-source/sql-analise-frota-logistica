# Análise Operacional de Frota e Logística com SQL

Projeto prático desenvolvido para consolidar fundamentos de modelagem relacional e consulta de dados em **MySQL**, simulando o controle de viagens, custos de combustível e auditoria de entregas de uma operação logística.

## Contexto do Problema
Em operações de transporte, dados descentralizados dificultam a identificação rápida de rotas deficitárias e falhas de entrega. Este projeto estrutura uma base relacional para responder a perguntas reais da rotina operacional:
* Quais veículos estão ativos na operação?
* Quais rotas apresentaram atrasos ou cancelamentos?
* Onde estão concentrados os maiores custos de combustível?
* Como se comportam as entregas interestaduais de média distância?

## Estrutura do Repositório
* **`01_setup_mysql.sql`**: Criação do banco de dados (`utf8mb4`), definição da tabela `viagens_frota` com chave primária (`PRIMARY KEY`) e inserção dos registros operacionais.
* **`02_analise_mysql.sql`**: Conjunto de 6 consultas analíticas comentadas respondendo às perguntas de negócio.

## Habilidades Técnicas Aplicadas
* **DDL & DML:** `CREATE DATABASE`, `CREATE TABLE`, `PRIMARY KEY`, `INSERT INTO`.
* **Filtros e Operadores Lógicos:** `WHERE`, `IN`, `BETWEEN`, `AND`, `!=`, `LIKE` (com coringa `%`).
* **Tratamento e Ordenação:** `DISTINCT`, `ORDER BY` (`ASC` / `DESC`).
* **Paginação e Ranking:** `LIMIT` e `OFFSET`.

## Principais Resultados Extraídos
* **Gargalos de Entrega:** 30% das viagens registradas apresentaram status crítico (`Atrasada` ou `Cancelada`), concentradas em rotas dentro do Rio Grande do Sul.
* **Concentração de Custos:** As 3 viagens mais caras (destinos para SP, PR e SC) representam a maior fatia do gasto com combustível, exigindo acompanhamento dedicado de margem.

## Como Executar
1. Inicie o serviço **MySQL** no seu ambiente local (XAMPP, MySQL Workbench ou DBeaver).
2. Execute primeiro o script `01_setup_mysql.sql` para criar o banco `logistica_frota` e popular a tabela.
3. Em seguida, execute o script `02_analise_mysql.sql` para visualizar os resultados das análises.

## Próximos Passos (Evolução do Projeto)
* [ ] Adicionar tabela de `abastecimentos` com registro de preço por litro e quilometragem inicial/final para cálculo de média (km/L).
* [ ] Adicionar tabela de `manutencao_veiculos` para cruzamento de dados utilizando `JOIN` e agregações com `GROUP BY`.
