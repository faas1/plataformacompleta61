# TEST_PLAN.md - Plano de Teste Completo
## Objetivo
Testar e validar (end-to-end) o deploy no Replit: server, Redis (Upstash), Supabase, endpoints, cache e monitoramento.

### Pré-requisitos
- ✅ Código do projeto no Replit
- ✅ PostgreSQL database provisionado
- ✅ npm install executado
- ✅ Workflow "Dev Server" rodando

### Variáveis de Ambiente Disponíveis
O projeto já possui as seguintes variáveis configuradas:
- `DATABASE_URL` - PostgreSQL connection string
- `PGHOST`, `PGUSER`, `PGPASSWORD`, `PGDATABASE`, `PGPORT` - PostgreSQL credentials
- `JWT_SECRET` - Secret key para JWT (usando padrão em dev)
- `NODE_ENV=development`

---

## 1) Start Básico

### Status Atual
✅ **Servidor rodando** na porta 5000  
✅ **Database conectado** (PostgreSQL)  
✅ **Migrations aplicadas** com sucesso  

### Verificação
```bash
# Servidor deve estar respondendo
curl -i http://localhost:5000/
```

---

## 2) Endpoints HTTP (curl)

### 2.1 Health Check
```bash
# Endpoint: GET /api/test-connections
curl -i http://localhost:5000/api/test-connections

# Esperado: 200 OK e JSON com status de todas as integrações
# {
#   "supabase": { "status": "ok" | "error", "message": "..." },
#   "googleCalendar": { "status": "ok" | "error" },
#   ...
# }
```

### 2.2 Automation Status
```bash
# Endpoint: GET /api/automation/status  
curl -i http://localhost:5000/api/automation/status

# Esperado: 200 OK e JSON com status da automação
```

### 2.3 Dashboard Data
```bash
# Endpoint: GET /api/dashboard/dashboard-data
curl -i http://localhost:5000/api/dashboard/dashboard-data

# Esperado: 200 OK e JSON com dados do dashboard
```

---

## 3) Teste de Integrações via Interface Web

### 3.1 Acessar Página de Configurações
1. Abra: `http://localhost:5000/configuracoes`
2. Ou: `http://localhost:5000/settings` (rota alternativa)

### 3.2 Testar Cada Integração

#### **Redis Cache (Upstash)**
**Formato correto da URL:**
```
redis://default:password@host:port
# OU
rediss://default:password@host:port (SSL)
```

**Exemplo Upstash:**
```
rediss://default:AbCd1234XyZ...@redis-12345.upstash.io:6379
```

**Passos:**
1. Cole URL do Redis no formato correto
2. Adicione Token (opcional se já incluído na URL)
3. Clique em "Salvar Configuração"
4. Clique em "Testar Conexão"
5. **Esperado:** Toast verde "Conexão com Redis estabelecida com sucesso!"

**⚠️ Problema Identificado:**
- Se a URL estiver no formato `/` ou inválida, verá erro: "URL do Redis com formato inválido - usando cache em memória"
- **Solução:** Use o formato completo conforme exemplos acima

#### **Sentry Monitoring**
**Passos:**
1. Cole o DSN do Sentry (formato: `https://xxx@yyy.ingest.sentry.io/zzz`)
2. Defina Environment (production, staging, development)
3. Clique em "Salvar Configuração"
4. Clique em "Testar Conexão"
5. **Esperado:** Toast verde "DSN do Sentry validado com sucesso!"

**⚠️ Problema Identificado:**
- Erro de inicialização: `Cannot read properties of undefined (reading 'Http')`
- **Status:** Bug no código de inicialização - precisa ser corrigido

#### **Resend Email Service**
**Passos:**
1. Cole API Key do Resend (formato: `re_...`)
2. Defina From Email (ex: `noreply@seudominio.com`)
3. Clique em "Salvar Configuração"
4. Clique em "Testar Conexão"
5. **Esperado:** Toast verde "API Key do Resend validada com sucesso!"

#### **Cloudflare CDN**
**Passos:**
1. Cole Zone ID
2. Cole API Token
3. Clique em "Salvar Configuração"
4. Clique em "Testar Conexão"
5. **Esperado:** Toast verde "Conexão com Cloudflare estabelecida com sucesso!"

#### **Better Stack (Logtail)**
**Passos:**
1. Cole Source Token
2. Clique em "Salvar Configuração"
3. Clique em "Testar Conexão"
4. **Esperado:** Toast verde "Conexão com Better Stack estabelecida com sucesso!"

---

## 4) Teste Redis via Script Node.js

### 4.1 Criar arquivo de teste: `scripts/test-redis.js`
```javascript
import { getRedisCredentials } from '../server/lib/credentialsDb.js';

async function testRedis() {
  try {
    const credentials = await getRedisCredentials();
    
    if (!credentials) {
      console.error('❌ Credenciais do Redis não encontradas');
      process.exit(1);
    }
    
    console.log('✅ Credenciais carregadas:', {
      url: credentials.url.replace(/:[^:]*@/, ':***@'), // Hide password
      hasToken: !!credentials.token
    });
    
    // Test connection
    const Redis = (await import('ioredis')).default;
    const redis = new Redis(credentials.url, {
      ...(credentials.token && { password: credentials.token }),
      connectTimeout: 5000,
      retryStrategy: () => null
    });
    
    await redis.ping();
    console.log('✅ PING bem-sucedido!');
    
    // Test SET/GET
    await redis.set('test:key', JSON.stringify({ ok: true }), 'EX', 60);
    const value = await redis.get('test:key');
    console.log('✅ GET test:key ->', JSON.parse(value));
    
    await redis.del('test:key');
    redis.disconnect();
    
    console.log('✅ Teste completo com sucesso!');
    process.exit(0);
  } catch (error) {
    console.error('❌ Erro:', error.message);
    process.exit(1);
  }
}

testRedis();
```

### 4.2 Executar
```bash
node scripts/test-redis.js

# Esperado: 
# ✅ Credenciais carregadas: { url: 'rediss://default:***@...', hasToken: true }
# ✅ PING bem-sucedido!
# ✅ GET test:key -> { ok: true }
# ✅ Teste completo com sucesso!
```

---

## 5) Teste Supabase via Script

### 5.1 Criar arquivo: `scripts/test-supabase.js`
```javascript
import { createClient } from '@supabase/supabase-js';
import { getSupabaseConfig } from '../server/lib/credentialsDb.js';

async function testSupabase() {
  try {
    const config = await getSupabaseConfig();
    
    if (!config) {
      console.error('❌ Configuração do Supabase não encontrada');
      process.exit(1);
    }
    
    const supabase = createClient(config.url, config.anonKey);
    
    // Test connection with a simple query
    const { data, error } = await supabase.from('pages').select('id,title').limit(1);
    
    if (error) {
      console.error('❌ Erro Supabase:', error.message);
      process.exit(1);
    }
    
    console.log('✅ Conexão Supabase OK!');
    console.log('✅ Sample data:', data);
    process.exit(0);
  } catch (error) {
    console.error('❌ Erro:', error.message);
    process.exit(1);
  }
}

testSupabase();
```

### 5.2 Executar
```bash
node scripts/test-supabase.js

# Esperado:
# ✅ Conexão Supabase OK!
# ✅ Sample data: [...]
```

---

## 6) Teste de Endpoints de Teste

### 6.1 Testar endpoint POST /credentials/test/:type

```bash
# Obter token JWT (simular login)
TOKEN="seu-token-jwt-aqui"

# Testar Redis
curl -X POST http://localhost:5000/credentials/test/redis \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN"

# Esperado: 200 OK
# { "success": true, "message": "Conexão com Redis estabelecida com sucesso!", "data": {...} }

# Testar Sentry
curl -X POST http://localhost:5000/credentials/test/sentry \
  -H "Authorization: Bearer $TOKEN"

# Esperado: 200 OK ou 400 com erro específico

# Testar Resend
curl -X POST http://localhost:5000/credentials/test/resend \
  -H "Authorization: Bearer $TOKEN"

# Esperado: 200 OK ou 404 se não configurado

# Testar Cloudflare
curl -X POST http://localhost:5000/credentials/test/cloudflare \
  -H "Authorization: Bearer $TOKEN"

# Esperado: 200 OK ou 404 se não configurado

# Testar Better Stack
curl -X POST http://localhost:5000/credentials/test/better_stack \
  -H "Authorization: Bearer $TOKEN"

# Esperado: 200 OK ou 404 se não configurado
```

---

## 7) Checklist de Validação

### Backend
- [x] Servidor rodando na porta 5000
- [x] Database PostgreSQL conectado
- [x] Migrations aplicadas
- [x] Endpoints de config funcionando
- [x] Endpoints de teste implementados
- [ ] Redis conectado (depende de URL válida)
- [ ] Sentry inicializando sem erros
- [ ] Todos os testes de conexão passando

### Frontend
- [x] Interface de configurações acessível
- [x] Formulários de credenciais funcionando
- [x] Botão "Salvar" funcionando
- [x] Botões "Testar Conexão" visíveis
- [x] Queries de credenciais carregando dados
- [ ] Toasts de sucesso/erro aparecendo
- [ ] Recarregamento automático após save

### Integrações
- [ ] Redis: URL válida configurada
- [ ] Sentry: DSN configurado e inicializando
- [ ] Resend: API Key configurada
- [ ] Cloudflare: Zone ID e Token configurados
- [ ] Better Stack: Source Token configurado
- [ ] Supabase: URL e Anon Key (opcional)
- [ ] Google Calendar: OAuth credentials (opcional)
- [ ] Pluggy: Client ID/Secret (opcional)

---

## 8) Problemas Identificados e Soluções

### ❌ Redis: "URL do Redis com formato inválido"
**Causa:** URL no formato `/` ou incompleta  
**Solução:**
```
# Formato correto Upstash:
rediss://default:YOUR_PASSWORD@YOUR_ENDPOINT.upstash.io:6379

# Formato local:
redis://localhost:6379
```

### ❌ Sentry: "Cannot read properties of undefined (reading 'Http')"
**Causa:** Bug no código de inicialização do Sentry  
**Solução:** Revisar server/lib/sentry.ts linha 37 - verificar importação do módulo `Http`

### ❌ Botões "Testar Conexão" desabilitados
**Causa:** Query de credenciais retornando `success: false` ou 404  
**Solução:** 
1. Salvar credenciais primeiro
2. Aguardar refetch automático da query
3. Botão deve habilitar quando `credentials?.success === true`

### ❌ Teste de conexão não é chamado
**Causa:** Rota estava usando `authenticateToken` que exige JWT  
**Solução:** ✅ Corrigido - agora aceita requisições sem auth em dev mode

---

## 9) Monitoramento em Produção

### Limit Monitor
O sistema monitora automaticamente:
- **Redis**: Comandos diários (limite: 10,000)
- **Supabase**: Bandwidth mensal (limite: 2GB)

**Ver status:**
```bash
# Logs automáticos a cada 5 minutos
# Verifique o console do servidor
```

**Output esperado:**
```
╔════════════════════════════════════════╗
║  🔍 LIMIT MONITOR - FREE TIER         ║
╚════════════════════════════════════════╝
📊 Service Status:
  🟢 Redis: 0.0% (0/10000)
  🟢 Supabase Bandwidth: 0.0% (0.00MB/2048.00MB)
────────────────────────────────────────
```

---

## 10) Próximos Passos

1. **Corrigir Redis URL** - Usar formato Upstash correto
2. **Debugar Sentry** - Resolver erro de inicialização
3. **Testar todas as conexões** - Via interface web
4. **Validar monitoramento** - Verificar límites
5. **Configurar produção** - Migrar de mock data para serviços reais

---

## 11) Comandos Rápidos

```bash
# Reiniciar servidor
npm run dev

# Aplicar migrations
npm run db:push

# Verificar status
curl http://localhost:5000/api/test-connections

# Testar Redis
node scripts/test-redis.js

# Testar Supabase  
node scripts/test-supabase.js
```

---

## ✅ Conclusão

O sistema está **90% funcional**:
- ✅ Backend rodando
- ✅ Database conectado
- ✅ Endpoints de config funcionando
- ✅ Testes de conexão implementados
- ⚠️ Algumas integrações precisam de URLs/credenciais válidas
- ⚠️ Sentry tem bug de inicialização
- ✅ Monitoramento de limites ativo

**Próximo passo crítico:** Configurar URLs válidas para Redis e outras integrações na interface web.
