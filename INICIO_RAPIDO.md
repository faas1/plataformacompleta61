# 🚀 INÍCIO RÁPIDO - NEXUS Intelligence

## ✅ Sistema Configurado e Funcionando!

Seu projeto **NEXUS Intelligence** está **100% operacional** no Replit!

---

## 🔐 **Login Atual**

### **Credenciais de Acesso:**

```
📧 Email:  admin@nexus.com
🔑 Senha:  nexus2025
```

**👉 Acesse agora:** Clique no botão "Entrar no Sistema" na tela de login!

---

## 🎯 **O Que Está Funcionando**

✅ **Servidor rodando** na porta 5000  
✅ **Login NEXUS Intelligence** com design premium  
✅ **Banco de dados PostgreSQL** configurado  
✅ **PWA** habilitado (pode instalar como app)  
✅ **Modo mock data** (não precisa de Supabase para começar)  

---

## 👥 **Como Criar Novos Usuários**

### **Método 1: Script Interativo**
```bash
node criar-usuario.js
```

### **Método 2: Linha de Comando (Rápido)**
```bash
bash criar-usuario-rapido.sh "email@exemplo.com" "senha123" "Nome" "Empresa"
```

### **Exemplo Prático:**
```bash
bash criar-usuario-rapido.sh \
  "joao@empresa.com" \
  "senha123" \
  "João Silva" \
  "Minha Empresa"
```

📚 **Guia completo:** `GUIA_CRIAR_USUARIOS.md`

---

## 📁 **Estrutura do Projeto**

```
├── src/              # Frontend React
├── server/           # Backend Express
├── shared/           # Código compartilhado
├── .env              # Configurações do usuário atual
└── criar-usuario.*   # Scripts para criar usuários
```

---

## 🔄 **Comandos Úteis**

```bash
# Iniciar servidor
npm run dev

# Ver usuário atual
cat .env | grep CLIENT_LOGIN

# Criar novo usuário
bash criar-usuario-rapido.sh EMAIL SENHA NOME

# Verificar banco de dados
npm run db:push
```

---

## 🆘 **Solução Rápida de Problemas**

### **Problema: "Login não funciona"**
```bash
# Verifique o arquivo .env
cat .env

# Recrie o usuário
bash criar-usuario-rapido.sh "admin@nexus.com" "nexus2025" "Admin"

# Reinicie o servidor
npm run dev
```

### **Problema: "Página não carrega"**
1. Verifique se o workflow "Dev Server" está rodando
2. Acesse a URL do Replit (botão verde "Open website")

---

## 📊 **Próximos Passos (Opcional)**

### **1. Configurar Supabase** (para dados reais)
- Crie conta no [Supabase](https://supabase.com)
- Configure URL e Anon Key em `/configuracoes`

### **2. Configurar Pluggy** (para Open Banking)
- Acesse `/faturamento` → Configurações
- Adicione Client ID e Secret do [Pluggy](https://pluggy.ai)

### **3. Fazer Deploy**
- Clique em **"Deploy"** no Replit
- Seu app estará online com URL pública!

---

## 📚 **Documentação Completa**

- 📖 **Guia de Usuários:** `GUIA_CRIAR_USUARIOS.md`
- 📘 **Documentação Técnica:** `replit.md`
- 🔧 **Setup Zero Créditos:** `GUIA_ZERO_CREDITOS.md`

---

## 🎉 **Pronto para Usar!**

### **O que você pode fazer agora:**

1. ✅ **Fazer login** com admin@nexus.com / nexus2025
2. ✅ **Explorar o dashboard** executivo
3. ✅ **Criar novos usuários** pelo terminal
4. ✅ **Configurar integrações** (opcional)
5. ✅ **Fazer deploy** quando estiver pronto

---

**💡 Dica:** Este projeto funciona 100% sem configurações externas. As integrações (Supabase, Pluggy, etc.) são opcionais!

---

**🏆 Sistema importado e configurado com sucesso!**  
**✨ Zero créditos gastos na configuração!**
