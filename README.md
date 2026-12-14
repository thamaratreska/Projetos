# Tarsila Test Studio 1.1 - Online

Aplicacao privada de usuario unico. Execute somente testes autorizados e use dados ficticios. Nao publique dados corporativos em hospedagem externa sem aprovacao.

## Publicacao com Docker (Render ou servidor corporativo)
1. Extraia o ZIP e envie os arquivos para um repositorio Git privado.
2. No provedor, crie um Web Service Docker apontando para o repositorio (ou use o render.yaml como Blueprint).
3. Configure STUDIO_PASSWORD com senha aleatoria forte de pelo menos 16 caracteres. Usuario: admin.
4. Configure PUBLIC_ORIGIN com o endereco HTTPS exato fornecido pelo provedor, sem barra final. Configure DATA_DIR para o disco persistente montado (/var/data no Blueprint).
5. Publique e abra o endereco HTTPS. Nao use HTTP publico. O endpoint /healthz nao exige senha e nao retorna dados.
6. Configure a URL oficial do agente, seletores e perguntas; execute primeiro uma pergunta ficticia.

O navegador Chromium roda em modo headless. Agentes com login interativo nao sao suportados; use a versao local ou uma integracao autenticada aprovada. O servidor possui uma unica fila e conserva apenas a ultima execucao; capturas antigas permanecem no disco, devendo ser removidas conforme politica de retencao. A avaliacao e por trecho esperado, nao por IA semantica. O tempo inclui a espera de estabilizacao da resposta. A hospedagem e o funcionamento contra o agente real ainda nao foram testados. O plano com disco persistente pode ter custo. Para producao corporativa, use SSO, isolamento de rede, controle de egress e auditoria.
