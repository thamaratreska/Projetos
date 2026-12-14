# Copilot AI Test Studio 2.0 - Foundation

Base funcional de desenvolvimento para VS Code. Nao e uma versao enterprise completa nem esta hospedada.

## Windows / PowerShell
Instale Node.js 22.13+ (preferencialmente Node 22 LTS). Extraia o ZIP e abra a pasta copilot-enterprise no VS Code.

```powershell
Copy-Item .env.example .env
code .env
```

Altere ADMIN_EMAIL e ADMIN_PASSWORD para seu email e uma senha exclusiva de pelo menos 14 caracteres. Nao envie .env para Git. Em seguida:

```powershell
npm install
npx playwright install chromium
npm test
npm start
```

Abra http://localhost:3030 (use localhost, nao 127.0.0.1, para corresponder a PUBLIC_ORIGIN). Entre com o administrador configurado. A senha inicial so e aplicada quando ainda nao existe administrador no banco. Dados em data/studio.db. Para abrir o debug, use F5 com a configuracao Copilot AI Test Studio.

## Primeiros passos
1. Agentes: Tarsila ja cadastrada com URL autenticada SDK. Essa conexao permanece pendente, nao funciona apenas com a URL.
2. Para testar hoje, cadastre um agente Web Chat com URL HTTPS oficial copilotstudio.microsoft.com de um ambiente autorizado, sem login interativo, e ajuste os seletores de entrada/resposta. Nao desabilite autenticacao corporativa para testar.
3. Biblioteca: crie perguntas ou importe exemplo-testes.csv. Campo expected opcional; sem ele a resposta exige revisao.
4. Execucoes: escolha agente e confirme autorizacao. O worker envia perguntas em sessoes separadas, sequencialmente. Nao use agentes capazes de alterar sistemas reais.
5. Relatorios e Dashboard: consulte resultados reais e exporte CSV/JSON.
6. Usuarios: outro usuario solicita cadastro na tela de login; administrador aprova e define perfil.

## Docker (local)
Configure .env e execute `docker compose up --build`. A porta fica restrita ao computador local. Volume persistente studio_data. O build Docker nao foi validado nesta entrega.

## Publicacao privada
A aplicacao aceita configuracao HOST, PORT, DATA_DIR, PUBLIC_ORIGIN e COOKIE_SECURE. Para homologacao remota autorizada, utilize proxy HTTPS privado, armazenamento persistente e COOKIE_SECURE=true. Configure PUBLIC_ORIGIN com a origem HTTPS exata. Nao exponha publicamente esta fundacao; antes de producao, implemente Entra ID, isolamento de dados, seguranca de rede do worker e revise os demais itens em IMPLEMENTATION_STATUS.md.

## Evoluir com GitHub Copilot no VS Code
O arquivo .github/copilot-instructions.md contem a especificacao de continuidade. Abra o modo Agent e solicite: "Leia README.md, IMPLEMENTATION_STATUS.md e .github/copilot-instructions.md. Implemente a fase 1 (Entra ID + SDK) usando documentacao oficial e testes, preservando a base existente. Nao invente credenciais nem marque a integracao como conectada antes de validar." 

Documentacao Microsoft: https://learn.microsoft.com/pt-br/microsoft-copilot-studio/publication-integrate-web-or-native-app-m365-agents-sdk
