-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 30/11/2026 às 02:37
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `subimos_com_jesus`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `culto`
--

CREATE TABLE `culto` (
  `id_culto` int(11) NOT NULL,
  `id_unidade` int(11) NOT NULL,
  `dia_semana` varchar(20) DEFAULT NULL,
  `horario` time DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `culto`
--

INSERT INTO `culto` (`id_culto`, `id_unidade`, `dia_semana`, `horario`) VALUES
(1, 1, 'Domingo', '14:00:00'),
(2, 2, 'Quarta-feira', '16:00:00');

-- --------------------------------------------------------

--
-- Estrutura para tabela `igreja`
--

CREATE TABLE `igreja` (
  `id_igreja` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `descricao` text DEFAULT NULL,
  `imagem` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `igreja`
--

INSERT INTO `igreja` (`id_igreja`, `nome`, `descricao`, `imagem`) VALUES
(1, 'Igreja Subimos com Jesus', 'Uma igreja de fé, amor e adoração.', 'https://images.unsplash.com/photo-1438232992991-995b7058bbb3');

-- --------------------------------------------------------

--
-- Estrutura para tabela `unidade`
--

CREATE TABLE `unidade` (
  `id_unidade` int(11) NOT NULL,
  `id_igreja` int(11) NOT NULL,
  `nome` varchar(50) DEFAULT NULL,
  `endereco` varchar(150) DEFAULT NULL,
  `bairro` varchar(80) DEFAULT NULL,
  `cidade` varchar(80) DEFAULT NULL,
  `estado` char(2) DEFAULT NULL,
  `link_mapa` text DEFAULT NULL,
  `telefone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `link_contato` text DEFAULT NULL,
  `tipo_contato` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `unidade`
--

INSERT INTO `unidade` (`id_unidade`, `id_igreja`, `nome`, `endereco`, `bairro`, `cidade`, `estado`, `link_mapa`, `telefone`, `email`, `link_contato`, `tipo_contato`) VALUES
(1, 1, 'Unidade 1', 'Rua Virgínia Modesto, 318', 'Recanto Campo Belo', 'São Paulo', 'SP', 'https://www.google.com/maps/search/?api=1&query=Rua+Virginia+Modesto+318+Sao+Paulo', '11945094950', 'contato.subimoscomjesus@gmail.com', 'https://wa.me/5511945094950', 'WhatsApp'),
(2, 1, 'Unidade 2', 'Rua Jair Mello Viana, 281', 'Interlagos', 'São Paulo', 'SP', 'https://www.google.com/maps/search/?api=1&query=Rua+Jair+Mello+Viana+281+Sao+Paulo', '11945094950', 'contato.subimoscomjesus@gmail.com', 'https://wa.me/5511945094950', 'WhatsApp');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `culto`
--
ALTER TABLE `culto`
  ADD PRIMARY KEY (`id_culto`),
  ADD KEY `id_unidade` (`id_unidade`);

--
-- Índices de tabela `igreja`
--
ALTER TABLE `igreja`
  ADD PRIMARY KEY (`id_igreja`);

--
-- Índices de tabela `unidade`
--
ALTER TABLE `unidade`
  ADD PRIMARY KEY (`id_unidade`),
  ADD KEY `id_igreja` (`id_igreja`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `culto`
--
ALTER TABLE `culto`
  MODIFY `id_culto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de tabela `igreja`
--
ALTER TABLE `igreja`
  MODIFY `id_igreja` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de tabela `unidade`
--
ALTER TABLE `unidade`
  MODIFY `id_unidade` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `culto`
--
ALTER TABLE `culto`
  ADD CONSTRAINT `culto_ibfk_1` FOREIGN KEY (`id_unidade`) REFERENCES `unidade` (`id_unidade`);

--
-- Restrições para tabelas `unidade`
--
ALTER TABLE `unidade`
  ADD CONSTRAINT `unidade_ibfk_1` FOREIGN KEY (`id_igreja`) REFERENCES `igreja` (`id_igreja`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
