# ESPECIFICAÇÃO DA API REST - NORIMARKET

## 1. ENTIDADES CRIADAS

### 1.1 Entidade: Cliente

**Descrição**: Representa um cliente da NoriMarket

**Campos**:
- `id` (Long) - Identificador único, gerado automaticamente
- `nome` (String) - Nome completo do cliente (obrigatório)
- `clienteDesde` (LocalDate) - Data de cadastro do cliente (obrigatório)

**Exemplo JSON**:
```json
{
  "id": 1,
  "nome": "WillianWeslei5133272",
  "clienteDesde": "2024-01-15"
}
```

---

### 1.2 Entidade: Produto

**Descrição**: Representa um produto vendido pela NoriMarket

**Campos**:
- `id` (Long) - Identificador único, gerado automaticamente
- `nome` (String) - Nome do produto (obrigatório)
- `preco` (BigDecimal) - Preço unitário do produto (obrigatório)
- `estoque` (Boolean) - Indica se o produto está disponível em estoque (obrigatório)

**Exemplo JSON**:
```json
{
  "id": 1,
  "nome": "Pão Chinês",
  "preco": 5.50,
  "estoque": true
}
```

---

### 1.3 Entidade: Pedido

**Descrição**: Representa um pedido realizado por um cliente

**Campos**:
- `id` (Long) - Identificador único, gerado automaticamente
- `clienteId` (Long) - ID do cliente que realizou o pedido (obrigatório)
- `produtoId` (Long) - ID do produto que foi pedido (obrigatório)
- `quantidade` (Integer) - Quantidade de unidades do produto pedido (obrigatório)

**Exemplo JSON**:
```json
{
  "id": 1,
  "clienteId": 1,
  "produtoId": 1,
  "quantidade": 5
}
```

---

## 2. ENDPOINTS IMPLEMENTADOS

### 2.1 ENDPOINTS DE CLIENTE

#### POST /api/clientes
**Descrição**: Criar um novo cliente

**Request Body**:
```json
{
  "nome": "WillianWeslei5133272",
  "clienteDesde": "2024-01-15"
}
```

**Response** (201 Created):
```json
{
  "id": 1,
  "nome": "WillianWeslei5133272",
  "clienteDesde": "2024-01-15"
}
```

---

#### POST /api/clientes/lote
**Descrição**: Criar múltiplos clientes de uma vez

**Request Body**:
```json
[
  {
    "nome": "WillianWeslei5133272",
    "clienteDesde": "2024-01-15"
  },
  {
    "nome": "JoaoSilva",
    "clienteDesde": "2023-08-12"
  },
  {
    "nome": "MariaOliveira",
    "clienteDesde": "2022-11-05"
  }
]
```

**Response** (201 Created):
```json
[
  {
    "id": 1,
    "nome": "WillianWeslei5133272",
    "clienteDesde": "2024-01-15"
  },
  {
    "id": 2,
    "nome": "JoaoSilva",
    "clienteDesde": "2023-08-12"
  },
  {
    "id": 3,
    "nome": "MariaOliveira",
    "clienteDesde": "2022-11-05"
  }
]
```

---

#### GET /api/clientes
**Descrição**: Listar todos os clientes

**Response** (200 OK):
```json
[
  {
    "id": 1,
    "nome": "WillianWeslei5133272",
    "clienteDesde": "2024-01-15"
  },
  {
    "id": 2,
    "nome": "Maria Santos",
    "clienteDesde": "2024-02-20"
  }
]
```

---

#### GET /api/clientes/{id}
**Descrição**: Obter um cliente específico pelo ID

**Parâmetros**:
- `id` (Path Parameter) - ID do cliente

**Response** (200 OK):
```json
{
  "id": 1,
  "nome": "WillianWeslei5133272",
  "clienteDesde": "2024-01-15"
}
```

**Response** (404 Not Found): Quando o cliente não existe

---

#### DELETE /api/clientes/{id}
**Descrição**: Deletar um cliente

**Parâmetros**:
- `id` (Path Parameter) - ID do cliente

**Response** (204 No Content): Sucesso

**Response** (404 Not Found): Quando o cliente não existe

---

#### PUT /api/clientes/{id} (Opcional)
**Descrição**: Atualizar dados de um cliente

**Request Body**:
```json
{
  "nome": "WillianWeslei5133272",
  "clienteDesde": "2024-01-15"
}
```

**Response** (200 OK):
```json
{
  "id": 1,
  "nome": "WillianWeslei5133272",
  "clienteDesde": "2024-01-15"
}
```

---

### 2.2 ENDPOINTS DE PRODUTO

#### POST /api/produtos
**Descrição**: Criar um novo produto

**Request Body**:
```json
{
  "nome": "Pão Chinês",
  "preco": 5.50,
  "estoque": true
}
```

**Response** (201 Created):
```json
{
  "id": 1,
  "nome": "Pão Chinês",
  "preco": 5.50,
  "estoque": true
}
```

---

#### GET /api/produtos
**Descrição**: Listar todos os produtos

**Response** (200 OK):
```json
[
  {
    "id": 1,
    "nome": "Pão Chinês",
    "preco": 5.50,
    "estoque": true
  },
  {
    "id": 2,
    "nome": "Pão de Vegetais",
    "preco": 4.50,
    "estoque": true
  }
]
```

---

#### GET /api/produtos/{id}
**Descrição**: Obter um produto específico pelo ID

**Parâmetros**:
- `id` (Path Parameter) - ID do produto

**Response** (200 OK):
```json
{
  "id": 1,
  "nome": "Pão Chinês",
  "preco": 5.50,
  "estoque": true
}
```

**Response** (404 Not Found): Quando o produto não existe

---

#### DELETE /api/produtos/{id}
**Descrição**: Deletar um produto

**Parâmetros**:
- `id` (Path Parameter) - ID do produto

**Response** (204 No Content): Sucesso

**Response** (404 Not Found): Quando o produto não existe

---

#### PUT /api/produtos/{id} (Opcional)
**Descrição**: Atualizar dados de um produto

**Request Body**:
```json
{
  "nome": "Pão Chinês Premium",
  "preco": 6.50,
  "estoque": true
}
```

**Response** (200 OK):
```json
{
  "id": 1,
  "nome": "Pão Chinês Premium",
  "preco": 6.50,
  "estoque": true
}
```

---

### 2.3 ENDPOINTS DE PEDIDO

#### POST /api/pedidos
**Descrição**: Criar um novo pedido

**Request Body**:
```json
{
  "clienteId": 1,
  "produtoId": 1,
  "quantidade": 5
}
```

**Response** (201 Created):
```json
{
  "id": 1,
  "clienteId": 1,
  "produtoId": 1,
  "quantidade": 5
}
```

---

#### GET /api/pedidos
**Descrição**: Listar todos os pedidos

**Response** (200 OK):
```json
[
  {
    "id": 1,
    "clienteId": 1,
    "produtoId": 1,
    "quantidade": 5
  },
  {
    "id": 2,
    "clienteId": 2,
    "produtoId": 2,
    "quantidade": 3
  }
]
```

---

#### GET /api/pedidos/{id}
**Descrição**: Obter um pedido específico pelo ID

**Parâmetros**:
- `id` (Path Parameter) - ID do pedido

**Response** (200 OK):
```json
{
  "id": 1,
  "clienteId": 1,
  "produtoId": 1,
  "quantidade": 5
}
```

**Response** (404 Not Found): Quando o pedido não existe

---

#### DELETE /api/pedidos/{id}
**Descrição**: Deletar um pedido

**Parâmetros**:
- `id` (Path Parameter) - ID do pedido

**Response** (204 No Content): Sucesso

**Response** (404 Not Found): Quando o pedido não existe

---

#### PUT /api/pedidos/{id} (Opcional)
**Descrição**: Atualizar dados de um pedido

**Request Body**:
```json
{
  "clienteId": 1,
  "produtoId": 1,
  "quantidade": 10
}
```

**Response** (200 OK):
```json
{
  "id": 1,
  "clienteId": 1,
  "produtoId": 1,
  "quantidade": 10
}
```

---

## 3. CÓDIGOS DE RESPOSTA HTTP

| Código | Significado | Quando Ocorre |
|--------|-------------|---------------|
| 200 | OK | Requisição bem-sucedida (GET, PUT) |
| 201 | Created | Recurso criado com sucesso (POST) |
| 204 | No Content | Exclusão bem-sucedida (DELETE) |
| 404 | Not Found | Recurso não encontrado |
| 500 | Internal Server Error | Erro no servidor |

---

## 4. PADRÃO REST UTILIZADO

A API segue os princípios REST:

- **Recursos**: Clientes, Produtos e Pedidos
- **Métodos HTTP**: GET, POST, PUT, DELETE
- **URIs**: Representam recursos (`/api/clientes`, `/api/produtos`, `/api/pedidos`)
- **Operações CRUD**: Criação, Leitura, Atualização e Exclusão
- **Formato**: JSON
- **Stateless**: Cada requisição contém todas as informações necessárias
