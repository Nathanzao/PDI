# Processamento Digital de Imagens

Este repositório reúne experimentos e trabalhos da disciplina de Processamento Digital de Imagens desenvolvidos em Pascal com Lazarus. O conteúdo aborda conversão de cores no espaço RGB/HSL e inclui um conversor gráfico com interface para Windows.

## Conteúdo

- `Trabalho 1/`: projeto Lazarus do conversor de cores entre RGB e HSL.
- `ExerciciosPDI - Todas aulas/`: projeto usado durante os exercícios das aulas.
- Arquivos `.lpr`, `.lpi`, `.lfm` e `.pas`: projeto, configuração do Lazarus e código da interface.
- Arquivos `.exe`, `.compiled`, `.o`, `.ppu` e `.res`: artefatos locais já compilados.

## Funcionalidades identificadas

O projeto `Trabalho 1` implementa:

- conversão de componentes RGB, com valores de 0 a 255, para HSL;
- conversão de matiz, saturação e luminosidade, representadas com faixa de 0 a 240, para RGB;
- aplicação das cores calculadas em um componente visual;
- validação dos valores digitados antes da conversão.

Os algoritmos trabalham diretamente sobre os componentes de cor e não dependem de uma biblioteca externa de processamento de imagens.

## Tecnologias

- Pascal/Object Pascal;
- Lazarus IDE;
- Free Pascal Compiler;
- componentes visuais `Forms`, `StdCtrls`, `ExtCtrls` e `Graphics`.

## Execução

Para compilar os projetos pelo Lazarus:

```bash
sudo apt install lazarus
# Abra o arquivo .lpi correspondente no Lazarus
# Escolha Executar > Compilar ou Executar
```

O executável presente em `Trabalho 1/ConversorCores.exe` foi compilado para Windows. Em ambiente Linux, o código-fonte pode ser recompilado com Lazarus disponível para a plataforma.

Como alternativa em Windows, o executável já compilado pode ser aberto diretamente, mas pode ser necessário selecionar a arquitetura compatível com a máquina.
