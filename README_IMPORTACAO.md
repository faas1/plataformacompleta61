# 📥 IMPORTAÇÃO ZERO CRÉDITOS

## 🎯 3 Passos Simples

### 1️⃣ Importar do GitHub (SEM usar Agent!)

```
1. Acesse: https://replit.com/import
2. Cole a URL do repositório
3. IMPORTANTE: Clique em "Skip" quando aparecer "Let Agent set this up"
```

### 2️⃣ Criar Banco PostgreSQL

```
1. Abra: Tools → Database
2. Clique: Create PostgreSQL Database
3. Aguarde 30-60 segundos
```

### 3️⃣ Executar Script Automático

**OPÇÃO A - Script Automático (Recomendado):**
```bash
bash import-zero-creditos.sh
```

**OPÇÃO B - Manual (3 comandos):**
```bash
npm install
npm run db:push
npm run dev
```

## ✅ Pronto! 0 Créditos Gastos

---

## 📤 EXPORTAÇÃO ZERO CRÉDITOS

### Para Exportar:

**OPÇÃO A - GitHub (Melhor):**
```bash
git add .
git commit -m "backup completo"
git push
```

**OPÇÃO B - Download ZIP:**
```
1. Clique nos 3 pontos (...) no canto superior direito
2. "Download as zip"
```

### Backup de Dados (Opcional):

```bash
# Banco PostgreSQL (se tem dados)
pg_dump $DATABASE_URL > backup.sql

# Automações (se usa)
cp data/automation-state.json backup-automation.json
```

---

## ⚙️ CONFIGURAR CREDENCIAIS

**Configure pela interface web (NÃO use Replit Secrets):**

1. **Pluggy:** `/faturamento` → Configurações
2. **Supabase:** `/configuracoes`
3. **Google Calendar:** `/configuracoes`
4. **N8N Webhook:** `/faturamento/anexos`

---

## 🔗 Documentação Completa

- **Guia Detalhado:** [GUIA_ZERO_CREDITOS.md](GUIA_ZERO_CREDITOS.md)
- **Comandos Rápidos:** [COMANDOS_RAPIDOS.md](COMANDOS_RAPIDOS.md)
- **Documentação Técnica:** [DOCS_TECNICAS_COMPLETAS.md](DOCS_TECNICAS_COMPLETAS.md)
- **Guia Principal:** [replit.md](replit.md)

---

## 🚨 REGRA DE OURO

**NUNCA use o Agent na importação!** Ele gasta 1000-2000 créditos.

**SEMPRE clique em "Skip" ou "Import without setup".**

---

**💰 Resultado: 0 créditos gastos! ✨**
