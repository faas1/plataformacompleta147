# 📋 GUIA DE INTEGRAÇÃO - PLATAFORMA DE FORMULÁRIOS

## 🎯 OBJETIVO

Este documento explica como integrar uma nova plataforma de formulários no projeto **SEM excluir ou modificar o Dashboard Executivo existente**.

---

## ⚠️ REGRAS CRÍTICAS DE PRESERVAÇÃO

### ❌ **NUNCA MODIFICAR ESTES ARQUIVOS:**

1. `src/pages/Dashboard.tsx` - Dashboard Executivo Original
2. `src/pages/DashboardPage.tsx` - Versão alternativa do Dashboard
3. `src/platforms/desktop/pages/DashboardPage.tsx` - Dashboard Desktop
4. `src/platforms/mobile/pages/DashboardPage.tsx` - Dashboard Mobile
5. `src/components/HeaderNavigation.tsx` - Menu Desktop
6. `src/components/mobile/BottomNav.tsx` - Menu Mobile
7. `src/platforms/desktop/DesktopApp.tsx` - Rotas Desktop (apenas ADICIONE, nunca remova)
8. `src/platforms/mobile/MobileApp.tsx` - Rotas Mobile (apenas ADICIONE, nunca remova)

### ✅ **ARQUIVOS PARA MODIFICAR (Integração da Plataforma):**

1. `src/platforms/desktop/pages/FormularioPage.tsx` - **SUBSTITUIR** com conteúdo da plataforma desktop
2. `src/platforms/mobile/pages/FormularioPage.tsx` - **SUBSTITUIR** com conteúdo da plataforma mobile

---

## 📁 ESTRUTURA DE ARQUIVOS RECOMENDADA

### Para adicionar sua plataforma de formulários:

```
src/
├── components/
│   ├── formulario/              # 👈 CRIAR esta pasta
│   │   ├── FormBuilder.tsx      # Construtor de formulários
│   │   ├── FormList.tsx         # Lista de formulários
│   │   ├── FormPreview.tsx      # Preview do formulário
│   │   ├── FormEditor.tsx       # Editor de formulários
│   │   ├── FormSubmissions.tsx  # Submissões/respostas
│   │   ├── FormAnalytics.tsx    # Análise de formulários
│   │   └── ... outros componentes
│   │
│   ├── ui/                      # ✅ USAR componentes existentes
│   │   ├── button.tsx
│   │   ├── card.tsx
│   │   ├── input.tsx
│   │   └── ... (47+ componentes prontos)
│   │
│   └── ... (outros componentes do dashboard - NÃO MODIFICAR)
│
├── platforms/
│   ├── desktop/
│   │   └── pages/
│   │       ├── DashboardPage.tsx       # ❌ NÃO MODIFICAR
│   │       └── FormularioPage.tsx      # ✅ SUBSTITUIR com sua plataforma
│   │
│   └── mobile/
│       └── pages/
│           ├── DashboardPage.tsx       # ❌ NÃO MODIFICAR
│           └── FormularioPage.tsx      # ✅ SUBSTITUIR com sua plataforma
│
├── stores/
│   ├── formularioStore.ts       # 👈 CRIAR store para formulários (se necessário)
│   ├── billingStore.ts          # ✅ Já existe - NÃO MODIFICAR
│   └── notionStore.ts           # ✅ Já existe - NÃO MODIFICAR
│
├── types/
│   ├── formulario.ts            # 👈 CRIAR tipos para formulários
│   ├── kanban.ts                # ✅ Já existe - NÃO MODIFICAR
│   └── notion.ts                # ✅ Já existe - NÃO MODIFICAR
│
└── pages/
    ├── Dashboard.tsx            # ❌ NÃO MODIFICAR (Dashboard Original)
    ├── ClientPage.tsx           # ❌ NÃO MODIFICAR
    ├── CalendarPage.tsx         # ❌ NÃO MODIFICAR
    └── ... (outros - NÃO MODIFICAR)
```

---

## 🔧 PASSO A PASSO - INTEGRAÇÃO DA PLATAFORMA

### **PASSO 1: Preparar arquivos da nova plataforma**

Organize seus arquivos em pastas correspondentes:

```
seus_arquivos/
├── components/           # Componentes da plataforma de formulários
├── pages/               # Páginas desktop e mobile
├── types/               # Tipos TypeScript
├── stores/              # Estado global (Zustand)
└── api/                 # Rotas backend (se necessário)
```

### **PASSO 2: Adicionar componentes**

1. Crie a pasta `src/components/formulario/`
2. Copie **todos os componentes** da sua plataforma para esta pasta
3. Mantenha a estrutura original de arquivos

```bash
# Exemplo de estrutura
src/components/formulario/
├── FormBuilder.tsx
├── FormList.tsx
├── FormPreview.tsx
├── FormEditor.tsx
├── FormSubmissions.tsx
└── FormAnalytics.tsx
```

### **PASSO 3: Substituir páginas de formulário**

**Desktop:**
```tsx
// src/platforms/desktop/pages/FormularioPage.tsx
import { SuaPlataformaDesktop } from '@/components/formulario/SuaPlataformaDesktop';

const FormularioPage = () => {
  return <SuaPlataformaDesktop />;
};

export default FormularioPage;
```

**Mobile:**
```tsx
// src/platforms/mobile/pages/FormularioPage.tsx
import { SuaPlataformaMobile } from '@/components/formulario/SuaPlataformaMobile';

const FormularioPage = () => {
  return <SuaPlataformaMobile />;
};

export default FormularioPage;
```

### **PASSO 4: Adicionar tipos (se necessário)**

```tsx
// src/types/formulario.ts
export interface Formulario {
  id: string;
  titulo: string;
  descricao: string;
  campos: Campo[];
  criado_em: Date;
  atualizado_em: Date;
}

export interface Campo {
  id: string;
  tipo: 'texto' | 'email' | 'numero' | 'select' | 'checkbox';
  label: string;
  obrigatorio: boolean;
  opcoes?: string[];
}

// ... outros tipos
```

### **PASSO 5: Adicionar store (se necessário)**

```tsx
// src/stores/formularioStore.ts
import { create } from 'zustand';
import { persist } from 'zustand/middleware';

interface FormularioStore {
  formularios: Formulario[];
  addFormulario: (formulario: Formulario) => void;
  updateFormulario: (id: string, formulario: Partial<Formulario>) => void;
  deleteFormulario: (id: string) => void;
}

export const useFormularioStore = create<FormularioStore>()(
  persist(
    (set) => ({
      formularios: [],
      addFormulario: (formulario) =>
        set((state) => ({ formularios: [...state.formularios, formulario] })),
      updateFormulario: (id, updates) =>
        set((state) => ({
          formularios: state.formularios.map((f) =>
            f.id === id ? { ...f, ...updates } : f
          ),
        })),
      deleteFormulario: (id) =>
        set((state) => ({
          formularios: state.formularios.filter((f) => f.id !== id),
        })),
    }),
    {
      name: 'formulario-storage',
    }
  )
);
```

### **PASSO 6: Adicionar rotas backend (se necessário)**

```typescript
// server/routes/formulario.ts
import express from 'express';
import { authenticateToken } from '../middleware/auth';

const router = express.Router();

// Listar todos os formulários
router.get('/formularios', authenticateToken, async (req, res) => {
  // ... lógica
});

// Criar novo formulário
router.post('/formularios', authenticateToken, async (req, res) => {
  // ... lógica
});

// Atualizar formulário
router.put('/formularios/:id', authenticateToken, async (req, res) => {
  // ... lógica
});

// Deletar formulário
router.delete('/formularios/:id', authenticateToken, async (req, res) => {
  // ... lógica
});

export default router;
```

```typescript
// server/index.ts (adicionar rota)
import formularioRoutes from './routes/formulario';

// ... código existente
app.use('/api', formularioRoutes);
```

---

## 🎨 COMPONENTES UI DISPONÍVEIS

O projeto já possui **47+ componentes UI prontos** que você pode usar:

### Componentes Básicos:
- `Button`, `Input`, `Textarea`, `Label`
- `Card`, `CardHeader`, `CardTitle`, `CardDescription`, `CardContent`
- `Badge`, `Avatar`, `Separator`

### Componentes de Formulário:
- `Form`, `FormField`, `FormItem`, `FormLabel`, `FormControl`, `FormMessage`
- `Select`, `Checkbox`, `Switch`, `RadioGroup`
- `DatePicker`, `Calendar`

### Componentes de Diálogo:
- `Dialog`, `AlertDialog`, `Sheet`, `Drawer`
- `Popover`, `Tooltip`, `HoverCard`

### Componentes de Navegação:
- `Tabs`, `Accordion`, `NavigationMenu`, `Breadcrumb`

### Componentes de Dados:
- `Table`, `DataTable`
- `Progress`, `Skeleton`

### Componentes Premium:
- `PremiumCard`, `PremiumButton`, `PremiumInput`, `PremiumSwitch`

**Exemplo de uso:**
```tsx
import { Card, CardContent, CardHeader, CardTitle } from '@/components/ui/card';
import { Button } from '@/components/ui/button';
import { Input } from '@/components/ui/input';

// Use os componentes normalmente
```

---

## 🚀 NAVEGAÇÃO - JÁ ESTÁ CONFIGURADA

### Rota já criada:
- **Desktop:** `http://localhost:5000/formulario`
- **Mobile:** `http://localhost:5000/formulario`

### Menu Desktop (HeaderNavigation.tsx):
✅ Item "Formulário" já adicionado

### Menu Mobile (BottomNav.tsx):
✅ Item "Formulário" já adicionado com ícone `FileText`

**Você NÃO precisa modificar os menus** - eles já incluem a página de formulário!

---

## 🔗 INTEGRAÇÕES DISPONÍVEIS

O projeto possui integrações já configuradas que você pode usar:

### 1. **PostgreSQL Database**
```typescript
import { db } from '@/db';
import { formularios } from '@/db/schema';

// Usar Drizzle ORM
const allForms = await db.select().from(formularios);
```

### 2. **Autenticação (JWT)**
```typescript
import { useAuth } from '@/contexts/AuthContext';

const { user, client } = useAuth();
// user.id, user.email, client.company_name
```

### 3. **React Query (TanStack Query)**
```typescript
import { useQuery, useMutation } from '@tanstack/react-query';
import { apiRequest } from '@/lib/queryClient';

const { data, isLoading } = useQuery({
  queryKey: ['/api/formularios'],
});
```

### 4. **Toasts (Notificações)**
```typescript
import { useToast } from '@/hooks/use-toast';

const { toast } = useToast();
toast({
  title: 'Formulário criado!',
  description: 'Seu formulário foi salvo com sucesso.',
});
```

---

## 📊 BANCO DE DADOS - ADICIONAR TABELAS

Se sua plataforma precisa de tabelas no banco de dados:

### **PASSO 1: Adicionar schema**

```typescript
// shared/db-schema.ts (ADICIONAR no final do arquivo)

export const formularios = pgTable('formularios', {
  id: uuid('id').defaultRandom().primaryKey(),
  user_id: uuid('user_id').notNull().references(() => users.id, { onDelete: 'cascade' }),
  titulo: text('titulo').notNull(),
  descricao: text('descricao'),
  campos: jsonb('campos').notNull(),
  criado_em: timestamp('criado_em').defaultNow().notNull(),
  atualizado_em: timestamp('atualizado_em').defaultNow().notNull(),
});

export const submissoes_formulario = pgTable('submissoes_formulario', {
  id: uuid('id').defaultRandom().primaryKey(),
  formulario_id: uuid('formulario_id').notNull().references(() => formularios.id, { onDelete: 'cascade' }),
  respostas: jsonb('respostas').notNull(),
  enviado_em: timestamp('enviado_em').defaultNow().notNull(),
});
```

### **PASSO 2: Executar push para criar tabelas**

```bash
npm run db:push
```

---

## ✅ CHECKLIST DE INTEGRAÇÃO

Use este checklist para garantir que tudo está correto:

- [ ] Criei a pasta `src/components/formulario/`
- [ ] Copiei todos os componentes da plataforma
- [ ] Substitui `src/platforms/desktop/pages/FormularioPage.tsx`
- [ ] Substitui `src/platforms/mobile/pages/FormularioPage.tsx`
- [ ] Criei tipos em `src/types/formulario.ts` (se necessário)
- [ ] Criei store em `src/stores/formularioStore.ts` (se necessário)
- [ ] Adicionei rotas backend em `server/routes/formulario.ts` (se necessário)
- [ ] Adicionei schema do banco em `shared/db-schema.ts` (se necessário)
- [ ] Executei `npm run db:push` (se adicionei schema)
- [ ] Testei a rota `/formulario` no navegador
- [ ] Verifiquei que `/dashboard` ainda funciona normalmente
- [ ] **NÃO modifiquei** nenhum arquivo da lista "NUNCA MODIFICAR"

---

## 🎯 RESULTADO ESPERADO

Após a integração completa:

1. ✅ **Dashboard Executivo** permanece funcionando em `/dashboard`
2. ✅ **Plataforma de Formulários** funciona em `/formulario`
3. ✅ **Ambas as páginas** aparecem no menu (desktop e mobile)
4. ✅ **Usuário pode navegar** entre as duas plataformas sem problemas
5. ✅ **Dados separados** - cada plataforma gerencia seus próprios dados
6. ✅ **Autenticação compartilhada** - mesmo usuário em ambas as plataformas

---

## 🆘 SOLUÇÃO DE PROBLEMAS

### Problema: "Página não encontra componentes"

**Solução:**
```typescript
// Use @ para importações relativas à pasta src/
import { MeuComponente } from '@/components/formulario/MeuComponente';

// NÃO use:
import { MeuComponente } from '../../../components/formulario/MeuComponente';
```

### Problema: "Rotas não funcionam"

**Solução:**
- Verifique se as rotas em `DesktopApp.tsx` e `MobileApp.tsx` estão corretas
- Certifique-se de que o componente está sendo exportado como `export default`

### Problema: "Estilos não aplicam"

**Solução:**
- Use as classes Tailwind existentes
- Use os componentes UI do projeto (`@/components/ui/*`)
- Verifique se está usando `className` (não `class`)

### Problema: "Dashboard sumiu"

**Solução:**
- Restaure os arquivos da lista "NUNCA MODIFICAR"
- Use o Git para reverter mudanças: `git checkout -- src/pages/Dashboard.tsx`
- Consulte o backup em `replit.md`

---

## 📞 SUPORTE

Se tiver dúvidas durante a integração:

1. Consulte `DOCUMENTATION.md` - documentação completa do projeto
2. Consulte `replit.md` - preferências e estrutura do projeto
3. Verifique exemplos em outras páginas: `src/pages/CalendarPage.tsx`, `src/pages/ClientPage.tsx`

---

**Última atualização:** 27 de Outubro de 2025  
**Versão:** 1.0  
**Projeto:** ExecutiveAI Pro - NEXUS Intelligence
