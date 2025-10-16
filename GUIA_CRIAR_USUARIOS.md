# 🔐 Guia para Criar Usuários - NEXUS Intelligence

## ✨ Resumo Rápido

Você tem **2 scripts prontos** para criar usuários pelo terminal **SEM GASTAR CRÉDITOS**! 

---

## 📝 Como Criar Usuários

### **Opção 1: Script Interativo** (Recomendado para iniciantes)

```bash
node criar-usuario.js
```

O script vai perguntar:
- 📧 **Email** do usuário
- 🔑 **Senha** 
- 👤 **Nome** completo
- 🏢 **Empresa** (opcional)

### **Opção 2: Script Rápido** (Uma linha de comando)

```bash
bash criar-usuario-rapido.sh EMAIL SENHA NOME "EMPRESA"
```

**Exemplo:**
```bash
bash criar-usuario-rapido.sh "joao@empresa.com" "senha123" "João Silva" "Minha Empresa"
```

---

## 🎯 Exemplo Atual

**Usuário criado e configurado:**

```
📧 Email: admin@nexus.com
🔑 Senha: nexus2025
👤 Nome: Administrador NEXUS
🏢 Empresa: NEXUS Intelligence
```

✅ **Este usuário JÁ ESTÁ FUNCIONANDO!** Pode fazer login agora!

---

## 🚀 Como Funciona

1. **Você executa o script** no terminal
2. **Script gera o hash bcrypt** da senha (seguro)
3. **Cria arquivo `.env`** com as configurações
4. **Reinicia o servidor** automaticamente
5. **Pronto!** Pode fazer login imediatamente

---

## 🔄 Criar Mais Usuários

### Para criar um novo usuário:

```bash
bash criar-usuario-rapido.sh "maria@empresa.com" "senha456" "Maria Santos" "NEXUS Corp"
```

**IMPORTANTE:** O sistema suporta apenas **UM usuário por vez** no modo simples. Para criar um novo:

1. Execute o script com os dados do novo usuário
2. O arquivo `.env` será sobrescrito
3. Reinicie o servidor: `npm run dev`

### Para ter múltiplos usuários:

Use o **Sistema Supabase** (mais avançado):
- Execute: `bash import-zero-creditos.sh`
- Configure o Supabase (veja GUIA_ZERO_CREDITOS.md)
- Crie usuários no banco Supabase

---

## 📂 Arquivos Criados

Quando você cria um usuário, o script gera:

1. **`.env`** - Configurações do usuário atual
2. **`.env.USUARIO`** - Backup com nome do usuário
3. **`usuario_EMAIL.json`** - Dados completos do usuário

**Exemplo:**
```
.env
.env.admin
usuario_admin_at_nexus_com.json
```

---

## 🛡️ Segurança

### ✅ O que é seguro:

- ✅ Senhas são hasheadas com **bcrypt** (10 rounds)
- ✅ Mesmo algoritmo usado em sistemas bancários
- ✅ Hash é diferente mesmo para senhas iguais
- ✅ Impossível reverter o hash para descobrir a senha

### ⚠️ Importante:

- 🔒 **NUNCA** compartilhe o arquivo `.env`
- 🔒 **NUNCA** commite `.env` no Git (já está no .gitignore)
- 🔒 Use senhas fortes (mínimo 8 caracteres)

---

## 🔍 Verificar Usuário Atual

```bash
cat .env | grep CLIENT_LOGIN
```

Vai mostrar:
```
CLIENT_LOGIN_EMAIL=admin@nexus.com
CLIENT_LOGIN_PASSWORD_HASH=$2b$10$...
CLIENT_USER_NAME=Administrador NEXUS
```

---

## 🆘 Solução de Problemas

### Problema: "Login inválido"

**Solução:**
```bash
# 1. Verifique se o .env existe
cat .env

# 2. Recrie o usuário
bash criar-usuario-rapido.sh "seu@email.com" "suasenha" "Seu Nome"

# 3. Reinicie o servidor
npm run dev
```

### Problema: "Senha não funciona"

**Solução:**
- Certifique-se de usar a senha EXATA que você digitou ao criar
- Senhas são case-sensitive (maiúsculas/minúsculas importam)
- Não pode ter espaços antes ou depois

---

## 📚 Mais Informações

- **Sistema completo:** Veja `GUIA_ZERO_CREDITOS.md`
- **Supabase:** Veja `README_IMPORTACAO.md`
- **Documentação:** Veja `replit.md`

---

## ✨ Dicas Práticas

### Criar usuário para cliente:

```bash
bash criar-usuario-rapido.sh \
  "cliente@empresa.com" \
  "SenhaSegura123!" \
  "Nome do Cliente" \
  "Empresa do Cliente"
```

### Criar usuário de teste:

```bash
bash criar-usuario-rapido.sh \
  "teste@teste.com" \
  "teste123" \
  "Usuário Teste" \
  "Testes"
```

### Criar seu próprio usuário:

```bash
bash criar-usuario-rapido.sh \
  "seu.email@gmail.com" \
  "SuaSenhaForte123" \
  "Seu Nome Completo" \
  "Sua Empresa"
```

---

**🎉 Pronto! Agora você pode criar usuários ilimitados pelo terminal!**

💡 **Dica:** Salve este guia para referência futura!
