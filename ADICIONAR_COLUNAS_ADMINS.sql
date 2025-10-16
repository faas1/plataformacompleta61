-- 🔧 ADICIONAR colunas faltantes na tabela admins

-- Verificar e adicionar coluna atualizado_em
DO $$ 
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns 
        WHERE table_name = 'admins' AND column_name = 'atualizado_em'
    ) THEN
        ALTER TABLE admins ADD COLUMN atualizado_em TIMESTAMP DEFAULT NOW();
    END IF;
END $$;

-- Verificar e adicionar coluna criado_em
DO $$ 
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns 
        WHERE table_name = 'admins' AND column_name = 'criado_em'
    ) THEN
        ALTER TABLE admins ADD COLUMN criado_em TIMESTAMP DEFAULT NOW();
    END IF;
END $$;

-- Verificar e adicionar coluna ultimo_acesso
DO $$ 
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns 
        WHERE table_name = 'admins' AND column_name = 'ultimo_acesso'
    ) THEN
        ALTER TABLE admins ADD COLUMN ultimo_acesso TIMESTAMP;
    END IF;
END $$;

-- Verificar e adicionar coluna supabase_url
DO $$ 
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns 
        WHERE table_name = 'admins' AND column_name = 'supabase_url'
    ) THEN
        ALTER TABLE admins ADD COLUMN supabase_url TEXT;
    END IF;
END $$;

-- Verificar e adicionar coluna supabase_anon_key
DO $$ 
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns 
        WHERE table_name = 'admins' AND column_name = 'supabase_anon_key'
    ) THEN
        ALTER TABLE admins ADD COLUMN supabase_anon_key TEXT;
    END IF;
END $$;

-- Criar trigger para atualizar atualizado_em automaticamente
CREATE OR REPLACE FUNCTION atualizar_timestamp()
RETURNS TRIGGER AS $$
BEGIN
    NEW.atualizado_em = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

DROP TRIGGER IF EXISTS trigger_atualizar_admins ON admins;
CREATE TRIGGER trigger_atualizar_admins
    BEFORE UPDATE ON admins
    FOR EACH ROW
    EXECUTE FUNCTION atualizar_timestamp();

-- Verificar estrutura final
SELECT column_name, data_type 
FROM information_schema.columns 
WHERE table_name = 'admins' 
ORDER BY ordinal_position;

-- ✅ Colunas adicionadas! Agora teste o login novamente.
