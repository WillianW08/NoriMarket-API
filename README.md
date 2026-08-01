# NoriMarket API REST

API REST simples para controle de clientes, produtos e pedidos da Baozi Store.

## Informações do Projeto

- **Tecnologia**: Java 17 + Spring Boot 3.1.5
- **Banco de Dados**: H2 (em memória)
- **Framework**: Spring Data JPA
- **Padrão Arquitetural**: MVC

## Como Compilar e Executar

### Pré-requisitos

- Java 17 ou superior
- IntelliJ IDEA (ou qualquer IDE que suporte Maven)

### Passos para Executar

1. **Abra o projeto no IntelliJ IDEA**
   - Arquivo > Abrir > Selecione a pasta do projeto

2. **Maven Build**
   - No IntelliJ, vá para View > Tool Windows > Maven
   - Clique em "Reload All Maven Projects"
   - Clique em "clean" e depois "install"

3. **Execute a Aplicação**
   - Localize a classe `NoriMarketApplication.java`
   - Clique com botão direito > Run 'NoriMarketApplication'
   - Ou pressione `Shift + F10`

4. **Verifique se está rodando**
   - A aplicação estará disponível em `http://localhost:8080`
   - Console H2 em `http://localhost:8080/h2-console`

## Estrutura do Projeto

```text
src/
├── main/
│   ├── java/
│   │   └── com/baozi/
│   │       ├── NoriMarketApplication.java  (Classe Principal)
│   │       ├── controller/
│   │       │   ├── ClienteController.java
│   │       │   ├── ProdutoController.java
│   │       │   └── PedidoController.java
│   │       ├── model/
│   │       │   ├── Cliente.java
│   │       │   ├── Produto.java
│   │       │   └── Pedido.java
│   │       └── repository/
│   │           ├── ClienteRepository.java
│   │           ├── ProdutoRepository.java
│   │           └── PedidoRepository.java
│   └── resources/
│       ├── application.properties
│       └── data.sql
└── pom.xml
```

## Endpoints da API

### Clientes
- **POST** `/api/clientes` - Criar novo cliente
- **GET** `/api/clientes` - Listar todos os clientes
- **GET** `/api/clientes/{id}` - Obter cliente por ID
- **PUT** `/api/clientes/{id}` - Atualizar cliente (opcional)
- **DELETE** `/api/clientes/{id}` - Deletar cliente

### Produtos
- **POST** `/api/produtos` - Criar novo produto
- **GET** `/api/produtos` - Listar todos os produtos
- **GET** `/api/produtos/{id}` - Obter produto por ID
- **PUT** `/api/produtos/{id}` - Atualizar produto (opcional)
- **DELETE** `/api/produtos/{id}` - Deletar produto

### Pedidos
- **POST** `/api/pedidos` - Criar novo pedido
- **GET** `/api/pedidos` - Listar todos os pedidos
- **GET** `/api/pedidos/{id}` - Obter pedido por ID
- **PUT** `/api/pedidos/{id}` - Atualizar pedido (opcional)
- **DELETE** `/api/pedidos/{id}` - Deletar pedido

## Exemplos de Requisições no Postman

### 1. Criar Cliente
```
POST http://localhost:8080/api/clientes
Content-Type: application/json

{
  "nome": "WillianWeslei5133272",
  "clienteDesde": "2024-01-15"
}
```

### 2. Criar Produto
```
POST http://localhost:8080/api/produtos
Content-Type: application/json

    {
        "id": 2,
        "nome": "Lamen Tradicional",
        "preco": 18.90,
        "estoque": true
    }
```

### 3. Criar Pedido
```
POST http://localhost:8080/api/pedidos
Content-Type: application/json

{
  "clienteId": 1,
  "produtoId": 1,
  "quantidade": 5
}
```

### 4. Listar Clientes
```
GET http://localhost:8080/api/clientes
```

### 5. Obter Cliente por ID
```
GET http://localhost:8080/api/clientes/1
```

### 6. Deletar Cliente
```
DELETE http://localhost:8080/api/clientes/1
```

## Banco de Dados H2

O banco H2 está configurado para rodar em memória. Os dados persistem apenas enquanto a aplicação estiver rodando.

### Acessar Console H2

1. Acesse: `http://localhost:8080/h2-console`
2. JDBC URL: jdbc:h2:mem:testdb
3. User Name: sa
4. Password: (deixe em branco)

## Dados de Teste

Ao iniciar a aplicação, dados de teste são carregados automaticamente pelo arquivo `data.sql`:

- 3 Produtos de exemplo
- 3 Clientes de exemplo
- 3 Pedidos de exemplo

## Observações Importantes

1. As datas devem estar no formato ISO: `YYYY-MM-DD`
2. O campo `preco` deve ser um número decimal
3. O campo `estoque` é um booleano (`true/false`)
4. Os IDs são gerados automaticamente pelo banco de dados



