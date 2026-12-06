# Painel de Graduação · Agência NP

Página única que mostra o ranking de graduação: quem chega primeiro aos 80 mil diamantes ganha mais.

## Arquivos
- `index.html`: o site inteiro (logo, cores e fontes já estão dentro).
- `supabase.sql`: cria a tabela que a página lê.

## 1. Colocar no ar (GitHub Pages)
1. Crie um repositório (ex.: `painel-graduacao-np`) e envie o `index.html`.
2. Settings → Pages → Source: *Deploy from a branch* → `main` / `root` → Save.
3. Em ~1 minuto o site fica em `https://SEU-USUARIO.github.io/painel-graduacao-np/`.

Sem o Supabase configurado, a página mostra **dados de demonstração** (aparece "Dados de demonstração" no topo).

## 2. Ligar no Supabase
1. No Supabase: SQL Editor → cole o `supabase.sql` → Run.
2. Project Settings → API: copie a **Project URL** e a chave **anon public**.
3. No `index.html`, no bloco `CONFIG` do topo do script, preencha:
   ```js
   SUPABASE_URL: 'https://xxxx.supabase.co',
   SUPABASE_ANON_KEY: 'eyJ...',
   PERIODO_INICIO: '2026-12-01',   // início do período da graduação
   ```
   A chave anon é pública por natureza; a política do SQL só deixa **ler**.

## 3. Atualização diária
Uma vez por dia, adicione uma linha por criador na tabela `graduacao_diarios`:

| criador | data | diamantes |
|---|---|---|
| @fulana | 2026-12-05 | 63450 |

- `diamantes` = **total acumulado no período** até aquele dia (não o ganho do dia).
- Jeito fácil: monte uma planilha com essas 3 colunas, salve como CSV e use Table Editor → `graduacao_diarios` → Insert → *Import data from CSV*.
- Não apague os dias anteriores: é o histórico que mostra **em que dia** cada um bateu a meta e define a ordem de chegada.

## Regras usadas
- Posição = ordem do dia em que o criador passou de 80.000.
- Empate no mesmo dia: fica na frente quem tinha mais diamantes naquele dia.
- Faixas, valor da meta e sorteio ficam em `CONFIG` e `FAIXAS` no topo do script: dá para mudar sem mexer no resto.
