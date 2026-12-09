# O Rastro de Cícero

Este é um **Serious Game** desenvolvido para a disciplina de Resolução Discreta de Problemas (Curso de Ciência da Computação - CESUPA). 

## 📖 Sobre o Jogo
O jogador encontra um computador abandonado com um sistema operacional retrô. Através de uma interface estilo Windows 95, ele deve decifrar enigmas deixados por um hacker amador chamado Cícero (apelido "FARO"). A narrativa envolve mistério e terror psicológico, mesclando a resolução de quebra-cabeças com a história de um homem que acessou sistemas bancários (SWIFT, DES/3DES, RSA) em 1998 e acabou sendo caçado.

## 🔐 Conceitos de Criptografia Abordados
O jogo não é um quiz. O jogador precisa usar ativamente as ferramentas para avançar:
1. **Cifra de César:** Utilizada no primeiro arquivo de texto do jogo (LEIAME.txt).
2. **Base64:** Usada para esconder o link do diário, ensinando que codificação não é criptografia (falta de chave).
3. **Cifra de Vigenère:** O puzzle final, exigindo que o jogador descubra a chave contextual (o apelido do personagem).

## 🛠️ Tecnologias Utilizadas
* **Engine:** Godot Engine 4
* **Linguagem:** GDScript
* **Destaques técnicos:** Interface gráfica (GUI) customizada simulando o Windows 95 (gerada proceduralmente via código), sistema de arrastar janelas (drag and drop), ferramenta interna de criptografia/descriptografia e sistema de "double click" para abrir ícones.

## 🎮 Como Jogar
1. **Via código:** Abra a pasta no Godot Engine 4 e aperte F5.
2. **Via executável (Recomendado):** Vá até a aba **[Releases](https://github.com/twinig/SeriousGame-Criptografia/releases)** deste repositório e baixe os arquivos `point&click.exe` e `point&click.pck`. Coloque-os na mesma pasta e execute.
3. Leia o arquivo `LEIAME.txt` no desktop do jogo. Ele dará a primeira dica.
4. Use o aplicativo **Cifrador** para quebrar os códigos e o **Navegador** para digitar os endereços encontrados.

## 👥 Integrantes da Equipe
* Lucas Okiyama (twinig)
* João Gabriel (joao-g)
