CREATE DATABASE oficina;
USE oficina;

CREATE TABLE cliente (id_cliente INT PRIMARY KEY AUTO_INCREMENT, nome VARCHAR(100), telefone VARCHAR(20));
CREATE TABLE veiculo (id_veiculo INT PRIMARY KEY AUTO_INCREMENT, id_cliente INT, modelo VARCHAR(50), placa VARCHAR(10), FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente));
CREATE TABLE peca (id_peca INT PRIMARY KEY AUTO_INCREMENT, nome VARCHAR(100), preco FLOAT);
CREATE TABLE servico (id_servico INT PRIMARY KEY AUTO_INCREMENT, id_veiculo INT, descricao VARCHAR(255), mao_de_obra FLOAT, FOREIGN KEY (id_veiculo) REFERENCES veiculo(id_veiculo));
CREATE TABLE servico_peca (id_servico INT, id_peca INT, quantidade INT, FOREIGN KEY (id_servico) REFERENCES servico(id_servico), FOREIGN KEY (id_peca) REFERENCES peca(id_peca));