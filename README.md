# Tax Lab | Docker do motor RFB Regime Regular

**Objetivo:** construir o motor oficial a partir do commit fixado pela usuaria, gerar o SQLite no build e disponibilizar a API Java no Render, sem instalar programas no notebook.

Fonte do codigo: https://github.com/ReceitaFederal/calculadora-rtc-regime-regular/tree/f1eebd7ce3157423b1a6aaca7dc1d6c3395452c4

## Arquivos
- `Dockerfile`: baixa o codigo oficial no build, fixa o commit, gera o banco por Flyway, compila e executa com perfil `offline`.
- `render.yaml`: configuracao de servico Docker no plano Free.
- `.dockerignore`: exclui arquivos desnecessarios do contexto de build.

## Publicar sem instalacao local
1. No GitHub, crie **outro repositorio**, por exemplo `taxlab-rfb-regime-regular`, separado do `tax-lab` (site).
2. Extraia este ZIP e envie os arquivos `Dockerfile`, `render.yaml`, `.dockerignore` e `README.md` para a raiz do novo repositorio. Mantenha os nomes exatos.
3. No Render, escolha **New > Web Service**, conecte o repositorio novo, escolha **Language: Docker** e plano **Free**. Dockerfile Path: `./Dockerfile`.
4. Confirme a porta `10000`, inicie o deploy e acompanhe **Logs**. O build precisa baixar o codigo e dependencias Maven e pode levar varios minutos.
5. Se o deploy iniciar, teste `https://SEU-SERVICO.onrender.com/api/swagger-ui.html` e `https://SEU-SERVICO.onrender.com/api/calculadora/dados-abertos/situacoes-tributarias/cbs-ibs`.

## Limites e validacao
- **Nao foi executado nem validado em Render** neste ambiente. O commit historico pode ter diferencas em comandos, banco, JAR e rotas em relacao ao README atual. Se o build falhar, envie o trecho final dos Logs, sem segredos, para ajuste.
- Render Free tem memoria limitada e pode suspender o servico por inatividade. O SQLite incluido na imagem e somente leitura e nao persiste alteracoes.
- A API fica **publica** no plano web. Nao envie XMLs, dados de empresas, credenciais ou informacoes internas. Para uso real, incluir autenticacao, limites de requisicao, revisao de CORS e controles de seguranca.
- A pagina do GitHub Pages ainda **nao esta integrada** a este servico. Integracao exige validar o Swagger da versao implantada e criar um intermediario com controles de acesso. Nao expor a API diretamente para dados sensiveis.
- A versao do codigo fica fixada no `RFB_COMMIT`; as tabelas sao as geradas nesse commit e precisam de revisao de vigencia.
- Este pacote usa os comandos descritos no README oficial atual como base, nao confirma sua compatibilidade com o commit fixado.
