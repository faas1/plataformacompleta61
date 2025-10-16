# 🎯 GUIA DEFINITIVO - EXPORTAR E IMPORTAR SEM GASTAR CRÉDITOS

## ⚠️ REGRA DE OURO: NUNCA USE O AGENT!

**O Agent consome 1000-2000 créditos.** Faça tudo manualmente seguindo este guia.

---

## 📤 PARTE 1: EXPORTAR (0 Créditos)

### Passo 1: Salvar Credenciais (Opcional - apenas se configuradas)

**⚠️ FAÇA VOCÊ MESMO - NÃO use o Agent!**

Se você configurou estas integrações, salve as credenciais em um arquivo local:

1. **Pluggy (Faturamento)**
   - Acesse: `https://seu-repl.replit.dev/faturamento`
   - Clique em **Configurações**
   - Copie: `Client ID` e `Client Secret`
   - Salve em arquivo local: `pluggy-credentials.txt`

2. **Supabase (Workspace)**
   - Acesse: `https://seu-repl.replit.dev/configuracoes`
   - Copie: `Supabase URL` e `Anon Key`
   - Salve em arquivo local: `supabase-credentials.txt`

3. **Google Calendar** (opcional)
   - Acesse: `https://seu-repl.replit.dev/configuracoes`
   - Copie as credenciais OAuth
   - Salve em arquivo local: `google-credentials.txt`

4. **N8N Webhook** (opcional)
   - Acesse: `https://seu-repl.replit.dev/faturamento/anexos`
   - Copie a Webhook URL
   - Salve em arquivo local: `n8n-webhook.txt`

### Passo 2: Backup do Banco de Dados (SE TIVER DADOS)

**Execute no Shell do Replit:**

```bash
# Fazer backup do PostgreSQL
pg_dump $DATABASE_URL > backup_postgres.sql

# Verificar se o backup foi criado
ls -lh backup_postgres.sql
```

**Depois baixe o arquivo:**
1. Clique em `backup_postgres.sql` no painel de arquivos
2. Clique nos 3 pontos (...)
3. Selecione "Download"

### Passo 3: Backup do Estado das Automações (SE USA AUTOMAÇÕES)

```bash
# Ver o conteúdo do arquivo
cat data/automation-state.json

# Copiar e salvar em arquivo local: automation-state-backup.json
```

### Passo 4: Exportar Código

**OPÇÃO A - GitHub (MELHOR):**
```bash
git add .
git commit -m "backup completo - pronto para exportação"
git push origin main
```

**OPÇÃO B - Download ZIP:**
1. Clique nos 3 pontos (...) no canto superior direito do Replit
2. Selecione "Download as zip"
3. Salve o arquivo localmente

### ✅ Exportação Completa! **0 créditos gastos**

---

## 📥 PARTE 2: IMPORTAR (0 Créditos)

### Passo 1: Importar do GitHub (SEM USAR O AGENT!)

1. Acesse: https://replit.com/import
2. Cole a URL do seu repositório GitHub
3. **⚠️ MUITO IMPORTANTE:** Quando aparecer a opção **"Let Agent set this up"**:
   - ❌ **NÃO CLIQUE!**
   - ✅ Clique em **"Skip"** ou **"Import without setup"**

### Passo 2: Criar Banco PostgreSQL (PELA UI, NÃO PELO AGENT!)

1. Abra o menu: **Tools → Database**
2. Clique em: **"Create PostgreSQL Database"**
3. Aguarde a criação (30-60 segundos)
4. DATABASE_URL será criado automaticamente

### Passo 3: Executar 3 Comandos no Shell

**Abra o Shell e execute:**

```bash
# 1. Instalar dependências (2-3 minutos)
npm install

# 2. Criar tabelas do banco (10 segundos)
npm run db:push

# 3. Iniciar servidor (5 segundos)
npm run dev
```

**Aguarde aparecer:** `serving on port 5000`

### Passo 4: Restaurar Banco de Dados (SE FEZ BACKUP)

**APENAS se você fez backup na exportação:**

```bash
# Upload do arquivo backup_postgres.sql via UI
# Depois execute:
psql $DATABASE_URL < backup_postgres.sql
```

### Passo 5: Configurar Credenciais (PELA INTERFACE WEB)

**⚠️ Configure pela aplicação, NÃO use Replit Secrets!**

1. **Abra a aplicação:** `https://seu-novo-repl.replit.dev`

2. **Pluggy (se necessário):**
   - Vá em: `/faturamento` → Configurações
   - Cole: Client ID e Client Secret (do arquivo que salvou)

3. **Supabase (se necessário):**
   - Vá em: `/configuracoes`
   - Cole: URL e Anon Key (do arquivo que salvou)

4. **Google Calendar (opcional):**
   - Vá em: `/configuracoes`
   - Configure OAuth com as credenciais salvas

5. **N8N Webhook (opcional):**
   - Vá em: `/faturamento/anexos`
   - Configure a Webhook URL

### ✅ Importação Completa! **0 créditos gastos**

---

## 🎯 CHECKLIST RÁPIDO

### ✅ Para Exportar:
- [ ] Salvar credenciais em arquivos locais
- [ ] Fazer backup do banco (se tem dados): `pg_dump $DATABASE_URL > backup.sql`
- [ ] Fazer backup de automações (se usa): copiar `data/automation-state.json`
- [ ] Push para GitHub: `git push` OU Download ZIP

### ✅ Para Importar:
- [ ] Importar do GitHub **SEM usar Agent** (Skip!)
- [ ] Criar PostgreSQL via UI (Tools → Database)
- [ ] Executar: `npm install` → `npm run db:push` → `npm run dev`
- [ ] Restaurar banco (se fez backup): `psql $DATABASE_URL < backup.sql`
- [ ] Configurar credenciais pela interface web

---

## 💰 ECONOMIA DE CRÉDITOS

### ❌ ANTES (1500-2000 créditos):
1. Importar do GitHub
2. **Clicar em "Let Agent set this up"** ← AQUI GASTA TODO O CRÉDITO!
3. Agent instala dependências
4. Agent configura banco
5. Agent configura workflow
6. **💸 Total: 1500-2000 créditos**

### ✅ AGORA (0 créditos):
1. Importar do GitHub
2. **PULAR o Agent** (Skip/Import without setup)
3. Criar banco manualmente (UI)
4. Executar 3 comandos no Shell
5. **🎉 Total: 0 créditos!**

---

## ⏱️ TEMPO ESTIMADO

- **Exportação:** 5-10 minutos
- **Importação:** 5-8 minutos
- **Total:** 10-18 minutos

**Créditos gastos:** 0 ✨

---

## 🚨 ERROS COMUNS

### Erro: "DATABASE_URL not found"
**Solução:** Você esqueceu de criar o banco PostgreSQL
```bash
# Criar via UI: Tools → Database → Create PostgreSQL Database
```

### Erro: "Let Agent set this up" consome créditos
**Solução:** SEMPRE clique em "Skip" ou "Import without setup"

### Erro: Credenciais não funcionam
**Solução:** Configure pela interface web da aplicação, não pelos Replit Secrets

### Erro: npm install falha
**Solução:** Execute novamente, é comum falhar na primeira vez
```bash
npm install --force
```

---

## 📝 NOTAS IMPORTANTES

1. **O Agent é OPCIONAL** - Você não precisa dele!
2. **Banco manual é RÁPIDO** - Leva 30 segundos criar via UI
3. **Credenciais pela UI** - Mais seguro e confiável que Secrets
4. **GitHub é melhor** - Mais rápido que ZIP para importar

---

## 🔗 ARQUIVOS DE REFERÊNCIA

- **Este guia:** `GUIA_ZERO_CREDITOS.md`
- **Documentação técnica:** `DOCS_TECNICAS_COMPLETAS.md`
- **Guias de importação:** `DOCS_EXPORTACAO_IMPORTACAO.md`
- **Guia principal:** `replit.md`

---

**✨ Seguindo este guia, você NUNCA mais gastará créditos com exportação/importação!**

**Última atualização:** October 15, 2025
