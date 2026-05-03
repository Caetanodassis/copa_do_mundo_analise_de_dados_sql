# 🏆 Análise de Partidas da Copa do Mundo
> Documentação da análise SQL realizada sobre o dataset `world_cup_matches`

---

## 📋 Sobre o Dataset

O dataset `world_cup_matches` contém informações sobre partidas da Copa do Mundo, com **900 registros** e as seguintes colunas:

| Coluna | Tipo | Descrição |
|---|---|---|
| `ID` | Inteiro | Identificador único da partida |
| `Year` | Inteiro | Ano da Copa do Mundo |
| `Date` | Texto | Data da partida |
| `Stage` | Texto | Fase do torneio (grupo, quartas, final, etc.) |
| `Home Team` | Texto | Time mandante |
| `Home Goals` | Inteiro | Gols do time mandante |
| `Away Goals` | Inteiro | Gols do time visitante |
| `Away Team` | Texto | Time visitante |
| `Win Conditions` | Texto | Condição especial de vitória (prorrogação, pênaltis, etc.) |
| `Host Team` | Booleano | Indica se o time mandante é o país-sede da Copa |

---

## 🔍 Consultas Realizadas

---

### 1. Visualizar todos os dados

```sql
SELECT * FROM world_cup_matches;
```

**O que faz:** Retorna todas as colunas e todas as linhas da tabela.

**Por que foi feita:** É sempre o primeiro passo de qualquer análise exploratória — antes de fazer qualquer filtro ou agrupamento, é importante ver como os dados estão estruturados, quais colunas existem, como os valores estão formatados e se há dados inconsistentes ou nulos à primeira vista.

**Resultado (primeiras 5 linhas):**

| ID | Year | Date | Stage | Home Team | Home Goals | Away Goals | Away Team | Win Conditions | Host Team |
|---|---|---|---|---|---|---|---|---|---|
| 1 | 1930 | 1930-07-13 | Group stage | France | 4 | 1 | Mexico | — | False |
| 2 | 1930 | 1930-07-13 | Group stage | United States | 3 | 0 | Belgium | — | False |
| 3 | 1930 | 1930-07-14 | Group stage | Yugoslavia | 2 | 1 | Brazil | — | False |
| 4 | 1930 | 1930-07-14 | Group stage | Romania | 3 | 1 | Peru | — | False |
| 5 | 1930 | 1930-07-15 | Group stage | Argentina | 1 | 0 | France | — | False |

> 📌 Total de 900 linhas no dataset.

---

### 2. Quantidade total de partidas

```sql
SELECT COUNT(*) AS quantidade_partidas
FROM world_cup_matches;
```

**O que faz:** Conta o número total de linhas da tabela, ou seja, o total de partidas registradas no dataset.

**Por que foi feita:** Serve para entender o tamanho do dataset e confirmar se os dados estão completos.

**Funções usadas:**
- `COUNT(*)` — conta todas as linhas, independentemente de valores nulos
- `AS quantidade_partidas` — renomeia a coluna de resultado para algo mais legível

**Resultado:**

| quantidade_partidas |
|---|
| 900 |

---

### 3. Quantidade de partidas por ano

```sql
SELECT 
    Year,
    COUNT(*) AS quantidade_partidas_por_ano
FROM 
    world_cup_matches	
GROUP BY
    Year;
```

**O que faz:** Agrupa as partidas por edição da Copa (ano) e conta quantas partidas aconteceram em cada uma delas.

**Por que foi feita:** Permite identificar como o número de jogos cresceu ao longo das edições. À medida que o torneio expandiu (de 16 para 32 times, por exemplo), o número de partidas também aumentou.

**Funções usadas:**
- `GROUP BY Year` — agrupa os registros pelo ano antes de aplicar o `COUNT`
- `COUNT(*)` — conta as partidas dentro de cada grupo (ano)

**Resultado:**

| Year | quantidade_partidas_por_ano |
|---|---|
| 1930 | 18 |
| 1934 | 17 |
| 1938 | 18 |
| 1950 | 22 |
| 1954 | 26 |
| 1958 | 35 |
| 1962 | 32 |
| 1966 | 32 |
| 1970 | 32 |
| 1974 | 38 |
| 1978 | 38 |
| 1982 | 52 |
| 1986 | 52 |
| 1990 | 52 |
| 1994 | 52 |
| 1998 | 64 |
| 2002 | 64 |
| 2006 | 64 |
| 2010 | 64 |
| 2014 | 64 |
| 2018 | 64 |

> 📌 A Copa saltou de 18 jogos em 1930 para 64 jogos a partir de 1998, reflexo da expansão para 32 seleções.

---

### 4. Países distintos que participaram da Copa

```sql
SELECT DISTINCT time
FROM (
    SELECT "Home Team" AS time FROM world_cup_matches
    UNION
    SELECT "Away Team" AS time FROM world_cup_matches
);
```

**O que faz:** Lista todos os países únicos que já participaram de alguma Copa do Mundo, seja como mandante ou visitante.

**Por que foi feita:** Como cada partida tem dois times em colunas separadas, não é possível buscar todos os países numa única coluna. A solução foi usar `UNION` para unir as duas listas e depois aplicar `DISTINCT` para eliminar duplicatas.

**Funções e conceitos usados:**
- `UNION` — une dois resultados eliminando duplicatas automaticamente
- `DISTINCT` — garante que cada país apareça apenas uma vez
- **Subquery** — a query interna é executada primeiro e seu resultado é usado como fonte pela query externa

**Resultado (81 países no total):**

| time |
|---|
| Algeria |
| Angola |
| Argentina |
| Australia |
| Austria |
| Belgium |
| Bolivia |
| Bosnia and Herzegovina |
| Brazil |
| Bulgaria |
| Cameroon |
| Canada |
| Chile |
| China |
| Colombia |
| Costa Rica |
| Croatia |
| Cuba |
| Czech Republic |
| Czechoslovakia |
| DR Congo |
| Denmark |
| East Germany |
| Ecuador |
| Egypt |
| El Salvador |
| England |
| France |
| Germany |
| Ghana |
| Greece |
| Haiti |
| Honduras |
| Hungary |
| Iceland |
| Indonesia |
| Iran |
| Iraq |
| Israel |
| Italy |
| Ivory Coast |
| Jamaica |
| Japan |
| Kuwait |
| Mexico |
| Morocco |
| Netherlands |
| New Zealand |
| Nigeria |
| North Korea |
| Northern Ireland |
| Norway |
| Panama |
| Paraguay |
| Peru |
| Poland |
| Portugal |
| Republic of Ireland |
| Romania |
| Russia |
| Saudi Arabia |
| Scotland |
| Senegal |
| Serbia |
| Slovakia |
| Slovenia |
| South Africa |
| South Korea |
| Spain |
| Sweden |
| Switzerland |
| Togo |
| Trinidad and Tobago |
| Tunisia |
| Turkey |
| Ukraine |
| United Arab Emirates |
| United States |
| Uruguay |
| Wales |
| Yugoslavia |

---

### 5. Contagem total de países que já participaram

```sql
SELECT COUNT(DISTINCT time) AS Total_Paises
FROM (
    SELECT "Home Team" AS time FROM world_cup_matches
    UNION
    SELECT "Away Team" AS time FROM world_cup_matches
);
```

**O que faz:** Retorna apenas o número total de países distintos que já participaram de alguma Copa do Mundo.

**Por que foi feita:** Após listar os países, o passo natural é quantificá-los para ter um número objetivo.

**Funções usadas:**
- `COUNT(DISTINCT time)` — conta apenas os valores únicos, ignorando repetições
- Mesma lógica de `UNION` + subquery da consulta anterior

**Resultado:**

| Total_Paises |
|---|
| 81 |

> 📌 Ao longo de toda a história da Copa do Mundo, **81 países diferentes** já participaram de pelo menos uma edição.

---

### 6. Países distintos por ano

```sql
SELECT Year, COUNT(DISTINCT time) AS Total_Paises
FROM (
    SELECT Year, "Home Team" AS time FROM world_cup_matches
    UNION
    SELECT Year, "Away Team" AS time FROM world_cup_matches
)
GROUP BY Year;
```

**O que faz:** Mostra, para cada edição da Copa, quantos países distintos participaram daquele torneio.

**Por que foi feita:** Permite acompanhar a evolução da participação de países ao longo das edições.

**Funções e conceitos usados:**
- A subquery inclui o `Year` em ambas as partes do `UNION` para que o agrupamento funcione corretamente
- `GROUP BY Year` — agrupa os resultados por edição
- `COUNT(DISTINCT time)` — conta países únicos dentro de cada edição

**Resultado:**

| Year | Total_Paises |
|---|---|
| 1930 | 13 |
| 1934 | 16 |
| 1938 | 15 |
| 1950 | 13 |
| 1954 | 16 |
| 1958 | 16 |
| 1962 | 16 |
| 1966 | 16 |
| 1970 | 16 |
| 1974 | 16 |
| 1978 | 16 |
| 1982 | 24 |
| 1986 | 24 |
| 1990 | 24 |
| 1994 | 24 |
| 1998 | 32 |
| 2002 | 32 |
| 2006 | 32 |
| 2010 | 32 |
| 2014 | 32 |
| 2018 | 32 |

> 📌 A Copa começou com apenas 13 seleções em 1930, expandiu para 16 em 1934, para 24 em 1982 e para 32 em 1998 — formato mantido até 2018.

---

### 7. Jogos que foram para prorrogação (sem pênaltis)

```sql
SELECT 
    "Year",
    COUNT(*) AS quantidade_de_prorrogacao_por_ano
FROM
    world_cup_matches
WHERE 
    "Win Conditions" = 'Extra time'
GROUP BY 
    "Year";
```

**O que faz:** Filtra apenas as partidas onde a vitória foi decidida na prorrogação, excluindo as que foram para pênaltis, e conta quantas dessas partidas aconteceram por ano.

**Por que foi feita:** A prorrogação sem pênaltis significa que um time fez o gol da vitória ainda nos 30 minutos adicionais. Essa consulta identifica em quais edições isso aconteceu com mais frequência.

**Funções e conceitos usados:**
- `WHERE "Win Conditions" = 'Extra time'` — filtra exatamente esse valor, sem aceitar variações
- `GROUP BY "Year"` — agrupa os resultados por edição

**Resultado:**

| Year | quantidade_de_prorrogacao_por_ano |
|---|---|
| 1934 | 2 |
| 1938 | 3 |
| 1954 | 1 |
| 1958 | 1 |
| 1966 | 1 |
| 1970 | 3 |
| 1978 | 1 |
| 1986 | 2 |
| 1990 | 4 |
| 1994 | 1 |
| 1998 | 1 |
| 2006 | 2 |
| 2010 | 2 |
| 2014 | 4 |
| 2018 | 1 |

> 📌 Anos não listados (1930, 1962, 1974, 1982, 2002) não tiveram nenhum jogo decidido na prorrogação sem pênaltis.

---

### 8. Jogos decididos nos pênaltis

```sql
SELECT
    "Year",
    COUNT(*) AS quantidade_de_jogos_terminaram_penaltis
FROM
    world_cup_matches
WHERE 
    "Win Conditions" LIKE '%penalties%'
GROUP BY 
    "Year";
```

**O que faz:** Filtra as partidas cuja condição de vitória contém a palavra "penalties" e conta quantas houve por ano.

**Por que foi feita:** A disputa de pênaltis é um dos momentos mais tensos do futebol. Essa consulta permite saber em quais edições houve mais jogos decididos dessa forma.

**Por que usar `LIKE` em vez de `=`:** O valor na coluna pode ter variações de texto. O operador `LIKE '%penalties%'` captura qualquer texto que **contenha** a palavra "penalties" em qualquer posição.

**Funções e conceitos usados:**
- `LIKE '%penalties%'` — o `%` é um curinga que representa qualquer sequência de caracteres
- `GROUP BY "Year"` — agrupa os resultados por edição

**Resultado:**

| Year | quantidade_de_jogos_terminaram_penaltis |
|---|---|
| 1982 | 1 |
| 1986 | 3 |
| 1990 | 4 |
| 1994 | 3 |
| 1998 | 3 |
| 2002 | 2 |
| 2006 | 4 |
| 2010 | 2 |
| 2014 | 4 |
| 2018 | 4 |

> 📌 A disputa de pênaltis só passou a ser registrada a partir de 1982. As edições de 1990, 2006, 2014 e 2018 foram as que tiveram mais jogos decididos nos pênaltis (4 cada).

---

### 9. Ano e país-sede de cada Copa

```sql
SELECT 
    Year,
    "Home Team"
FROM 
    world_cup_matches
WHERE 
    "Host Team" = 'TRUE'
GROUP BY
    "Year";
```

**O que faz:** Identifica o país-sede de cada Copa do Mundo, listando o ano e o nome do país que sediou aquela edição.

**Por que foi feita:** A coluna `Host Team` marca quando o time mandante é o país-sede. Como o país-sede joga como mandante em todos os seus jogos, filtrando por `Host Team = TRUE` e agrupando por ano, conseguimos identificar qual país sediou cada edição.

**Funções e conceitos usados:**
- `WHERE "Host Team" = 'TRUE'` — filtra apenas as partidas do país-sede
- `GROUP BY "Year"` — garante que cada ano apareça apenas uma vez no resultado
- `SELECT "Home Team"` traz o nome do país-sede pois ele sempre atua como mandante

**Resultado:**

| Year | Home Team (País-Sede) |
|---|---|
| 1930 | Uruguay |
| 1934 | Italy |
| 1938 | France |
| 1950 | Brazil |
| 1954 | Switzerland |
| 1958 | Sweden |
| 1962 | Chile |
| 1966 | England |
| 1970 | Mexico |
| 1974 | Germany |
| 1978 | Argentina |
| 1982 | Spain |
| 1986 | Mexico |
| 1990 | Italy |
| 1994 | United States |
| 1998 | France |
| 2002 | Japan |
| 2006 | Germany |
| 2010 | South Africa |
| 2014 | Brazil |
| 2018 | Russia |

---


---

*Análise realizada com SQLite sobre o dataset `world_cup_matches.csv` contendo 900 partidas históricas da Copa do Mundo.*
