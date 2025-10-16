# ⚡ Guia Rápido: Criar Cliente em 3 Passos

## 🎯 RESUMO: O que você precisa fazer

Seu Supabase guarda os logins de TODOS os clientes.  
Cada cliente precisa ter a **senha em hash bcrypt**, não em texto puro.

---

## 📋 MÉTODO RÁPIDO (Recomendado)

### 1️⃣ No Replit: Gere o hash da senha

```bash
node criar-senha-hash.js SENHA_DO_CLIENTE
```

**Exemplo:**
```bash
node criar-senha-hash.js senha123
```

**Resultado:**
```
✅ Hash gerado com sucesso!

$2b$10$pB06aB20wXBsT0w63JMpwewDWdFoJudreWJ8OhatO891vbK8SGDkW
```

### 2️⃣ No Supabase: Execute o SQL

Acesse: https://app.supabase.com/ → Seu Projeto → **SQL Editor**

Cole e execute:

```sql
INSERT INTO admins (email, senha, nome, ativo)
VALUES (
    'cliente@email.com',
    '$2b$10$COLE_O_HASH_AQUI',
    'Nome do Cliente',
    true
);
```

### 3️⃣ Teste o login

Acesse sua aplicação e faça login com:
- **Email:** cliente@email.com
- **Senha:** SENHA_DO_CLIENTE (a senha original, não o hash)

✅ **Pronto!**

---

## 🔧 SETUP INICIAL (Execute apenas 1 vez)

Se você nunca executou o SQL de setup, execute este código no **SQL Editor** do Supabase:

```sql
-- Habilitar criptografia
CREATE EXTENSION IF NOT EXISTS pgcrypto;

-- Criar função de login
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
    SELECT * INTO v_admin
    FROM admins
    WHERE admins.email = p_email
    AND ativo = true;
    
    IF v_admin IS NULL OR v_admin.senha != crypt(p_senha, v_admin.senha) THEN
        RETURN QUERY SELECT false, NULL::UUID, NULL::VARCHAR, NULL::VARCHAR, NULL::TEXT, NULL::TEXT;
        RETURN;
    END IF;
    
    UPDATE admins
    SET ultimo_acesso = NOW()
    WHERE admins.id = v_admin.id;
    
    RETURN QUERY SELECT 
        true,
        v_admin.id,
        v_admin.email,
        v_admin.nome,
        v_admin.supabase_url,
        v_admin.supabase_anon_key;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;
```

---

## 🔄 ATUALIZAR SENHA DE CLIENTE EXISTENTE

Seu cliente `email23@teste.com` já existe mas a senha está sem hash.

**1. Gere o hash:**
```bash
node criar-senha-hash.js senha123
```

**2. Atualize no Supabase:**
```sql
UPDATE admins 
SET senha = '$2b$10$pB06aB20wXBsT0w63JMpwewDWdFoJudreWJ8OhatO891vbK8SGDkW' 
WHERE email = 'email23@teste.com';
```

**3. Teste o login:**
- Email: email23@teste.com
- Senha: senha123

---

## ✅ Checklist

- [ ] Executei o SQL de setup no Supabase (apenas 1 vez)
- [ ] Gerei o hash da senha com `node criar-senha-hash.js`
- [ ] Executei o INSERT ou UPDATE no Supabase
- [ ] Testei o login na aplicação

---

## 🆘 Problemas Comuns

| Problema | Solução |
|----------|---------|
| "Email ou senha incorretos" | Verifique se a senha tem hash bcrypt (`$2b$10$...`) |
| "Erro ao processar login" | Execute o SQL de setup no Supabase |
| Cliente não consegue logar | Verifique se `ativo = true` na tabela |
| Senha em texto puro | Use `node criar-senha-hash.js` e atualize |

---

## 📚 Documentação Completa

Para mais detalhes, veja: **GUIA_CRIAR_CLIENTES.md**

---

**✅ É só isso! Simples e rápido!**
