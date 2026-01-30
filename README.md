# 🛒 Projeto Lógico de Banco de Dados – E-commerce (MySQL)

## 📌 Sobre o Projeto
Este projeto tem como objetivo a construção do **primeiro projeto lógico de banco de dados**, utilizando o **MySQL**, aplicado a um cenário de **e-commerce**.  

A proposta é transformar os requisitos do negócio em uma **estrutura lógica coerente**, aplicando conceitos de **modelagem relacional**, **normalização**, **chaves primárias e estrangeiras** e **integridade referencial**.

Projeto desenvolvido como parte de um **desafio técnico**, estando **totalmente funcional**.

---

## 🧩 Cenário de Negócio
O banco de dados foi modelado para representar um e-commerce onde:

- Clientes realizam pedidos
- Cada pedido pertence a um cliente
- Produtos pertencem a categorias
- Um pedido pode conter vários produtos
- Um produto pode estar presente em vários pedidos

---

## 🗄️ Estrutura do Banco de Dados
O banco `ecommerce` é composto pelas seguintes tabelas:

- **cliente** – informações dos clientes
- **categoria** – categorias dos produtos
- **produto** – produtos disponíveis no e-commerce
- **pedido** – pedidos realizados pelos clientes
- **item_pedido** – relação entre pedidos e produtos

Os relacionamentos são feitos por meio de **chaves estrangeiras**, garantindo a integridade dos dados.

---

## 🛠️ Tecnologias Utilizadas
- **MySQL 8+**
- SQL (DDL e DML)

---

## ▶️ Como Executar o Projeto
1. Abra o **MySQL Workbench** ou outro cliente MySQL de sua preferência  
2. Crie uma nova conexão com o banco de dados  
3. Execute o arquivo:

```sql
database.sql
```

4. O banco de dados ecommerce será criado automaticamente
5. As tabelas serão geradas conforme a modelagem proposta
6. O script insere dados de teste para facilitar a validação
7. Ao final, uma consulta SQL é executada para comprovar o correto funcionamento do banco

---

## ✅ Consulta de Validação

O projeto inclui uma consulta que retorna informações consolidadas do e-commerce, como:

- Nome do cliente
- Pedido realizado
- Produto adquirido
- Quantidade comprada

Essa consulta comprova que os relacionamentos entre cliente, pedido, produto e item_pedido estão funcionando corretamente.

---

## 🎯 Objetivo do Desafio 

- Construir o primeiro projeto lógico de banco de dados
- Utilizar chaves primárias e estrangeiras
- Garantir a integridade dos dados
- Representar um cenário real de e-commerce
- Desenvolver um projeto funcional em MySQL

---

## 📁 Estrutura do Repositório

📦 projeto-logico-banco-dados-ecommerce
 ┣ 📄 README.md
 ┗ 📄 database.sql

---

## ✨ Considerações Finais

Este projeto foi desenvolvido com foco em organização, clareza e boas práticas de modelagem de banco de dados.

Ele serve como base para estudos futuros, podendo ser expandido com novas funcionalidades, como:

- controle de estoque
- status do pedido
- formas de pagamento
- cadastro de endereços

---

## 👩‍💻 Autora

Feito com 💛 por Bruna Guimarães

---

## 🌟 Apoie o projeto

Se você gostou, não esqueça de deixar um ⭐ no repositório! Isso ajuda muito o projeto a crescer e me incentiva a continuar criando. 🙌
