# Login e Cadastro Funcionais

## Como funciona

Cadastro:
`cadastro.html` → POST `/api/auth/register`

Login:
`login.html` → POST `/api/auth/login`

Perfil:
`perfil.html` → GET/PATCH `/api/auth/me`

Logout:
POST `/api/auth/logout`

## Persistência atual

Usuários:
`backend/server/data/users.json`

Sessões:
`backend/server/data/sessions.json`

A senha NÃO é salva em texto puro.
O servidor usa `crypto.scrypt` + salt aleatório.

## Para testar localmente

1. Em `js/app-config.js`, use:
   `API_BASE_URL: "http://localhost:5500"`
2. Abra terminal na pasta `backend`.
3. Execute:
   `npm install`
   `npm start`
4. Sirva o frontend por um servidor local ou publique no GitHub Pages.
5. Crie um cadastro em `cadastro.html`.
6. Vá para `login.html` e use o mesmo e-mail e senha.

## Para GitHub Pages + Render

Frontend:
GitHub Pages

Backend:
Render

Configure `js/app-config.js` com a URL do Render.

No Render, configure:
`ALLOWED_ORIGINS=https://SEU-USUARIO.github.io`

## Segurança

- senha com hash scrypt + salt;
- token de sessão aleatório;
- somente o hash do token fica no servidor;
- sessão expira em 7 dias;
- bloqueio temporário após várias senhas erradas;
- rate limit de cadastro e login;
- mensagens de login não revelam se a senha está correta;
- nenhum segredo vai para o frontend.

Para uma operação comercial maior, migre usuários/sessões para PostgreSQL e prefira cookie HttpOnly com domínio próprio.
