# 🔐 Como Criar Admin no Supabase e Fazer Login

## ✅ Status do Sistema
- ✅ **Supabase Configurado:** https://zccgnrikkdhzwzupnmyy.supabase.co
- ✅ **Autenticação Habilitada:** Sistema multi-tenant ativo
- ✅ **Servidor Rodando:** Porta 5000
- ⏳ **Falta:** Criar tabelas no Supabase e inserir admin

---

## 📋 PASSO 1: Executar SQL no Supabase

### 1.1 Abrir SQL Editor
1. Acesse: https://supabase.com/dashboard/project/zccgnrikkdhzwzupnmyy
2. No menu lateral esquerdo, clique em **SQL Editor**
3. Clique em **+ New query**

### 1.2 Copiar e Executar o SQL
1. Abra o arquivo: `server/sql/auth-schema.sql`
2. Copie **TODO** o conteúdo do arquivo (linhas 1-150)
3. Cole no SQL Editor do Supabase
4. Clique em **Run** (ou pressione Ctrl+Enter)

### 1.3 Verificar Criação
Execute este SQL para confirmar:
```sql
SELECT * FROM admins;
```

Deve mostrar 1 registro: `admin@teste.com`

---

## 📋 PASSO 2: Criar Seu Primeiro Admin

### Opção A: Via SQL Editor (Recomendado)
Execute no SQL Editor:

```sql
INSERT INTO admins (email, senha, nome, ativo)
VALUES (
    'seu@email.com',
    hash_senha('sua_senha_123'),
    'Seu Nome Completo',
    true
);
```

**Exemplo prático:**
```sql
INSERT INTO admins (email, senha, nome, ativo)
VALUES (
    'admin@minhaempresa.com',
    hash_senha('Senha@123'),
    'Administrador Principal',
    true
);
```

### Opção B: Usar Admin de Teste
O SQL já criou automaticamente:
- **Email:** admin@teste.com
- **Senha:** senha123

---

## 📋 PASSO 3: Fazer Login na Aplicação

### 3.1 Acessar a Aplicação
1. Abra a aplicação (já está rodando)
2. Será redirecionado para `/login`

### 3.2 Fazer Login
Use as credenciais que você criou:

**Se criou novo admin:**
- Email: admin@minhaempresa.com
- Senha: Senha@123

**Se usa o admin de teste:**
- Email: admin@teste.com  
- Senha: senha123

### 3.3 Verificar Sucesso
Após login bem-sucedido:
- ✅ Redirecionado para o dashboard
- ✅ Sessão criada
- ✅ Log de acesso gravado no Supabase

---

## 🔍 Como Verificar se Funcionou

### Verificar Tabelas Criadas
```sql
-- Ver tabelas criadas
SELECT table_name 
FROM information_schema.tables 
WHERE table_schema = 'public';

-- Deve mostrar: admins, sessoes, logs_acesso
```

### Verificar Admins
```sql
SELECT id, email, nome, ativo, criado_em 
FROM admins;
```

### Verificar Logs de Acesso
Após fazer login, execute:
```sql
SELECT * FROM logs_acesso 
ORDER BY criado_em DESC 
LIMIT 5;
```

---

## 🆕 Como Criar Mais Admins

### Método 1: SQL (mais rápido)
```sql
INSERT INTO admins (email, senha, nome, ativo)
VALUES (
    'fulano@empresa.com',
    hash_senha('SenhaSegura123'),
    'Fulano de Tal',
    true
);
```

### Método 2: Table Editor do Supabase
1. Vá em **Table Editor** → tabela `admins`
2. Clique em **Insert** → **Insert row**
3. Preencha:
   - **email:** fulano@empresa.com
   - **senha:** (execute `SELECT hash_senha('SenhaSegura123');` e copie o resultado)
   - **nome:** Fulano de Tal
   - **ativo:** ✓ (checked)
4. Clique em **Save**

---

## ⚠️ Notas Importantes

### Sobre Senhas
- ✅ **SEMPRE** use `hash_senha()` para criar senhas
- ❌ **NUNCA** insira senha em texto puro no banco
- 🔒 Senhas são criptografadas com bcrypt (10 rounds)

### Sobre o Admin de Teste
- 📝 `admin@teste.com / senha123` é **APENAS para testes**
- 🗑️ **REMOVA em produção** com:
  ```sql
  DELETE FROM admins WHERE email = 'admin@teste.com';
  ```

### Segurança
- 🔐 Sessões expiram em 24 horas
- 📊 Todos os acessos são logados em `logs_acesso`
- 🚫 Admins inativos (`ativo = false`) não podem logar

---

## 🧪 Teste Completo

Execute estes comandos para testar tudo:

```sql
-- 1. Criar admin
INSERT INTO admins (email, senha, nome, ativo)
VALUES ('teste@local.com', hash_senha('123456'), 'Teste Local', true);

-- 2. Verificar criação
SELECT * FROM admins WHERE email = 'teste@local.com';

-- 3. Fazer login na aplicação com:
--    Email: teste@local.com
--    Senha: 123456

-- 4. Verificar log de acesso
SELECT * FROM logs_acesso 
WHERE email = 'teste@local.com' 
ORDER BY criado_em DESC;
```

---

## ✅ Checklist Final

- [ ] SQL executado no Supabase
- [ ] Tabelas criadas (admins, sessoes, logs_acesso)
- [ ] Admin criado (próprio ou usando admin@teste.com)
- [ ] Login realizado com sucesso
- [ ] Dashboard carregado
- [ ] Log de acesso registrado

**Se todos os itens estiverem marcados, o sistema está 100% funcional! 🎉**
