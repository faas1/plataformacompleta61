-- 🔐 SQL COMPLETO PARA SUPABASE OWNER (Sistema de Autenticação)
-- Execute este SQL inteiro no SQL Editor do seu Supabase Principal

-- 1. Habilitar extensão para criptografia
CREATE EXTENSION IF NOT EXISTS pgcrypto;

-- 2. Criar tabela admins (se não existir)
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

-- 3. Criar tabela logs_acesso (se não existir)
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

-- 4. Criar índices
CREATE INDEX IF NOT EXISTS idx_admins_email ON admins(email);
CREATE INDEX IF NOT EXISTS idx_admins_ativo ON admins(ativo);
CREATE INDEX IF NOT EXISTS idx_logs_admin_id ON logs_acesso(admin_id);

-- 5. FUNÇÃO PRINCIPAL: verificar_login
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
    SET ultimo_acesso = NOW(),
        atualizado_em = NOW()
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

-- 6. Função auxiliar para gerar hash
CREATE OR REPLACE FUNCTION hash_senha(p_senha TEXT)
RETURNS TEXT AS $$
BEGIN
    RETURN crypt(p_senha, gen_salt('bf', 10));
END;
$$ LANGUAGE plpgsql;

-- 7. Atualizar a senha do cliente email23@teste.com
UPDATE admins 
SET senha = '$2b$10$pB06aB20wXBsT0w63JMpwewDWdFoJudreWJ8OhatO891vbK8SGDkW' 
WHERE email = 'email23@teste.com';

-- ✅ Pronto! Agora o login deve funcionar
