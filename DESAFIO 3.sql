use DB_04017C_GABRIEL_DOS_SANTOS;
DROP TABLE funcionarios;
drop table faixa_salarial;
drop table departamentos;

CREATE TABLE departamentos (
    id_departamento INT PRIMARY KEY,
    nome_departamento VARCHAR(100)
);


CREATE TABLE funcionarios (
    id_funcionario INT PRIMARY KEY,
    nome_funcionario VARCHAR(100),
    salario DECIMAL(10,2),
    id_departamento INT,
    FOREIGN KEY (id_departamento) REFERENCES departamentos(id_departamento)
);

CREATE TABLE faixa_salarial (
    id_faixa INT PRIMARY KEY,
    nivel VARCHAR(50),
    salario_min DECIMAL(10,2),
    salario_max DECIMAL(10,2)
);

-- Departamentos
INSERT INTO departamentos (id_departamento, nome_departamento) VALUES
(1, 'Financeiro'),
(2, 'RH'),
(3, 'TI'),
(4, 'Vendas'),
(5, 'Inovação');

-- Funcionários
INSERT INTO funcionarios (id_funcionario, nome_funcionario, salario, id_departamento) VALUES
(1, 'Ana', 1800.00, 1),
(2, 'Bruno', 2500.00, 4), -- Vendas (Pleno)
(3, 'Carlos', 3200.00, 2),
(4, 'Daniela', 4500.00, 4), -- Vendas (Pleno)
(5, 'Eduardo', 5200.00, 3),
(6, 'Fernanda', 7000.00, 4);

-- Faixas salariais
INSERT INTO faixa_salarial (id_faixa, nivel, salario_min, salario_max) VALUES
(1, 'Junior', 0, 2000),
(2, 'Pleno', 2001, 5000),
(3, 'Senior', 5001, 99999);


-- desafio 3

SELECT 
    f.nome_funcionario
FROM funcionarios f
-- 1. Ligamos os funcionários aos departamentos pelo ID
INNER JOIN departamentos d ON f.id_departamento = d.id_departamento
-- 2. Ligamos os funcionários à faixa salarial usando o valor do salário
INNER JOIN faixa_salarial s ON f.salario BETWEEN s.salario_min AND s.salario_max
-- 3. Aplicamos os filtros específicos do RH
WHERE d.nome_departamento = 'Vendas' 
  AND s.nivel = 'Pleno';
  
  
  
  SELECT 
    f.nome_funcionario, 
    d.nome_departamento, 
    s.nivel
FROM funcionarios f
INNER JOIN departamentos d ON f.id_departamento = d.id_departamento
INNER JOIN faixa_salarial s ON f.salario BETWEEN s.salario_min AND s.salario_max
WHERE d.nome_departamento = 'Vendas' 
  AND s.nivel = 'Pleno';