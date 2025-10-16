# 🔐 Guia de Setup - Sistema de Autenticação Multi-tenant

## ✅ Status Atual
- ✅ Código implementado (backend + frontend)
- ✅ Servidor rodando na porta 5000
- ✅ Página de login criada com design premium NEXUS
- ✅ Express-session configurado
- ✅ Credenciais do Supabase Owner configuradas nos secrets

## 📋 Próximos Passos (VOCÊ precisa fazer)

### 1. Executar SQL no Supabase (2 minutos)

1. **Acesse seu Supabase:**
   - URL: https://app.supabase.com
   - Projeto que está nas variáveis REACT_APP_SUPABASE_URL

2. **Abra o SQL Editor:**
   - Menu lateral → SQL Editor → New Query

3. **Execute o SQL:**
   - Abra o arquivo: `server/sql/auth-schema.sql`
   - Copie TODO o conteúdo
   - Cole no SQL Editor
   - Clique em RUN (ou Ctrl+Enter)

4. **Verifique se criou as tabelas:**
   ```sql
   SELECT table_name FROM information_schema.tables 
   WHERE table_schema = 'public' 
   AND table_name IN ('admins', 'sessoes', 'logs_acesso');
   ```
   Deve retornar 3 linhas.

### 2. Criar seu Primeiro Admin (Cliente)

No SQL Editor, execute:

```sql
-- Criar admin de teste
INSERT INTO admins (email, senha, nome, ativo, supabase_url, supabase_anon_key)
VALUES (
    'admin@teste.com',
    crypt('senha123', gen_salt('bf', 10)),
    'Administrador',
    true,
    null,  -- opcional: URL do Supabase do cliente
    null   -- opcional: Key do Supabase do cliente
)
ON CONFLICT (email) DO NOTHING;
```

**Credenciais de teste criadas:**
- Email: `admin@teste.com`
- Senha: `senha123`

### 3. Testar o Login

1. Acesse: http://localhost:5000/login
2. Entre com:
   - Email: admin@teste.com
   - Senha: senha123
3. Deve redirecionar para a dashboard (/)

### 4. Como Adicionar Mais Clientes

**Método 1 - Direto no Supabase (Recomendado):**
```sql
INSERT INTO admins (email, senha, nome, ativo, supabase_url, supabase_anon_key)
VALUES (
    'cliente@empresa.com',
    crypt('senhaSuperSegura', gen_salt('bf', 10)),
    'Nome do Cliente',
    true,
    'https://projeto-cliente.supabase.co',  -- Supabase do cliente
    'eyJhbGciOiJIUzI1NiIsInR5cCI6...'       -- anon key do cliente
);
```

**Método 2 - Via Interface (Futuro):**
Você pode criar uma página admin para adicionar novos clientes pela interface.

## 🔍 Verificações

### Ver todos os admins cadastrados:
```sql
SELECT id, email, nome, ativo, criado_em, ultimo_acesso 
FROM admins 
ORDER BY criado_em DESC;
```

### Ver logs de acesso:
```sql
SELECT * FROM logs_acesso 
ORDER BY criado_em DESC 
LIMIT 20;
```

### Ver sessões ativas:
```sql
SELECT COUNT(*) as total_sessoes_ativas
FROM sessoes 
WHERE ativo = true AND expira_em > NOW();
```

## 🚀 Como Funciona

### Fluxo de Autenticação:
1. **Usuário acessa /login** → Vê a página premium com NEXUS branding
2. **Digite email e senha** → Envia para `/api/auth/login`
3. **Sistema verifica no Supabase Owner** → Usa a tabela `admins`
4. **Se válido:**
   - Cria sessão com express-session
   - Armazena dados do usuário (id, email, nome, supabase do cliente)
   - Registra log de acesso
   - Redireciona para dashboard (/)
5. **Se inválido:**
   - Mostra erro
   - Registra tentativa falhada

### Multi-tenancy:
- **Supabase Owner (Fixo)**: Gerencia logins de TODOS os clientes
- **Supabase do Cliente**: Cada cliente pode ter seu próprio Supabase
- Quando cliente faz login, a sessão armazena as credenciais do Supabase dele
- Todas as operações usam o Supabase específico do cliente logado

## 🔒 Segurança

✅ Senhas criptografadas com bcrypt (10 rounds)
✅ Sessões com httpOnly cookies
✅ Logs de todas as tentativas de login
✅ Service role key protegida nos secrets
✅ CSRF protection via express-session

## 📝 Próximas Melhorias (Opcional)

- [ ] Recuperação de senha
- [ ] 2FA (Two-Factor Authentication)  
- [ ] Página admin para gerenciar clientes
- [ ] Rate limiting em login
- [ ] Bloqueio após X tentativas falhadas
- [ ] Níveis de permissão (admin, user, viewer)

## 🆘 Troubleshooting

**Erro: "Função verificar_login não existe"**
→ Execute novamente o SQL schema completo

**Erro: "Email ou senha incorretos" (mas está certo)**
→ Verifique se o email está na tabela: `SELECT * FROM admins WHERE email = 'seu@email.com'`

**Login não redireciona**
→ Verifique console do navegador (F12) para erros

**Sessão não persiste**
→ Verifique se SESSION_SECRET está nos secrets

---

**✨ Tudo pronto! Após executar o SQL, o sistema multi-tenant estará 100% funcional!**
