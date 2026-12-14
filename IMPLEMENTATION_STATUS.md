# Estado da implementacao - 2.0 Foundation

## Implementado nesta entrega
- Aplicacao web responsiva, imagem Tarsila, tema claro/escuro, menu por perfil.
- Login local, senha com scrypt, sessao em cookie HttpOnly/SameSite, solicitacao de acesso e aprovacao administrativa, quatro perfis validados na API.
- SQLite persistente, cadastro e edicao de agentes, casos de teste, projetos, suites, defeitos e versoes (registros basicos).
- Cadastro inicial Tarsila com endpoint SDK e status pendente.
- Importacao CSV, exportacao CSV/JSON, avaliacao por trecho esperado, dashboards basicos derivados de resultados, historico e auditoria basica.
- Motor Playwright sequencial para Web Chat autorizado sem login interativo, cancelamento e registro textual. Ambiente de producao bloqueado.
- Docker Compose e configuracao de debug do VS Code.

## Validacao realizada
- node --check server.js e public/app.js.
- npm test: teste de integracao local passou (login, cadastro inicial, caso persistido, SDK pendente, solicitacao de acesso, aprovacao, proibicao de escrita para viewer, proibicao de administracao para viewer).
- Nao foram executados testes E2E no navegador, Docker build, Playwright real ou conexao com Tarsila. Dependencias Playwright ainda precisam ser instaladas.

## Pendente (nao anunciado como implementado)
- Microsoft Entra ID e Microsoft 365 Agents SDK, Direct Line, REST, teste de conexao autenticado.
- React/NestJS/PostgreSQL/Prisma/Redis/BullMQ, isolamento por organizacao/projeto/agente, cofre de segredos e hardening de producao.
- Acesso atual em organizacao unica: todos os usuarios ativos podem ler todos os registros, inclusive resultados; exportacoes seguem este mesmo escopo. Nao usar com informacao confidencial ou em producao ate implementar isolamento.
- Suites sao cadastros basicos sem associacao executavel; playground dispara caso individual, nao e chat multi-turn; versoes, projetos e defeitos sao registros basicos.
- AI Judge semantico, gerador por IA, testador autonomo, quality gates, agendamento, notificacoes, custos, evidencias visuais, dashboards avancados, exportacao PDF/XLSX.
- Protecao de rede do worker ainda requer isolamento de infraestrutura e validacao de destinos WebSocket/DNS; o filtro HTTP atual nao constitui sandbox completo. Nao executar agentes com ferramentas que possam produzir efeitos reais.
- Recuperacao de senha, MFA, auditoria completa, rate limits completos, backups, testes de todos os perfis e revisao de seguranca.
- Nao hospedado; somente base para desenvolvimento e homologacao local.

## Decisao arquitetural
Node 22 + SQLite + HTML/CSS/JS para entregar uma base executavel com menos dependencias. O plano de evolucao para arquitetura enterprise original esta em .github/copilot-instructions.md.
