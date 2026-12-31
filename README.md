# Caixa Pessoal

Caixa de entrada pessoal para links, documentos, ideias, prints e tarefas, organizados em colunas. Um arquivo só (`index.html`), publicado no GitHub Pages, com os dados no Supabase.

## O que tem

- Captura rápida: cole um link, um texto, um print (Ctrl+V) ou solte arquivos, e o app escolhe a coluna
- Vários links colados de uma vez viram um item cada; link repetido é avisado (e pulado na colagem em lote)
- Colunas personalizáveis: nome, ícone, cor, o que recebem automaticamente, ordenação (manual, recentes, antigos, A–Z) e visualização (cartões, lista compacta, grade)
- Coluna **A fazer** (coluna de tarefas): cada item tem um ✓ de feito, e o botão **Encaixar na agenda** manda o item para a fila "Para encaixar" da Agenda de estudos
- Checklist dentro dos itens (linhas `[ ]` na captura viram itens marcáveis)
- Texto dos prints e PDFs lido no próprio aparelho (Tesseract.js e PDF.js) e incluído na busca
- **Ideias paradas**: itens sem editar, mover ou abrir há mais de N dias aparecem numa faixa, no menu e, se configurado, num aviso no celular
- Lixeira de 30 dias, seleção múltipla (segure um card no celular, ou tecla S / Ctrl+clique no computador)
- Funciona com internet instável: o que não foi enviado fica guardado no aparelho e sai sozinho depois; sem conexão, mostra a última cópia (arquivos e prints só abrem com internet)
- Edições feitas em dois aparelhos se juntam campo a campo; se os dois mudarem o mesmo campo, vale a última gravação
- Itens sensíveis (borrados até tocar; é só visual, não guarde senhas), modo escuro "café torrado", atalhos de teclado (`?` mostra a lista)
- **Assinador** (menu): guarde suas assinaturas (foto com fundo removido no próprio aparelho) e assine ou preencha PDFs com assinatura, texto e carimbo de data e hora; exporta um PDF novo. As assinaturas ficam salvas junto com as colunas (tabela `caixa_colunas`, `tipo: "assinatura"`), sem SQL novo
- **Temas** (Configurações → Aparência, por aparelho): **Caixa** de papelão (3 tons), **Baú** pirata (4 cores e 4 metais), **Cofre** (6 esmaltes e 4 metais) e **Clássico** (o café de antes), todos com claro, escuro ou automático. Cada tema tem uma abertura animada, que aparece uma vez por sessão e pode ser pulada com um toque ou desligada. Ela é só visual: não pede senha nem protege os dados
- Nos temas, um clique no título da coluna abre só ela, na largura toda (computador); no celular, troca-se de coluna pelas abas (Baú), girando o segredo (Cofre) ou abrindo um divisor (Caixa)
- Ícone do app neutro (tampa e fecho), igual em todos os temas; o ícone da aba do navegador acompanha tema, cor e metal
- App instalável (PWA) e backup em JSON (colunas, itens, assinaturas e ajustes)

## Atualização de 31 de dezembro de 2026 (temas)

Só arquivos: publique `index.html`, `sw.js`, `manifest.json`, `README.md` e a pasta `icones/`. Não há SQL novo. O app passa a abrir no tema **Caixa**; para voltar ao visual anterior, escolha **Clássico** em Configurações → Aparência.

## Atualização de novembro de 2026 (v2)

Quem já usa a Caixa faz, uma vez:

1. **SQL Editor** do Supabase da Caixa: rode `supabase-caixa-v2.sql`. Ele cria a tabela dos aparelhos que recebem avisos e uma função auxiliar. Pode rodar de novo sem problema.
2. Publique os arquivos novos no GitHub (`index.html`, `sw.js`, `README.md`, `supabase-caixa-v2.sql` e a pasta `supabase/`).
3. Na primeira abertura, o app cria sozinho a coluna **A fazer** e liga o aviso de parada na coluna **Ideias**.

## Atualização de dezembro de 2026 (v4)

Rode `supabase-caixa-v4.sql` no **SQL Editor**, depois do v3: lixeira pelo relógio do servidor, permissões mais fechadas e limite de 50 MB por arquivo.

Cada gravação recebe um código novo (`rev`). É por ele que um aparelho percebe que outro mexeu no mesmo item ou coluna e junta as duas edições.

## Atualização de dezembro de 2026 (v3)

1. **SQL Editor** do Supabase da Caixa: rode `supabase-caixa-v3.sql` (permissões da função de avisos e data da última gravação).
2. Publique `index.html`, `sw.js`, `README.md`, `supabase-caixa-v3.sql` e a pasta `supabase/`.

As bibliotecas têm versão fixa e verificação de integridade (`LIBS` e `SRI`, na seção 3 do `index.html`). Ao trocar uma versão, troque também o código em `SRI`.

### Agenda de estudos

A URL e a publishable key da agenda já estão na seção 3 do `index.html` (`agendaUrl`, `agendaKey`). Em **Configurações → Agenda de estudos → Conectar agenda**, entre com o e-mail e a senha da agenda. Para a fila funcionar, a agenda precisa ter uma lista marcada como **Em andamento**.

### Avisos no celular (ideias paradas)

Configuração única, guiada pelo app em **Configurações → Ideias paradas → Configurar avisos**. O assistente gera as chaves e mostra cada valor com botão de copiar:

1. Rodar `supabase-caixa-v2.sql`, `supabase-caixa-v3.sql` e `supabase-caixa-v4.sql` (se ainda não rodou).
2. **Edge Functions → Secrets**: criar `VAPID_PUBLIC_KEY`, `VAPID_PRIVATE_KEY`, `VAPID_SUBJECT` e `CAIXA_CRON_SEGREDO`.
3. **Edge Functions → Deploy a new function → Via Editor**: nome `avisar-ideias-paradas`, conteúdo de `supabase/functions/avisar-ideias-paradas/index.ts`. Nos detalhes da função, desligar **Verify JWT**.
4. **SQL Editor**: rodar o SQL do agendador que o assistente mostra (todo dia às 9h de Brasília).
5. Colar a chave pública em `vapidPublica`, na seção 3 do `index.html`, e publicar.
6. No celular, com o app **instalado**: **Configurações → Ligar avisos neste aparelho → Mandar um aviso de teste**.

No iPhone, os avisos só funcionam com o app instalado pela tela de início (iOS 16.4 ou mais novo). A chave privada e o segredo ficam só no Supabase; nunca vão para o GitHub.

## Primeira instalação

1. Projeto novo no Supabase → **SQL Editor** → rode `supabase-caixa.sql`, depois `supabase-caixa-v2.sql`, `supabase-caixa-v3.sql` e `supabase-caixa-v4.sql`.
2. **Authentication → Users → Add user** (marque Auto Confirm) e desligue **Allow new users to sign up**.
3. Na seção 3 do `index.html`, preencha `supabaseUrl` (só `https://xxxx.supabase.co`) e `supabaseKey` (publishable key).
4. Publique no GitHub Pages (branch `main`, pasta raiz).

## Mapa do `index.html`

1 Estilos (1.1 base e Clássico, 1.2 temas) · 2 Estrutura · 3 Configuração · 4 Armazenamento (Claude, Supabase, navegador) · 5 Modelo e regras · 6 Telas · 7 Instalação · 8 Aparência (temas, tampa, motor das cenas) e atalhos · 9 Leitura de texto · 10 Agenda · 11 Avisos · 12 Assinador · 13 Inicialização

Os dados de cada item e coluna ficam em JSON (coluna `dados`) nas tabelas `caixa_itens` e `caixa_colunas`. Os ajustes que valem em todos os aparelhos (como os dias para "parada") ficam num documento `tipo: "meta"` em `caixa_colunas`.
