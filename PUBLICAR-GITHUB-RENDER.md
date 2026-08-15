# PUBLICAR — GITHUB PAGES + RENDER

## Arquitetura
Frontend: GitHub Pages
Backend: Render
Mercado Pago e segredos: somente no backend.

## 1. GitHub Pages
Crie o repositório `home-office-inteligente`, envie os arquivos e em Settings > Pages selecione `Deploy from a branch`, branch `main`, pasta `/ (root)`.

URL esperada:
`https://SEU-USUARIO.github.io/home-office-inteligente/`

## 2. Render
No Render escolha New > Blueprint e selecione o mesmo repositório. O `render.yaml` usa a pasta `backend`.

Configure no Render:
- NODE_ENV=production
- PUBLIC_BASE_URL=https://SEU-BACKEND.onrender.com
- FRONTEND_BASE_URL=https://SEU-USUARIO.github.io/home-office-inteligente
- ALLOWED_ORIGINS=https://SEU-USUARIO.github.io
- MP_ACCESS_TOKEN=...
- MP_WEBHOOK_SECRET=...

Nunca salve esses secrets no GitHub.

## 3. Atualize o frontend
Edite `js/app-config.js` e coloque a URL real do Render e do GitHub Pages.

## 4. Mercado Pago
Webhook:
`https://SEU-BACKEND.onrender.com/api/payments/mercadopago/webhook`

Teste primeiro com credenciais de teste. Só depois use produção.

## 5. Testes
- `https://SEU-BACKEND.onrender.com/health`
- carrinho
- checkout
- preferência Mercado Pago
- retorno ao GitHub Pages
- webhook
- aprovado / pendente / recusado
