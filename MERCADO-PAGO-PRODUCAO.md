# Mercado Pago — produção

Esta versão está preparada para cobrança real via Checkout Pro.

## Configure no servidor
- PUBLIC_BASE_URL com HTTPS
- ALLOWED_ORIGINS com o domínio real
- MP_ACCESS_TOKEN com credencial de produção
- MP_WEBHOOK_SECRET com o segredo do Webhook

Webhook:
`https://seu-dominio.com/api/payments/mercadopago/webhook`

## Segurança implementada
- preço, cupom e frete recalculados no servidor;
- Access Token somente no backend;
- assinatura x-signature validada por HMAC-SHA256;
- status consultado diretamente na API do Mercado Pago;
- retorno do navegador não é usado sozinho como prova de pagamento;
- pedidos e pagamentos persistidos no servidor.

Antes de vender, teste aprovado, rejeitado, pendente, duplicidade de webhook, estoque e estorno. Para escala, migre JSON para PostgreSQL/MySQL.
