-- ====================================================================
-- SCRIPT DE CRIAÇÃO DO BANCO DE DADOS: BIBLIOTECA DIGITAL
-- ====================================================================

-- 1. TABELA: USUÁRIO
-- Armazena os dados de alunos, professores e funcionários.
CREATE TABLE usuario (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    matricula VARCHAR(20) NOT NULL UNIQUE,
    nome VARCHAR(100) NOT NULL,
    tipo VARCHAR(15) NOT NULL,
    status VARCHAR(15) DEFAULT 'Ativo',
    
    -- Restrições para garantir apenas valores válidos
    CONSTRAINT chk_tipo_usuario CHECK (tipo IN ('Aluno', 'Professor', 'Funcionario')),
    CONSTRAINT chk_status_usuario CHECK (status IN ('Ativo', 'Inadimplente'))
);

-- 2. TABELA: LIVRO
-- Armazena o acervo disponível na biblioteca escolar.
CREATE TABLE livro (
    id_livro INT AUTO_INCREMENT PRIMARY KEY,
    isbn VARCHAR(13) NOT NULL UNIQUE,
    titulo VARCHAR(150) NOT NULL,
    autor VARCHAR(100) NOT NULL,
    status VARCHAR(15) DEFAULT 'Disponivel',
    
    -- Restrição de status do exemplar
    CONSTRAINT chk_status_livro CHECK (status IN ('Disponivel', 'Emprestado', 'Manutencao'))
);

-- 3. TABELA: EMPRÉSTIMO
-- Registra a operação de saída e o vínculo entre Usuário e Livro.
CREATE TABLE emprestimo (
    id_emprestimo INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL,
    id_livro INT NOT NULL,
    data_emprestimo DATE NOT NULL,
    data_prevista DATE NOT NULL,
    data_real_devolucao DATE NULL, -- Fica nulo até que o livro seja devolvido
    
    -- Chaves Estrangeiras (Relacionamentos)
    -- ON DELETE RESTRICT impede a exclusão de um usuário/livro se houver histórico de empréstimo
    FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario) ON DELETE RESTRICT,
    FOREIGN KEY (id_livro) REFERENCES livro(id_livro) ON DELETE RESTRICT
);

-- 4. TABELA: MULTA
-- Armazena as penalidades geradas por atraso na devolução.
CREATE TABLE multa (
    id_multa INT AUTO_INCREMENT PRIMARY KEY,
    id_emprestimo INT NOT NULL UNIQUE, -- Relação 1:1 (um empréstimo gera no máximo uma multa)
    valor DECIMAL(10, 2) NOT NULL,
    dias_atraso INT NOT NULL,
    status_pagamento VARCHAR(10) DEFAULT 'Pendente',
    
    -- Chave Estrangeira vinculada ao empréstimo
    FOREIGN KEY (id_emprestimo) REFERENCES emprestimo(id_emprestimo) ON DELETE CASCADE,
    
    -- Restrição de status de pagamento
    CONSTRAINT chk_status_pagamento CHECK (status_pagamento IN ('Pendente', 'Pago'))
);