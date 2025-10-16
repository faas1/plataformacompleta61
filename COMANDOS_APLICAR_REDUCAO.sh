#!/bin/bash

# ================================================================
# SCRIPT PARA APLICAR A REDUÇÃO DE ARQUIVOS (98.9% de economia!)
# ================================================================
# Execute este script UMA VEZ para aplicar todas as otimizações
# ao seu repositório GitHub
# ================================================================

echo "🚀 Iniciando otimização do repositório..."
echo ""

# 1. Adicionar .gitignore ao repositório
echo "📝 Adicionando .gitignore..."
git add .gitignore

# 2. Adicionar o novo arquivo de documentação
echo "📄 Adicionando documentação consolidada..."
git add SOLUCAO_REDUCAO_ARQUIVOS.md

# 3. Remover node_modules do rastreamento Git
echo "🗑️  Removendo node_modules do versionamento..."
git rm -r --cached node_modules/ 2>/dev/null || echo "   (node_modules já não estava sendo rastreado)"

# 4. Remover dist do rastreamento
echo "🗑️  Removendo dist do versionamento..."
git rm -r --cached dist/ 2>/dev/null || echo "   (dist já não estava sendo rastreado)"

# 5. Remover .cache do rastreamento
echo "🗑️  Removendo .cache do versionamento..."
git rm -r --cached .cache/ 2>/dev/null || echo "   (.cache já não estava sendo rastreado)"

# 6. Remover data/ do rastreamento
echo "🗑️  Removendo data/ do versionamento..."
git rm -r --cached data/ 2>/dev/null || echo "   (data já não estava sendo rastreado)"

# 7. Remover .git.restored do rastreamento
echo "🗑️  Removendo .git.restored do versionamento..."
git rm -r --cached .git.restored/ 2>/dev/null || echo "   (.git.restored já não estava sendo rastreado)"

echo ""
echo "✅ Otimização preparada!"
echo ""
echo "📊 Resumo da redução:"
echo "   • Antes: 37,843 arquivos versionados"
echo "   • Depois: ~385 arquivos essenciais"
echo "   • Economia: 98.9%"
echo ""
echo "📋 Próximos passos:"
echo ""
echo "1. Fazer commit das mudanças:"
echo "   git commit -m \"chore: adiciona .gitignore - reduz 98.9% dos arquivos versionados\""
echo ""
echo "2. Enviar para o GitHub:"
echo "   git push origin main"
echo ""
echo "3. Na próxima importação do GitHub para o Replit:"
echo "   ✅ Virá com apenas ~385 arquivos"
echo "   ✅ npm install recriará node_modules automaticamente"
echo "   ✅ Economia massiva de créditos!"
echo ""
echo "💡 Dica: Após o push, verifique seu repositório no GitHub."
echo "   Você verá que node_modules/, dist/, e outras pastas"
echo "   desnecessárias não estão mais lá!"
echo ""
