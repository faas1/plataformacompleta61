-- 🔧 CORREÇÃO: Remover funções duplicadas e criar a correta

-- 1. REMOVER todas as versões da função verificar_login
DROP FUNCTION IF EXISTS verificar_login(VARCHAR, TEXT);
DROP FUNCTION IF EXISTS verificar_login(VARCHAR, VARCHAR);
DROP FUNCTION IF EXISTS public.verificar_login(VARCHAR, TEXT);
DROP FUNCTION IF EXISTS public.verificar_login(VARCHAR, VARCHAR);

-- 2. CRIAR a função correta (única versão)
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
    -- Buscar admin pelo email
    SELECT * INTO v_admin
    FROM admins
    WHERE admins.email = p_email
    AND ativo = true;
    
    -- Se não encontrou ou senha inválida
    IF v_admin IS NULL OR v_admin.senha != crypt(p_senha, v_admin.senha) THEN
        RETURN QUERY SELECT false, NULL::UUID, NULL::VARCHAR, NULL::VARCHAR, NULL::TEXT, NULL::TEXT;
        RETURN;
    END IF;
    
    -- Atualizar último acesso
    UPDATE admins
    SET ultimo_acesso = NOW(),
        atualizado_em = NOW()
    WHERE admins.id = v_admin.id;
    
    -- Retornar dados do admin
    RETURN QUERY SELECT 
        true,
        v_admin.id,
        v_admin.email,
        v_admin.nome,
        v_admin.supabase_url,
        v_admin.supabase_anon_key;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- ✅ Função corrigida! Agora teste o login novamente.
