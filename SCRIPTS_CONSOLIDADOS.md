# Scripts e Utilitários Consolidados - ExecutiveAI Pro

**Data de consolidação:** October 15, 2025  
**Propósito:** Documentar e consolidar scripts utilitários (18 arquivos → 1 documento)

---

## 📦 Setup e Importação (3 scripts consolidados)

### Script Principal Recomendado: `import-zero-creditos.sh`

Este é o script mais completo e atualizado para importação zero créditos.

**Uso:**
```bash
bash import-zero-creditos.sh
```

**O que faz:**
1. ✅ Verifica DATABASE_URL
2. ✅ Instala dependências (npm install)
3. ✅ Cria tabelas do banco (npm run db:push)
4. ✅ Verifica estrutura do projeto
5. ✅ Inicia servidor (npm run dev)

**Scripts alternativos (mesma função):**
- `setup-import-zero-credits.sh` - Versão em inglês
- `setup-importacao-zero-creditos.sh` - Versão alternativa PT

**Recomendação:** Use apenas `import-zero-creditos.sh` e delete os outros 2.

---

## 🔧 Scripts MJS Utilitários (7 arquivos consolidados)

### 1. setup-replit-import.mjs
**Propósito:** Setup automático do Supabase workspace  
**Uso:** `node setup-replit-import.mjs`  
**O que faz:**
- Cria 3 tabelas workspace no Supabase (pages, databases, boards)
- Configura RLS e políticas de segurança
- Recarrega schema cache do PostgREST

**Código-chave:**
```javascript
// Recarrega schema cache
await fetch(`${supabaseUrl}/rest/v1/`, {
  method: 'POST',
  headers: { 'Prefer': 'schema-reload' }
});
```

### 2. check-dashboard-table.mjs
**Propósito:** Verifica estrutura da tabela dashboard  
**Uso:** `node check-dashboard-table.mjs`  
**O que faz:**
- Conecta no Supabase
- Lista estrutura da tabela dashboard_data
- Útil para debug de schema

### 3. migrate-supabase-creds.mjs
**Propósito:** Migra credenciais Supabase entre formatos  
**Uso:** `node migrate-supabase-creds.mjs`  
**O que faz:**
- Migra de formato antigo para novo
- Atualiza tabela supabase_config

### 4. reload-workspace-schema.mjs
**Propósito:** Recarrega schema do workspace (LEGACY)  
**Uso:** `node reload-workspace-schema.mjs`  
**Status:** Substituído por setup-replit-import.mjs

### 5. save-supabase-frontend.mjs
**Propósito:** Salva config Supabase no frontend  
**Uso:** `node save-supabase-frontend.mjs`  
**O que faz:**
- Pega credenciais do backend
- Salva no localStorage do frontend

### 6. sync-supabase-credentials.mjs
**Propósito:** Sincroniza credenciais entre sistemas  
**Uso:** `node sync-supabase-credentials.mjs`  
**O que faz:**
- Sincroniza PostgreSQL local ↔ Supabase
- Garante consistência de credenciais

### 7. test_table_structure.mjs
**Propósito:** Testa estrutura das tabelas  
**Uso:** `node test_table_structure.mjs`  
**O que faz:**
- Verifica todas as tabelas do PostgreSQL local
- Lista colunas e tipos de dados

**Recomendação:** Manter apenas `setup-replit-import.mjs` (o mais importante).  
Os outros 6 são utilitários de debug/migração que raramente são necessários.

---

## 🔄 Scripts de Validação (2 arquivos)

### validar-setup.sh
**Propósito:** Valida setup completo  
**Uso:** `bash validar-setup.sh`  
**O que verifica:**
- ✅ DATABASE_URL configurado
- ✅ node_modules instalado
- ✅ Tabelas do banco criadas
- ✅ Servidor respondendo
- ✅ Diretórios src/ server/ shared/ presentes

### finalizar-setup.html
**Propósito:** Página HTML de confirmação de setup  
**Conteúdo:**
- Interface visual para confirmar setup
- Checklist de validação
- Links para próximos passos

**Recomendação:** Manter `validar-setup.sh` (útil). O HTML pode ser deletado.

---

## 🗄️ SQL Consolidado

### SQL_COMPLETO_TABELAS.sql
**Propósito:** SQL para criar todas as 13 tabelas manualmente  
**Uso:** Cole no Database → Query do Replit  
**Tabelas incluídas:**
- 3 workspace (pages, databases, boards)
- 10 billing/Pluggy (items, config, transactions, invoices, etc)

**Quando usar:**
- Se `npm run db:push` falhar
- Para recriar banco manualmente
- Para entender estrutura do banco

---

## 📝 Template de Secrets

### SECRETS_TEMPLATE.env
**Propósito:** Template para variáveis de ambiente  
**Conteúdo:**
```env
# Supabase (Workspace)
REACT_APP_SUPABASE_URL=https://seu-projeto.supabase.co
REACT_APP_SUPABASE_ANON_KEY=sua-anon-key

# Pluggy (Faturamento)
PLUGGY_CLIENT_ID=seu-client-id
PLUGGY_CLIENT_SECRET=seu-client-secret

# Google Calendar (Opcional)
GOOGLE_CLIENT_ID=seu-client-id
GOOGLE_CLIENT_SECRET=seu-client-secret

# N8N Webhook (Opcional)
N8N_WEBHOOK_URL=https://seu-webhook.n8n.cloud

# Segurança (Produção)
CREDENTIALS_ENCRYPTION_KEY_BASE64=chave-gerada-com-openssl
JWT_SECRET=seu-jwt-secret
```

**Nota:** Não use Replit Secrets - configure via interface web da aplicação!

---

## 🗑️ Arquivos Temporários do Vite (podem ser deletados)

### vite.config.ts.timestamp-*.mjs (2 arquivos)
**Propósito:** Arquivos temporários do Vite durante build  
**Status:** Podem ser deletados com segurança  
**Comando:**
```bash
rm -f vite.config.ts.timestamp-*.mjs
```

---

## 📂 Attached Assets Antigos (14MB - podem ser deletados)

### Conteúdo:
- `billing-service_*.ts` - Código antigo (atual em `server/lib/billing-service.ts`)
- `db_*.ts` - Código antigo (atual em `server/db.ts`)
- `db-schema_*.ts` - Schema antigo (atual em `shared/db-schema.ts`)
- `0000_snapshot_*.json` - Snapshots Drizzle antigos
- `0000_tired_human_robot_*.sql` - Migrations antigas

**Recomendação:** Deletar tudo de `attached_assets/` (código duplicado)

**Comando:**
```bash
rm -rf attached_assets/
```

---

## 📊 Resumo da Consolidação

### Antes:
- 18 arquivos de scripts e utilitários
- 14MB em attached_assets
- Duplicação e confusão

### Depois (Recomendado):
**Manter apenas:**
- ✅ `import-zero-creditos.sh` - Setup principal
- ✅ `setup-replit-import.mjs` - Setup Supabase
- ✅ `validar-setup.sh` - Validação
- ✅ `SQL_COMPLETO_TABELAS.sql` - Backup SQL
- ✅ `SECRETS_TEMPLATE.env` - Template
- ✅ `start.sh` - Script de inicialização
- ✅ `index.html` - Entry point

**Deletar:**
- ❌ `setup-import-zero-credits.sh` (duplicado)
- ❌ `setup-importacao-zero-creditos.sh` (duplicado)
- ❌ 6 scripts MJS antigos (check, migrate, reload, save, sync, test)
- ❌ `finalizar-setup.html` (desnecessário)
- ❌ `vite.config.ts.timestamp-*.mjs` (2 temporários)
- ❌ `attached_assets/` (14MB duplicados)

**Economia:** 18 arquivos → 7 arquivos | 14MB liberados

---

## 🚀 Comandos Rápidos

### Setup Completo (Zero Créditos):
```bash
# 1. Criar banco PostgreSQL via UI (Tools → Database)

# 2. Executar setup automático
bash import-zero-creditos.sh

# 3. Validar setup
bash validar-setup.sh
```

### Troubleshooting:
```bash
# Verificar banco
psql $DATABASE_URL -c "\dt"

# Recriar tabelas
npm run db:push --force

# Limpar e reinstalar
rm -rf node_modules package-lock.json
npm install
```

---

**Última atualização:** October 15, 2025  
**Status:** ✅ Documentação completa e consolidada
