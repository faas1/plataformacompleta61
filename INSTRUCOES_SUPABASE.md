# 🔐 Instruções para Configurar Autenticação no Supabase

## ✅ Status Atual
- ✅ Credenciais do Supabase configuradas nos Secrets
- ✅ Sistema de autenticação habilitado no servidor
- ⚠️ Falta criar as tabelas no Supabase

## 📋 Passo a Passo

### 1. Abrir o Supabase
1. Acesse: https://supabase.com/dashboard
2. Selecione seu projeto
3. Vá em **SQL Editor** (menu lateral esquerdo)

### 2. Executar o SQL
1. Clique em **+ New query**
2. Copie TODO o conteúdo do arquivo: `server/sql/auth-schema.sql`
3. Cole no editor SQL
4. Clique em **Run** (ou Ctrl+Enter)

### 3. Verificar Criação
Após executar, verifique se foram criadas:
- ✅ Tabela `admins`
- ✅ Tabela `sessoes`
- ✅ Tabela `logs_acesso`

## 👤 Admin de Teste Criado Automaticamente

O SQL já cria um usuário de teste:
- **Email:** admin@teste.com
- **Senha:** senha123

## 🆕 Como Criar Novos Admins

### Opção 1: Via Supabase SQL Editor
```sql
INSERT INTO admins (email, senha, nome, ativo)
VALUES (
    'seu@email.com',
    hash_senha('sua_senha_aqui'),
    'Seu Nome',
    true
);
```

### Opção 2: Via Table Editor do Supabase
1. Vá em **Table Editor** → tabela `admins`
2. Clique em **Insert** → **Insert row**
3. Preencha:
   - **email:** seu@email.com
   - **senha:** Use a função SQL: `hash_senha('sua_senha')`
   - **nome:** Seu Nome
   - **ativo:** true

### Opção 3: Usando a função hash_senha
```sql
SELECT hash_senha('minha_senha');
-- Copie o resultado e use no campo senha
```

## 🧪 Testar Login

1. Acesse a aplicação
2. Use as credenciais criadas
3. Deve fazer login com sucesso!

## ⚠️ Importante

- As senhas são criptografadas com bcrypt (10 rounds)
- **NUNCA** coloque senha em texto puro no campo `senha`
- **SEMPRE** use a função `hash_senha()` ou deixe o backend criar
- O admin de teste é só para desenvolvimento - remova em produção

## 🔍 Verificar se Funciona

Execute no SQL Editor:
```sql
SELECT * FROM admins;
```

Deve mostrar pelo menos o admin de teste criado.
