# 📊 Banco de Dados - Nosso Lugar Igreja

## 🗄️ Estrutura do Banco de Dados

Este banco de dados foi projetado para gerenciar todas as operações da igreja "Nosso Lugar", incluindo membros, eventos, células, contribuições e muito mais.

---

## 📋 Tabelas Principais

### 👥 **usuarios**
Gerencia todos os usuários do sistema (membros, pastores, líderes, visitantes)
- **Campos principais**: nome, email, senha, telefone, tipo_usuario, status
- **Tipos de usuário**: admin, pastor, lider, membro, visitante
- **Status**: ativo, inativo, pendente

### 📅 **eventos**
Gerencia todos os eventos da igreja
- **Categorias**: culto, batismo, celula, conferencia, retiro, social, outro
- **Controle de vagas**: vagas_total, vagas_disponiveis
- **Status**: agendado, em_andamento, concluido, cancelado

### 📝 **inscricoes_eventos**
Relaciona usuários inscritos em eventos
- Controle de status: confirmado, pendente, cancelado
- Evita inscrições duplicadas

### 🏠 **celulas**
Gerencia células/grupos pequenos
- Informações de líderes e vice-líderes
- Endereço e horários de reunião
- Capacidade máxima de membros

### 👨‍👩‍👧‍👦 **membros_celulas**
Relaciona membros com suas células
- Controle de entrada e saída
- Status ativo/inativo

### 🎤 **palavras**
Gerencia pregações e estudos
- Links para vídeo e áudio
- Contador de visualizações
- Categorias: culto, estudo, conferencia, especial

### 📰 **noticias**
Gerencia notícias e avisos da igreja
- Categorias: aviso, noticia, comunicado, testemunho
- Sistema de destaque
- Contador de visualizações

### 🙏 **pedidos_oracao**
Gerencia pedidos de oração
- Opção de anonimato
- Categorias: saude, familia, financeiro, trabalho, espiritual, outro
- Status: pendente, em_oracao, respondido, arquivado

### 💰 **contribuicoes**
Gerencia dízimos e ofertas
- Tipos: dizimo, oferta, missoes, construcao, outro
- Formas de pagamento: dinheiro, pix, cartao, transferencia, cheque
- Controle mensal (mes_referencia)

### ⛪ **ministerios**
Gerencia ministérios da igreja
- Informações do líder
- Cor tema para identificação visual

### 👥 **membros_ministerios**
Relaciona membros com ministérios
- Função específica no ministério
- Controle de entrada e saída

### 📖 **leituras**
Gerencia planos de leitura bíblica
- Duração em dias
- Níveis: iniciante, intermediario, avancado

### 📅 **leituras_dias**
Dias específicos de cada plano de leitura
- Referências bíblicas
- Reflexões diárias

### 📊 **progresso_leituras**
Acompanha progresso dos usuários nas leituras
- Dia atual
- Status: em_andamento, concluido, pausado, abandonado

### 📥 **downloads**
Gerencia arquivos para download
- Categorias: estudo, musica, documento, imagem, video, outro
- Contador de downloads

### 📡 **transmissoes**
Gerencia transmissões ao vivo
- URL do stream
- Status: agendada, ao_vivo, finalizada, cancelada
- Contador de visualizações

### ⚙️ **configuracoes**
Configurações gerais do sistema
- Armazena configurações em formato chave-valor
- Tipos: texto, numero, booleano, json

---

## 🔍 Views Criadas

### `vw_eventos_futuros`
Lista eventos futuros com total de inscritos

### `vw_membros_por_celula`
Resumo de membros por célula com capacidade

### `vw_contribuicoes_mensais`
Resumo de contribuições agrupadas por mês e tipo

---

## 🔧 Stored Procedures

### `sp_inscrever_evento(evento_id, usuario_id)`
Inscreve um usuário em um evento
- Valida vagas disponíveis
- Atualiza contador de vagas automaticamente

### `sp_registrar_contribuicao(...)`
Registra uma nova contribuição
- Calcula automaticamente o mês de referência
- Retorna o ID da contribuição criada

---

## ⚡ Triggers

### `tr_atualizar_ultimo_acesso`
Atualiza automaticamente o último acesso do usuário

### `tr_incrementar_visualizacoes_palavra`
Incrementa contador de visualizações de palavras

---

## 📦 Instalação

### 1. Importar o banco de dados

**Via phpMyAdmin:**
1. Acesse http://localhost/phpmyadmin
2. Clique em "Importar"
3. Selecione o arquivo `nossolugarigreja.sql`
4. Clique em "Executar"

**Via linha de comando:**
```bash
mysql -u root -p < nossolugarigreja.sql
```

### 2. Configurar conexão PHP

Veja o arquivo `config/database.php` para exemplo de conexão

---

## 👤 Usuários Padrão

Após importar o banco, você terá os seguintes usuários:

| Email | Senha | Tipo |
|-------|-------|------|
| admin@nossolugar.org | admin123 | Administrador |
| marcio@nossolugar.org | admin123 | Pastor |
| barbieri@nossolugar.org | admin123 | Pastor |
| francis@nossolugar.org | admin123 | Líder |

⚠️ **IMPORTANTE**: Altere as senhas após o primeiro acesso!

---

## 📊 Dados de Exemplo

O banco já vem com dados de exemplo:
- ✅ 4 usuários (admin, pastores, líder)
- ✅ 3 eventos (Batismo, Célula, Culto)
- ✅ 2 células ativas
- ✅ 5 ministérios
- ✅ 3 palavras/pregações
- ✅ 3 notícias
- ✅ 2 planos de leitura
- ✅ Configurações do sistema

---

## 🔐 Segurança

- Senhas são armazenadas com hash bcrypt
- Chaves estrangeiras garantem integridade referencial
- Índices otimizam consultas
- Triggers automatizam processos

---

## 📈 Performance

- Índices em campos frequentemente consultados
- Full-text search em eventos, notícias e palavras
- Views para consultas complexas
- Procedures para operações comuns

---

## 🛠️ Manutenção

### Backup Regular
```bash
mysqldump -u root -p nossolugarigreja > backup_$(date +%Y%m%d).sql
```

### Otimizar Tabelas
```sql
OPTIMIZE TABLE usuarios, eventos, contribuicoes;
```

### Verificar Integridade
```sql
CHECK TABLE usuarios, eventos, contribuicoes;
```

---

## 📞 Suporte

Para dúvidas ou problemas:
- Email: suporte@nossolugar.org
- WhatsApp: +55 (11) 4938 6588

---

**Desenvolvido para Nosso Lugar Igreja** 🙏
