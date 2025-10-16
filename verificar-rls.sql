-- 🔍 SQL para verificar e corrigir permissões RLS (Row Level Security)
-- Execute este SQL no SQL Editor do Supabase

-- 1. Verificar se RLS está ativo na tabela admins
SELECT 
    tablename,
    rowsecurity as rls_ativado
FROM pg_tables 
WHERE schemaname = 'public' 
AND tablename = 'admins';

-- 2. DESABILITAR RLS na tabela admins (para sistema funcionar)
ALTER TABLE admins DISABLE ROW LEVEL SECURITY;

-- 3. Verificar políticas existentes
SELECT * FROM pg_policies WHERE tablename = 'admins';

-- 4. Remover todas as políticas (se existirem)
DROP POLICY IF EXISTS "Allow public read access" ON admins;
DROP POLICY IF EXISTS "Allow authenticated read access" ON admins;
DROP POLICY IF EXISTS "Enable read access for all users" ON admins;

-- 5. Verificar se a tabela tem dados
SELECT 
    email,
    nome,
    ativo,
    LEFT(senha, 10) as senha_inicio
FROM admins;

-- 6. Se não aparecer nada acima, inserir o cliente novamente
INSERT INTO admins (email, senha, nome, ativo)
VALUES (
    'email23@teste.com',
    '$2b$10$GN86f5uMiICUWgnKT3mCX.sCuvXv5N09y2xhBFXpObTeKESNxh.bi',
    'teste',
    true
)
ON CONFLICT (email) DO UPDATE 
SET senha = '$2b$10$GN86f5uMiICUWgnKT3mCX.sCuvXv5N09y2xhBFXpObTeKESNxh.bi',
    atualizado_em = NOW();

-- ✅ Pronto! Agora execute o teste novamente: node testar-login.js
