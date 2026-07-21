## 📊 Dashboard Preview

### Home Dashboard

![Home Dashboard](Images/dashboard-home.png)

### Phone Analysis

![Phone Analysis](Images/dashboard-phone.png)

### Data Model

![Star Schema](Images/star-schema.png)\

# 📊 Call Center Analytics



Projeto de Business Intelligence desenvolvido para simular a operação de um Serviço de Atendimento ao Cliente (SAC), utilizando SQL Server para construção do banco de dados e Power BI para criação dos dashboards analíticos.



Todo o projeto foi desenvolvido do zero, incluindo a modelagem dimensional, geração da base de dados, criação das medidas DAX e construção dos indicadores operacionais.



\---



\# 📌 Objetivos



Este projeto foi desenvolvido para demonstrar um fluxo completo de Business Intelligence, contemplando:



\- Construção do banco de dados

\- Modelagem Star Schema

\- Criação das dimensões

\- Construção da tabela fato

\- Desenvolvimento do dashboard

\- Criação de indicadores de desempenho (KPIs)



\---



\# 🛠 Tecnologias



\- SQL Server

\- Power BI

\- Power Query

\- DAX

\- Modelagem Dimensional

\- Data Warehouse



\---



\# 🏛 Arquitetura da Solução



```

SQL Server

&#x20;     │

&#x20;     ▼

Modelagem Dimensional

&#x20;     │

&#x20;     ▼

Power Query

&#x20;     │

&#x20;     ▼

Medidas DAX

&#x20;     │

&#x20;     ▼

Dashboard Power BI

```



\---



\# ⭐ Modelagem Dimensional



O projeto foi estruturado utilizando uma arquitetura \*\*Star Schema\*\*, composta por uma tabela fato e três dimensões.



\### Estrutura do modelo



!\[Star Schema](Images/star-schema.png)



\---



\# 📊 Dashboard Geral



!\[Dashboard Geral](Images/dashboard-home.png)



\---



\# ☎️ Dashboard Atendimento Telefônico



!\[Dashboard Telefone](Images/dashboard-phone.png)



\---



\# 📈 Indicadores Monitorados



\### Atendimento



\- Total de atendimentos

\- Média diária

\- Tempo médio do primeiro contato

\- Tempo médio de atendimento (TMA)

\- Percentual dentro do SLA



\### Operação



\- Tickets resolvidos

\- Reclamações

\- Motivos de contato

\- Detratores

\- Avaliação dos clientes



\### Atendimento Telefônico



\- Reclamações por canal

\- Estouro de SLA

\- Detratores por equipe

\- Detratores por patrimônio

\- Detratores por prioridade



\---



\# 🗂 Estrutura do Projeto



```text

call-center-analytics/



├── Dashboard/

├── Images/

├── SQL/

│   ├── Database/

│   ├── Dimensions/

│   ├── Fact/

│   ├── Inserts/

│   └── Queries/

│

├── README.md

├── LICENSE

└── .gitignore

```



\---



\# 🚀 Como executar



1\. Execute os scripts SQL na ordem apresentada.

2\. Popule o banco de dados.

3\. Abra o arquivo `.pbix`.

4\. Atualize as conexões do Power BI.



\---



\# 👨‍💻 Autor



Lucas Mascarenhas



LinkedIn \*(vamos adicionar depois)\*



GitHub: github.com/LucasMascarenhas8

