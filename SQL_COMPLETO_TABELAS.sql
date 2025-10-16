-- ========================================
-- SQL COMPLETO - TODAS AS TABELAS
-- ========================================
-- Cole este arquivo inteiro no Database → Query do Replit
-- Tempo de execução: ~30 segundos

-- ========================================
-- TABELAS WORKSPACE (Supabase/PostgreSQL)
-- ========================================

CREATE TABLE IF NOT EXISTS workspace_pages (
  id VARCHAR PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id VARCHAR,
  client_id VARCHAR,
  title TEXT NOT NULL,
  icon TEXT,
  cover_image TEXT,
  content JSONB,
  properties JSONB,
  parent_id VARCHAR,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS workspace_databases (
  id VARCHAR PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id VARCHAR,
  client_id VARCHAR,
  name TEXT NOT NULL,
  icon TEXT,
  description TEXT,
  columns JSONB,
  rows JSONB,
  views JSONB,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS workspace_boards (
  id VARCHAR PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id VARCHAR,
  client_id VARCHAR,
  name TEXT NOT NULL,
  description TEXT,
  lists JSONB,
  cards JSONB,
  labels JSONB,
  members JSONB,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

-- ========================================
-- TABELAS BILLING/PLUGGY (PostgreSQL Local)
-- ========================================

CREATE TABLE IF NOT EXISTS pluggy_config (
  id SERIAL PRIMARY KEY,
  client_id TEXT NOT NULL,
  client_secret TEXT NOT NULL,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS pluggy_items (
  id TEXT PRIMARY KEY,
  connector_id INTEGER NOT NULL,
  connector_name TEXT NOT NULL,
  status TEXT NOT NULL,
  execution_status TEXT NOT NULL,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS cached_transactions (
  id TEXT PRIMARY KEY,
  item_id TEXT NOT NULL,
  account_id TEXT NOT NULL,
  description TEXT,
  amount DECIMAL(15, 2) NOT NULL,
  date TEXT NOT NULL,
  type TEXT,
  category TEXT,
  category_id TEXT,
  merchant JSONB,
  credit_card_metadata JSONB,
  balance DECIMAL(15, 2),
  operation_category TEXT,
  source TEXT DEFAULT 'transaction',
  bill_id TEXT,
  raw_data JSONB NOT NULL,
  created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS cached_invoices (
  id TEXT PRIMARY KEY,
  item_id TEXT NOT NULL,
  account_id TEXT NOT NULL,
  due_date TEXT,
  total_amount DECIMAL(15, 2),
  line_items_count INTEGER,
  raw_data JSONB NOT NULL,
  created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS cache_metadata (
  item_id TEXT PRIMARY KEY,
  last_sync TIMESTAMP DEFAULT NOW(),
  total_accounts INTEGER,
  total_transactions INTEGER,
  total_invoices INTEGER,
  period_start TEXT,
  period_end TEXT,
  raw_stats JSONB,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS attachments (
  id VARCHAR PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id TEXT,
  type TEXT DEFAULT 'receipt',
  file_name TEXT NOT NULL,
  file_url TEXT NOT NULL,
  file_size INTEGER,
  mime_type TEXT,
  category TEXT,
  amount DECIMAL(15, 2),
  date TEXT,
  description TEXT,
  metadata JSONB,
  status TEXT DEFAULT 'active',
  processing_status TEXT,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS transaction_attachments (
  id SERIAL PRIMARY KEY,
  transaction_id TEXT NOT NULL,
  attachment_id VARCHAR NOT NULL,
  link_type TEXT DEFAULT 'manual',
  confidence DECIMAL(3, 2),
  created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS supabase_config (
  id SERIAL PRIMARY KEY,
  supabase_url TEXT NOT NULL,
  supabase_anon_key TEXT NOT NULL,
  supabase_bucket TEXT DEFAULT 'receipts',
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS n8n_config (
  id SERIAL PRIMARY KEY,
  webhook_url TEXT NOT NULL,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS files (
  id VARCHAR PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id TEXT,
  file_name TEXT NOT NULL,
  file_url TEXT NOT NULL,
  file_size INTEGER,
  mime_type TEXT,
  category TEXT,
  amount DECIMAL(15, 2),
  date TEXT,
  description TEXT,
  n8n_processed TEXT DEFAULT 'pending',
  n8n_data JSONB,
  storage_type TEXT DEFAULT 'base64',
  supabase_path TEXT,
  status TEXT DEFAULT 'active',
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

-- ========================================
-- VERIFICAÇÃO FINAL
-- ========================================

-- Liste todas as tabelas criadas
SELECT 
  table_name,
  (SELECT COUNT(*) FROM information_schema.columns WHERE table_name = t.table_name) as num_columns
FROM information_schema.tables t
WHERE table_schema = 'public'
ORDER BY table_name;

-- Resultado esperado: 13 tabelas
-- attachments, cache_metadata, cached_invoices, cached_transactions,
-- files, n8n_config, pluggy_config, pluggy_items, supabase_config,
-- transaction_attachments, workspace_boards, workspace_databases, workspace_pages
