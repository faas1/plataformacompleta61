# 📘 Guia Completo: Como Criar Novos Clientes no Sistema

## 🎯 O que você precisa entender primeiro

### Como funciona o sistema de autenticação?

O sistema usa **autenticação multi-tenant centralizada**:

1. **Você (o dono)** tem um Supabase principal que guarda os dados de login de TODOS os clientes
2. **Cada cliente** pode ter seu próprio Supabase (opcional) para guardar os dados dele
3. Quando um cliente faz login, o sistema:
   - ✅ Verifica email e senha no **SEU Supabase** (o principal)
   - ✅ Se o cliente tiver Supabase próprio, conecta nele automaticamente
   - ✅ Redireciona para o dashboard

### Estrutura da tabela `admins`

```
Tabela: admins (no SEU Supabase)
┌─────────────────────────────────────┬──────────────────────────────────┐
│ Coluna                              │ Descrição                        │
├─────────────────────────────────────┼──────────────────────────────────┤
│ id                                  │ UUID automático                  │
│ email                               │ Email do cliente (login)         │
│ senha                               │ Hash bcrypt (NÃO texto puro!)   │
│ nome                                │ Nome do cliente                  │
│ ativo                               │ true/false (cliente ativo?)      │
│ supabase_url                        │ URL do Supabase do cliente*      │
│ supabase_anon_key                   │ Chave do Supabase do cliente*    │
│ criado_em                           │ Data de criação                  │
│ atualizado_em                       │ Data da última atualização       │
│ ultimo_acesso                       │ Última vez que fez login         │
└─────────────────────────────────────┴──────────────────────────────────┘

* Opcional: se o cliente não tiver Supabase próprio, deixe NULL
```

---

## 📋 PASSO A PASSO: Criar um Novo Cliente

### **PASSO 1: Acesse o SQL Editor do seu Supabase**

1. Abra seu navegador
2. Acesse: https://app.supabase.com/
3. Faça login
4. Selecione seu projeto: `nexusintelligences@gmail.com's Project`
5. No menu lateral esquerdo, clique em **SQL Editor** (ícone de </> )

---

### **PASSO 2: Execute o SQL de Setup (APENAS UMA VEZ)**

**⚠️ IMPORTANTE:** Se você ainda não executou este SQL, execute agora!

Copie e cole este código no SQL Editor:

```sql
-- 🔧 SETUP INICIAL DO SISTEMA DE AUTENTICAÇÃO
-- Execute este SQL APENAS UMA VEZ

-- 1. Habilitar criptografia
CREATE EXTENSION IF NOT EXISTS pgcrypto;

-- 2. Verificar se a tabela admins existe
-- (se você já criou manualmente, este comando não vai dar erro)
CREATE TABLE IF NOT EXISTS admins (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    email VARCHAR(255) UNIQUE NOT NULL,
    senha TEXT NOT NULL,
    nome VARCHAR(255) NOT NULL,
    ativo BOOLEAN DEFAULT true,
    supabase_url TEXT,
    supabase_anon_key TEXT,
    criado_em TIMESTAMP DEFAULT NOW(),
    atualizado_em TIMESTAMP DEFAULT NOW(),
    ultimo_acesso TIMESTAMP
);

-- 3. Criar tabela de logs (para monitorar acessos)
CREATE TABLE IF NOT EXISTS logs_acesso (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    admin_id UUID REFERENCES admins(id) ON DELETE SET NULL,
    email VARCHAR(255),
    sucesso BOOLEAN NOT NULL,
    ip_address VARCHAR(45),
    user_agent TEXT,
    mensagem TEXT,
    criado_em TIMESTAMP DEFAULT NOW()
);

-- 4. Criar índices para performance
CREATE INDEX IF NOT EXISTS idx_admins_email ON admins(email);
CREATE INDEX IF NOT EXISTS idx_admins_ativo ON admins(ativo);

-- 5. FUNÇÃO PRINCIPAL: verificar_login
-- Esta função é chamada quando alguém tenta fazer login
CREATE OR REPLACE FUNCTION verificar_login(p_email VARCHAR, p_senha TEXT)
RETURNS TABLE (
    sucesso BOOLEAN,
    id UUID,
    email VARCHAR,
    nome VARCHAR,
    supabase_url TEXT,
    supabase_anon_key TEXT
) AS $$
DECLARE
    v_admin RECORD;
BEGIN
    -- Buscar cliente pelo email
    SELECT * INTO v_admin
    FROM admins
    WHERE admins.email = p_email
    AND ativo = true;
    
    -- Se não encontrou ou senha errada, retornar falso
    IF v_admin IS NULL OR v_admin.senha != crypt(p_senha, v_admin.senha) THEN
        RETURN QUERY SELECT false, NULL::UUID, NULL::VARCHAR, NULL::VARCHAR, NULL::TEXT, NULL::TEXT;
        RETURN;
    END IF;
    
    -- Atualizar último acesso
    UPDATE admins
    SET ultimo_acesso = NOW(),
        atualizado_em = NOW()
    WHERE admins.id = v_admin.id;
    
    -- Retornar dados do cliente
    RETURN QUERY SELECT 
        true,
        v_admin.id,
        v_admin.email,
        v_admin.nome,
        v_admin.supabase_url,
        v_admin.supabase_anon_key;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- 6. Função auxiliar para gerar hash de senha
CREATE OR REPLACE FUNCTION hash_senha(p_senha TEXT)
RETURNS TEXT AS $$
BEGIN
    RETURN crypt(p_senha, gen_salt('bf', 10));
END;
$$ LANGUAGE plpgsql;
```

**Clique em "RUN" (ou Ctrl+Enter)**

✅ Você deve ver: "Success. No rows returned"

---

### **PASSO 3: Criar um Novo Cliente**

Agora você tem **2 opções**:

#### **OPÇÃO A: Criar direto com SQL (RECOMENDADO)**

No Replit, execute este comando para gerar o hash da senha:

```bash
node criar-senha-hash.js SENHA_DO_CLIENTE
```

**Exemplo:**
```bash
node criar-senha-hash.js minhasenha123
```

**Você vai receber:**
```
🔐 Gerando hash bcrypt...

✅ Hash gerado com sucesso!

📋 Copie este hash e atualize a coluna "senha" no Supabase:

$2b$10$ABC123XYZ...

📝 SQL para inserir no Supabase:
INSERT INTO admins (email, senha, nome, ativo)
VALUES ('cliente@email.com', '$2b$10$ABC123XYZ...', 'Nome do Cliente', true);
```

**Copie o SQL gerado e execute no Supabase SQL Editor!**

#### **OPÇÃO B: Criar via Table Editor (MAS precisa atualizar a senha depois)**

1. No Supabase, clique em **Table Editor**
2. Selecione a tabela `admins`
3. Clique em **Insert row**
4. Preencha:
   - `email`: email@cliente.com
   - `senha`: **DEIXE EM BRANCO POR ENQUANTO**
   - `nome`: Nome do Cliente
   - `ativo`: true (marcado)
   - `supabase_url`: NULL (ou URL do Supabase do cliente)
   - `supabase_anon_key`: NULL (ou chave do cliente)
5. Clique em **Save**

**Agora você PRECISA atualizar a senha:**

No Replit:
```bash
node criar-senha-hash.js senha_do_cliente
```

No Supabase SQL Editor:
```sql
UPDATE admins 
SET senha = '$2b$10$HASH_GERADO_AQUI' 
WHERE email = 'email@cliente.com';
```

---

### **PASSO 4: Testar o Login**

1. Abra o sistema (sua aplicação Replit)
2. Você verá a tela de login
3. Digite:
   - **Email:** email@cliente.com
   - **Senha:** senha_do_cliente (a senha original, NÃO o hash)
4. Clique em **Entrar no Sistema**

✅ Se tudo estiver correto, você será redirecionado para o dashboard!

---

## 🔍 Verificar se está funcionando

### Ver logs de tentativas de login

```sql
SELECT * FROM logs_acesso 
ORDER BY criado_em DESC 
LIMIT 10;
```

Você verá:
- ✅ `sucesso = true` → Login funcionou
- ❌ `sucesso = false` → Senha errada ou email não existe

### Ver todos os clientes ativos

```sql
SELECT 
    email,
    nome,
    ativo,
    ultimo_acesso,
    criado_em
FROM admins
WHERE ativo = true
ORDER BY criado_em DESC;
```

---

## 📝 Exemplos Práticos

### Exemplo 1: Criar cliente "João Silva"

**No Replit:**
```bash
node criar-senha-hash.js joao2025
```

**No Supabase SQL Editor:**
```sql
INSERT INTO admins (email, senha, nome, ativo)
VALUES (
    'joao.silva@empresa.com',
    '$2b$10$pB06aB20wXBsT0w63JMpwewDWdFoJudreWJ8OhatO891vbK8SGDkW',
    'João Silva',
    true
);
```

**Login:**
- Email: joao.silva@empresa.com
- Senha: joao2025

---

### Exemplo 2: Cliente com Supabase próprio

**No Replit:**
```bash
node criar-senha-hash.js maria2025
```

**No Supabase SQL Editor:**
```sql
INSERT INTO admins (email, senha, nome, ativo, supabase_url, supabase_anon_key)
VALUES (
    'maria@clinica.com',
    '$2b$10$ABC123...',
    'Maria - Clínica Saúde',
    true,
    'https://abc123.supabase.co',
    'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...'
);
```

**Login:**
- Email: maria@clinica.com
- Senha: maria2025
- Sistema automaticamente conecta no Supabase dela!

---

### Exemplo 3: Desativar um cliente (sem deletar)

```sql
UPDATE admins 
SET ativo = false 
WHERE email = 'cliente@antigo.com';
```

O cliente não consegue mais fazer login, mas os dados ficam guardados.

---

### Exemplo 4: Atualizar senha de um cliente

**No Replit:**
```bash
node criar-senha-hash.js nova_senha_2025
```

**No Supabase SQL Editor:**
```sql
UPDATE admins 
SET senha = '$2b$10$NOVO_HASH_AQUI',
    atualizado_em = NOW()
WHERE email = 'cliente@email.com';
```

---

## ❓ Perguntas Frequentes

### Por que preciso usar hash bcrypt?

**Segurança!** Se alguém invadir seu banco de dados, não consegue ver as senhas reais.

❌ **ERRADO:** `senha: "123456"` (texto puro)  
✅ **CORRETO:** `senha: "$2b$10$pB06aB20..."` (hash bcrypt)

### Posso criar clientes direto no Table Editor?

Sim, mas você SEMPRE precisa atualizar a senha depois com o hash bcrypt.

### O que acontece se eu colocar senha sem hash?

O login NÃO vai funcionar! O sistema sempre compara usando bcrypt.

### Preciso reiniciar o servidor quando adiciono cliente?

**NÃO!** O sistema verifica a tabela `admins` a cada tentativa de login.

### Como sei se o cliente está ativo?

Execute este SQL:
```sql
SELECT email, nome, ativo, ultimo_acesso 
FROM admins 
WHERE email = 'cliente@email.com';
```

### O cliente esqueceu a senha, como resetar?

1. Gere novo hash: `node criar-senha-hash.js nova_senha`
2. Atualize no Supabase:
```sql
UPDATE admins 
SET senha = '$2b$10$NOVO_HASH',
    atualizado_em = NOW()
WHERE email = 'cliente@email.com';
```

---

## 🎯 Resumo do Fluxo Completo

```
1. Cliente quer acessar o sistema
   ↓
2. Você gera hash da senha: node criar-senha-hash.js senha123
   ↓
3. Você executa SQL no Supabase para criar/atualizar cliente
   ↓
4. Cliente acessa a aplicação e faz login
   ↓
5. Sistema verifica no SEU Supabase (Owner)
   ↓
6. Se correto, sistema conecta no Supabase do cliente (se tiver)
   ↓
7. Cliente acessa o dashboard!
```

---

## 🆘 Troubleshooting

### "Email ou senha incorretos"

**Verifique:**
1. Email está correto (sem espaços extras)
2. Senha tem hash bcrypt (começa com `$2b$10$`)
3. Cliente está ativo (`ativo = true`)

**SQL para verificar:**
```sql
SELECT email, nome, ativo, LEFT(senha, 10) as senha_inicio
FROM admins
WHERE email = 'cliente@email.com';
```

Se `senha_inicio` NÃO for `$2b$10$`, a senha está errada!

### "Erro ao processar login"

Verifique se a função `verificar_login` existe:
```sql
SELECT routine_name 
FROM information_schema.routines 
WHERE routine_name = 'verificar_login';
```

Se não retornar nada, execute o SQL do PASSO 2 novamente.

### Cliente criado mas não consegue logar

Execute este teste no SQL Editor:
```sql
SELECT verificar_login('cliente@email.com', 'senha_dele');
```

Se retornar `sucesso = false`, a senha está errada.

---

## 📞 Precisa de Ajuda?

Verifique os logs no Replit para ver erros detalhados:
- Abra o console do workflow "Dev Server"
- Procure por mensagens de erro em vermelho

---

**✅ Pronto! Agora você sabe criar e gerenciar clientes no sistema!**
