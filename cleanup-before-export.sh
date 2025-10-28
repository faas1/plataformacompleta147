#!/bin/bash

echo "╔════════════════════════════════════════════════════════════╗"
echo "║  🧹 LIMPEZA PRÉ-EXPORT - OTIMIZAÇÃO DE CRÉDITOS          ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""

# Cores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Função para mostrar tamanho
show_size() {
  du -sh . | awk '{print $1}'
}

echo -e "${BLUE}📊 Tamanho ANTES da limpeza:${NC} $(show_size)"
echo ""

# 1. Remover node_modules
echo -e "${YELLOW}[1/5] Removendo node_modules...${NC}"
if [ -d "node_modules" ]; then
  SIZE_BEFORE=$(du -sh node_modules 2>/dev/null | awk '{print $1}')
  rm -rf node_modules/
  echo -e "${GREEN}✅ node_modules removido ($SIZE_BEFORE economizados)${NC}"
else
  echo -e "${BLUE}ℹ️  node_modules já não existe${NC}"
fi
echo ""

# 2. Remover backups do git
echo -e "${YELLOW}[2/5] Removendo backups do git (.git.backup*)...${NC}"
BACKUP_COUNT=$(find . -maxdepth 1 -name ".git.backup*" -type d 2>/dev/null | wc -l)
if [ $BACKUP_COUNT -gt 0 ]; then
  BACKUP_SIZE=$(du -shc .git.backup* 2>/dev/null | tail -1 | awk '{print $1}')
  rm -rf .git.backup*
  echo -e "${GREEN}✅ $BACKUP_COUNT backup(s) removido(s) ($BACKUP_SIZE economizados)${NC}"
else
  echo -e "${BLUE}ℹ️  Nenhum backup do git encontrado${NC}"
fi
echo ""

# 3. Remover arquivos de log
echo -e "${YELLOW}[3/5] Removendo arquivos de log...${NC}"
LOG_COUNT=$(find . -name "*.log" -type f 2>/dev/null | wc -l)
if [ $LOG_COUNT -gt 0 ]; then
  find . -name "*.log" -type f -delete 2>/dev/null
  echo -e "${GREEN}✅ $LOG_COUNT arquivo(s) .log removido(s)${NC}"
else
  echo -e "${BLUE}ℹ️  Nenhum arquivo .log encontrado${NC}"
fi
echo ""

# 4. Remover pasta dist se existir
echo -e "${YELLOW}[4/5] Removendo build artifacts (dist/)...${NC}"
if [ -d "dist" ]; then
  SIZE_DIST=$(du -sh dist 2>/dev/null | awk '{print $1}')
  rm -rf dist/
  echo -e "${GREEN}✅ dist/ removido ($SIZE_DIST economizados)${NC}"
else
  echo -e "${BLUE}ℹ️  dist/ não existe${NC}"
fi
echo ""

# 5. Limpar logs do /tmp
echo -e "${YELLOW}[5/5] Limpando arquivos temporários...${NC}"
if [ -d "/tmp/logs" ]; then
  rm -rf /tmp/logs/*
  echo -e "${GREEN}✅ Logs temporários removidos${NC}"
else
  echo -e "${BLUE}ℹ️  Nenhum log temporário encontrado${NC}"
fi
echo ""

# Mostrar resultado final
echo "╔════════════════════════════════════════════════════════════╗"
echo "║  ✨ LIMPEZA CONCLUÍDA                                     ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""
echo -e "${GREEN}📊 Tamanho DEPOIS da limpeza:${NC} $(show_size)"
echo ""
echo -e "${GREEN}✅ Projeto otimizado para export!${NC}"
echo ""
echo "🔍 Verificação do .gitignore:"
if [ -f ".gitignore" ]; then
  echo -e "${GREEN}✅ .gitignore existe${NC}"
  
  # Verificar se contém as entradas importantes
  if grep -q "node_modules" .gitignore; then
    echo -e "${GREEN}✅ node_modules está no .gitignore${NC}"
  else
    echo -e "${RED}⚠️  node_modules NÃO está no .gitignore${NC}"
  fi
else
  echo -e "${RED}⚠️  .gitignore NÃO existe - crie um!${NC}"
fi
echo ""
echo "📝 Próximos passos:"
echo "   1. Verifique o tamanho com: du -sh ."
echo "   2. Faça commit das mudanças (se necessário)"
echo "   3. Exporte para GitHub"
echo "   4. No novo Replit, rode: npm install && npm run db:push"
echo ""
echo -e "${BLUE}💡 Dica: Use 'Skip' (não Agent) ao importar para economizar créditos${NC}"
echo ""
