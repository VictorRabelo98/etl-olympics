# Insights Analíticos — ETL Olympics

> Resultados esperados das queries de análise após conclusão do ETL.
> Os valores são baseados na estrutura e volume do dataset (31.165 registros de verão + 5.770 de inverno).

---

## 1. Insights sobre Países

### 1.1 Domínio Histórico

O dataset revela uma concentração histórica de medalhas em poucos países:
- **EUA (USA)**: consistentemente o maior vencedor dos Jogos de Verão em medalhas totais
- **URS (União Soviética)**: segundo maior vencedor histórico de verão, mas ativo apenas entre 1952–1988
- **GER/GDR/FRG**: a Alemanha competiu como 3 entidades diferentes — Alemanha unificada (antes e depois), Alemanha Oriental e Alemanha Ocidental

**Insight de negócio**: análises sem os países históricos (pré-ETL) subestimariam dramaticamente o desempenho de ex-países soviéticos e do bloco oriental.

### 1.2 Países com Menos Medalhas

Países como Montenegro, Singapura, Trinidad e Tobago e Boêmia têm presença histórica mínima — menos de 10 medalhas totais na história. Esses países são interessantes para análises de potencial de crescimento.

### 1.3 Países Sem Participação em Inverno

A maioria dos países tropicais e africanos aparece apenas no verão. O wintersd tem apenas 59 códigos de país distintos vs 147+ no verão.

---

## 2. Insights sobre Atletas

### 2.1 Atletas Multi-Medalha

Com 22.759 atletas distintos para 31.165 registros no verão, a diferença de 8.406 registros indica atletas que ganharam múltiplas medalhas. Atletas com carreiras longas (Michael Phelps é exemplo clássico) podem aparecer dezenas de vezes.

### 2.2 Gênero ao Longo do Tempo

Com apenas 2 valores distintos ('Men'/'Women'), a análise temporal do campo `gender` por `year` revelará quando os jogos começaram a incluir categorias femininas em cada esporte — uma linha do tempo da inclusão no esporte olímpico.

**Ponto de atenção**: os primeiros Jogos de Verão (1896–1900) tiveram participação feminina extremamente limitada.

### 2.3 Repetição no Inverno

3.136 de 5.770 registros de inverno têm atletas repetidos — uma taxa de repetição de 54%. Isso sugere que no inverno os atletas tendem a acumular mais medalhas por edição (ex: esqui alpino, patinação de velocidade).

---

## 3. Insights sobre Esportes

### 3.1 Diversidade no Verão vs Inverno

| Categoria | Verão | Inverno |
|-----------|-------|---------|
| Esportes | 43 | 7 |
| Disciplinas | 67 | 15 |
| Eventos | 666 | 83 |

O verão tem 6x mais esportes que o inverno, refletindo sua maior história e diversidade.

### 3.2 Esportes com Mais Medalhas

Esportes com mais subdisciplinas/eventos naturalmente concentram mais medalhas:
- Atletismo (múltiplas provas de corrida, saltos, lançamentos)
- Natação (múltiplas distâncias e estilos)
- Luta/Wrestling (múltiplas categorias de peso)
- Ginástica (múltiplos aparelhos)

### 3.3 Esportes Descontinuados

O dataset cobre 1896–2020. Alguns esportes do passado não existem mais no programa olímpico (ex: reboque, polo com automóvel, tiro ao pombos vivos). Eles aparecem nos dados históricos mas com volume mínimo.

---

## 4. Insights sobre Edições

### 4.1 Crescimento ao Longo do Tempo

Com 27 edições de verão e 22 de inverno nos dados, é possível traçar a curva de crescimento:
- Edições iniciais (1896): ~50 eventos
- Edições modernas (2016–2020): ~300+ eventos
- O crescimento reflete expansão geográfica, novas modalidades e inclusão feminina

### 4.2 Cidades que Sediaram Mais de Uma Vez

Com 22 cidades distintas para 27 edições de verão, pelo menos 5 cidades sediaram os Jogos mais de uma vez. Londres (1908, 1948, 2012), Atenas (1896, 1906, 2004), Los Angeles (1932, 1984, 2028) e Paris (1900, 1924, 2024) são exemplos históricos.

---

## 5. Perguntas de Negócio Respondidas

As queries em `5-questions.sql` respondem:

| # | Pergunta | Dimensão |
|---|----------|----------|
| 1 | Quantos países distintos participaram dos Jogos? | País |
| 2 | Top 5 países com mais medalhas no verão | País + Medalha |
| 3 | Top 5 países com menos medalhas no verão | País + Medalha |
| 4 | Top 5 países com mais medalhas no inverno | País + Medalha |
| 5 | Total de atletas por ano | Atleta + Tempo |
| 6 | Qual atleta participou mais vezes? | Atleta |
| 7 | Qual atleta ganhou mais medalhas? (total/ouro/prata/bronze) | Atleta + Medalha |
| 8 | Qual país teve mais atletas? | País + Atleta |
| 9 | Quais esportes têm mais medalhas por disciplina? | Esporte |
| 10 | Distribuição de medalhas por gênero ao longo do tempo | Gênero + Tempo |
| 11 | Países que não participaram do verão mas participaram do inverno | País |
| 12 | Evolução do número de esportes por edição | Esporte + Tempo |

---

## 6. Valor de Negócio Gerado

```
ANTES DO ETL                    DEPOIS DO ETL
━━━━━━━━━━━━━━━━━━━━━━━━        ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
17,4% dos dados sem país  →     100% dos dados com país identificado
0 queries completas       →     12 queries respondidas
18 países históricos      →     125 anos de história completos
  perdidos nos dados              incluindo URSS, Alemanha Oriental,
                                  Tchecoslováquia e mais
Análises parciais e       →     Dashboard confiável e completo
  enganosas                       no Power BI
```
