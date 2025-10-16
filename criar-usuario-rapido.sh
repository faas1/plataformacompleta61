#!/bin/bash

# 🚀 Script Rápido para Criar Usuário - NEXUS Intelligence
# USO: bash criar-usuario-rapido.sh EMAIL SENHA NOME

if [ "$#" -lt 3 ]; then
    echo "❌ Erro: Forneça email, senha e nome"
    echo ""
    echo "📖 USO:"
    echo "  bash criar-usuario-rapido.sh EMAIL SENHA NOME [EMPRESA]"
    echo ""
    echo "📝 EXEMPLO:"
    echo "  bash criar-usuario-rapido.sh admin@nexus.com minhasenha123 \"João Silva\" \"NEXUS Corp\""
    exit 1
fi

EMAIL=$1
SENHA=$2
NOME=$3
EMPRESA=${4:-"Sua Empresa"}

echo ""
echo "🔐 === CRIANDO USUÁRIO - NEXUS Intelligence ==="
echo ""
echo "📧 Email: $EMAIL"
echo "👤 Nome: $NOME"
echo "🏢 Empresa: $EMPRESA"
echo ""
echo "⏳ Gerando hash da senha..."

# Gerar hash usando Node.js
HASH=$(node -e "const bcrypt = require('bcryptjs'); bcrypt.hash('$SENHA', 10).then(hash => console.log(hash));")

echo ""
echo "✅ Usuário criado com sucesso!"
echo ""
echo "📋 === CREDENCIAIS DE LOGIN ==="
echo "Email: $EMAIL"
echo "Senha: $SENHA"
echo ""
echo "🔑 Hash: $HASH"
echo ""

# Salvar em arquivo .env local
ENV_FILE=".env.${EMAIL%%@*}"
cat > "$ENV_FILE" << EOF
# === CONFIGURAÇÃO DE LOGIN - $EMAIL ===
CLIENT_LOGIN_EMAIL=$EMAIL
CLIENT_LOGIN_PASSWORD_HASH=$HASH
CLIENT_USER_NAME=$NOME
CLIENT_COMPANY_NAME=$EMPRESA
CLIENT_PLAN_TYPE=pro
EOF

echo "💾 Configuração salva em: $ENV_FILE"
echo ""
echo "🚀 === PRÓXIMOS PASSOS ==="
echo ""
echo "1️⃣  ADICIONAR AO .env:"
echo "   cat $ENV_FILE >> .env"
echo ""
echo "2️⃣  OU adicionar aos Secrets do Replit:"
echo "   • CLIENT_LOGIN_EMAIL = $EMAIL"
echo "   • CLIENT_LOGIN_PASSWORD_HASH = $HASH"
echo "   • CLIENT_USER_NAME = $NOME"
echo "   • CLIENT_COMPANY_NAME = $EMPRESA"
echo ""
echo "3️⃣  Reiniciar o servidor (já vai funcionar automaticamente!)"
echo ""
echo "✨ Agora você pode fazer login com: $EMAIL / $SENHA"
echo ""
