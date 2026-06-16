# Payment Service

Payment Service é um gateway de pagamentos responsável por intermediar a comunicação entre o e-commerce e a instituição financeira.
O serviço centraliza toda a lógica de pagamento, permitindo desacoplamento entre a aplicação principal e o banco.

## Funcionalidades

* Processamento de PIX
* Processamento de débito
* Processamento de crédito
* Controle de idempotência
* Atualização de status
* Integração com banco externo
* Callback para aplicações clientes

## Tecnologias

* Ruby on Rails 8
* PostgreSQL
* Active Job
* Faraday

## Fluxo PIX

1. Loja cria um pagamento.
2. Payment Service gera um código PIX.
3. Cliente realiza o pagamento no Bank Service.
4. Bank Service confirma a operação.
5. Payment Service atualiza o status.
6. Loja recebe notificação de pagamento aprovado.

## Fluxo Cartão

1. Loja envia os dados do cartão.
2. Payment Service valida a operação.
3. Bank Service executa a cobrança.
4. Status é atualizado.

## Env
```
BANK_API_URL=http://localhost:3002/api/v1

BANK_API_TOKEN=your-token

SHOP_API_URL=http://localhost:3000

SHOP_API_TOKEN=your-token

PAYMENT_API_TOKEN=your-token
```

## Executando o Projeto

```bash
bundle install
rails db:create
rails db:migrate
rails s -p 3001
```

## Melhorias Futuras

* Adicionar Docker e Docker Compose.
* Implementar expiração automática de pagamentos PIX.
* Implementar cancelamento de pagamentos.
* Criar fluxo de estorno (refund).
* Adicionar reprocessamento automático para falhas temporárias.
* Utilizar filas para processamento de callbacks.
* Implementar mensageria com RabbitMQ.
* Melhorar observabilidade e rastreamento entre serviços.
* Implementar testes de integração entre serviços.
* Melhorar segurança da comunicação entre microsserviços.