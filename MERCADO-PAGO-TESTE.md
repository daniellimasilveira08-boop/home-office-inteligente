# Mercado Pago — integração em modo de teste

## O que já está implementado
- Endpoint servidor para criar preferência do Checkout Pro.
- Valores dos produtos reconstruídos pelo servidor a partir de `server/data/products.json`.
- Redirecionamento para o Checkout Pro.
- Página de retorno `pagamento-retorno.html`.
- Consulta do pagamento no servidor usando o Access Token.
- Webhook `/api/payments/mercadopago/webhook`.
- Registro local do pedido após retorno do Mercado Pago.
- Tela administrativa `admin/pagamentos.html`.
- Nenhum Access Token no frontend.
- Nenhum número de cartão/CVV coletado pela Home Office Inteligente.

## Configurar
1. Entre em Mercado Pago Developers e crie/selecione uma aplicação.
2. Abra as credenciais de TESTE.
3. Copie `.env.example` para `.env`.
4. Coloque o Access Token de teste em:
   MP_ACCESS_TOKEN=SEU_ACCESS_TOKEN_DE_TESTE
5. Mantenha:
   MP_USE_SANDBOX=true
6. Para testar localmente:
   PUBLIC_BASE_URL=http://localhost:5500
7. Execute:
   npm install
   npm start
8. Abra:
   http://localhost:5500

## Webhook
Para Webhooks, a URL precisa estar acessível publicamente por HTTPS.
Depois de publicar o backend, ajuste:
PUBLIC_BASE_URL=https://seu-dominio.com

No painel Mercado Pago, configure a URL:
https://seu-dominio.com/api/payments/mercadopago/webhook

## Produção
Somente depois dos testes:
- use credenciais de produção;
- defina `MP_USE_SANDBOX=false`;
- defina `PUBLIC_BASE_URL` com HTTPS;
- configure Webhook;
- faça testes de aprovação, rejeição e pagamento pendente;
- implemente banco de dados transacional antes de receber volume real.

## Observação sobre frete/cupom
Nesta versão, os produtos são enviados ao Mercado Pago com os preços do catálogo do servidor. O desconto `HOME10` e o frete exibidos localmente ainda não são incorporados à preferência. Isso evita divergências inseguras no primeiro estágio. A próxima evolução deve transformar cupom e frete em valores calculados integralmente pelo backend.
