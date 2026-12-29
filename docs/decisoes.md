# Decisões

Cada linha registra uma escolha e o motivo. Mudou de ideia? Acrescente uma linha nova, sem apagar a antiga.

## Plataforma

- **Web primeiro.** Uso no iPhone e no computador; o computador não tem espaço para o emulador Android. O Android continua possível com o mesmo código.
- **Login e sincronização antes dos módulos.** Os mesmos dados no computador e no celular. Fazer isso depois, com tudo pronto, custaria mais.
- **Sem modo offline.** O app é usado com internet; abrir rápido vale mais (cada PDF carrega só quando for aberto).

## Código

- **DISCERE original como ponto de partida, não como modelo a copiar**: mantém nomes em inglês, pastas `app/core/domain/data/features`, Riverpod e Drift, e muda o que tem motivo para mudar.
- **Identificadores UUID e `updatedAt` em toda tabela**, que preparam a sincronização.
- **Arquivar em vez de apagar**, preservando o histórico de estudo.
- **Migrações com `drift_schemas/` e testes gerados**: nenhuma versão do banco perde dados do estudante.
- **Lista de matérias em ordem alfabética sem acentos**: "Álgebra" vem antes de "Biologia".

## Estudo

- **Revisão espaçada**: o que errar volta na mesma sessão; o que acertar volta em 1, 2, 4, 8 e 16 dias.
- **Divisão do dia**: atrasados até 25%, revisões até 25% e o restante para conteúdo novo.
- **No máximo 3 itens "Prioridade" por dia.** Se tudo é prioridade, nada é.
- **Item feito pela metade**: o tempo estudado fica registrado e só o restante vai para o dia seguinte.
- **Pomodoro clássico**: 25 min de foco, 5 de pausa e 20 de pausa longa a cada 4.

## Visual

- **Marinho clássico (claro) e Marinho noturno (escuro).** Dourado só em botões, ícones e detalhes, nunca como texto sobre fundo claro.
- **Começa vazio**: sem conteúdo pré-carregado.
- **Tela da matéria em subpastas**, sem datas de criação ou alteração.

## Processo

- Um commit por parte testada e revisada; merge só com a verificação automática verde e depois da revisão.
