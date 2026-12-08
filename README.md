# React + TypeScript + Vite

This template provides a minimal setup to get React working in Vite with HMR and some ESLint rules.

Currently, two official plugins are available:

- [@vitejs/plugin-react](https://github.com/vitejs/vite-plugin-react/blob/main/packages/plugin-react) uses [Oxc](https://oxc.rs)
- [@vitejs/plugin-react-swc](https://github.com/vitejs/vite-plugin-react/blob/main/packages/plugin-react-swc) uses [SWC](https://swc.rs/)

## React Compiler

The React Compiler is not enabled on this template because of its impact on dev & build performances. To add it, see [this documentation](https://react.dev/learn/react-compiler/installation).

## Expanding the ESLint configuration

If you are developing a production application, we recommend updating the configuration to enable type-aware lint rules:

```js
export default defineConfig([
  globalIgnores(['dist']),
  {
    files: ['**/*.{ts,tsx}'],
    extends: [
      // Other configs...

      // Remove tseslint.configs.recommended and replace with this
      tseslint.configs.recommendedTypeChecked,
      // Alternatively, use this for stricter rules
      tseslint.configs.strictTypeChecked,
      // Optionally, add this for stylistic rules
      tseslint.configs.stylisticTypeChecked,

      // Other configs...
    ],
    languageOptions: {
      parserOptions: {
        project: ['./tsconfig.node.json', './tsconfig.app.json'],
        tsconfigRootDir: import.meta.dirname,
      },
      // other options...
    },
  },
])

```

You can also install [eslint-plugin-react-x](https://npmx.dev/package/eslint-plugin-react-x) and [eslint-plugin-react-dom](https://npmx.dev/package/eslint-plugin-react-dom) for React-specific lint rules:

```js
// eslint.config.js
import reactX from 'eslint-plugin-react-x'
import reactDom from 'eslint-plugin-react-dom'

export default defineConfig([
  globalIgnores(['dist']),
  {
    files: ['**/*.{ts,tsx}'],
    extends: [
      // Other configs...
      // Enable lint rules for React
      reactX.configs['recommended-typescript'],
      // Enable lint rules for React DOM
      reactDom.configs.recommended,
    ],
    languageOptions: {
      parserOptions: {
        project: ['./tsconfig.node.json', './tsconfig.app.json'],
        tsconfigRootDir: import.meta.dirname,
      },
      // other options...
    },
  },
])

```

## Rodando localmente

```bash
npm install
cp .env.example .env.local   # ajuste as URLs se necessário
npm run dev
```

O `npm run dev` usa um proxy do Vite (`/api/carrinho` → serviço de Carrinho,
`/api/pedidos` → serviço de Pedidos), então não é preciso configurar CORS nos backends em desenvolvimento.

## Telas

| Rota | Descrição |
|---|---|
| `/` | Cardápio; o botão `+` adiciona o produto ao carrinho do backend |
| `/carrinho` | Itens, alteração de quantidade, remover item, esvaziar e subtotal |
| `/checkout` | Forma de pagamento (Pix ou cartão) e finalização do pedido |
| `/pedido/:id` | Status do pedido (pago, pendente, recusado) |

Todas as chamadas exigem o JWT do serviço de Identidade. Enquanto não houver tela de login integrada,
as telas pedem para colar o token (guardado em `localStorage`, chave `checkout-token`).

## Testando sem os outros serviços

`npm run mock` sobe um Carrinho falso (porta 8080) e um Pedidos falso (porta 8008) que aceitam qualquer token
(menos `expirado`, que devolve 401). Cartões de teste: final `0002` = recusado, final `0503` = pagamento
indisponível (pedido fica pendente). Qualquer outro número é aprovado, assim como o Pix.

## Docker

```bash
# frontend apontando para Carrinho (8080) e Pedidos (8008) rodando na sua máquina
docker compose up --build

# frontend + servidor falso, sem precisar dos backends
docker compose -f docker-compose.yml -f docker-compose.mock.yml up --build
```

Acesse http://localhost:3000. O container usa nginx: serve o site (com fallback para as rotas do React)
e repassa `/api/carrinho` e `/api/pedidos` para os serviços definidos em `CARRINHO_URL` e `PEDIDOS_URL`
(veja `.env.example`), o mesmo papel do proxy do Vite em desenvolvimento.
