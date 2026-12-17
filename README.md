# Recomendação musical explicável com Neo4j

Desafio da formação Neo4j da DIO, desenvolvido com apoio de IA. O projeto sugere faixas inéditas a um ouvinte com base na semelhança entre históricos de escuta. Os nomes, perfis e interações são fictícios.

## Grafo e algoritmo


a
```mermaid
flowchart LR
    O["Ouvinte · id, nome"] -->|OUVIU| F["Faixa · id, nome"]
    F -->|GRAVADA_POR| A["Artista · nome"]
    F -->|DO_GENERO| G["Genero · nome"]
```

A consulta usa a similaridade de Jaccard (interseção dividida pela união dos conjuntos de faixas ouvidas). Cada faixa candidata recebe a soma das similaridades dos ouvintes que a escutaram. O código exclui o histórico da pessoa-alvo, ordena empates pelo identificador da faixa e retorna os ouvintes e faixas em comum para justificar cada resultado.

## Executar

1. Abra um banco de teste no Neo4j Browser.
2. Execute os comandos de [carga.cypher](carga.cypher), um por vez ou com `cypher-shell -f carga.cypher`. A amostra está definida por listas literais no próprio script e a carga é idempotente.
3. Execute [recomendacao.cypher](recomendacao.cypher). Troque o parâmetro indicado no início do arquivo para testar outro perfil.

## Perguntas e resultados esperados

- **O que Lia ouviria a seguir?** Maré Clara (0,9167), Atlas de Vidro (0,3333) e Pátio Azul (0,25), nessa ordem.
- **Por que sugerir Maré Clara?** Noa compartilha duas das faixas de Lia e Maia compartilha uma. Os dois ouviram Maré Clara.
- **O que ocorre sem histórico ou afinidade?** A consulta retorna zero resultados, sem fabricar recomendações.

```mermaid
flowchart TD
    Lia -->|ouviu| Aurora
    Lia -->|ouviu| FimDeTarde["Fim de Tarde"]
    Noa -->|ouviu| Aurora
    Noa -->|ouviu| FimDeTarde
    Maia -->|ouviu| FimDeTarde
    Noa -->|ouviu| Mare["Maré Clara"]
    Maia -->|ouviu| Mare
```

Modelo com dados pequenos para inspecionar manualmente. A pontuação não representa probabilidade, ignora a ordem dos eventos e depende da existência de históricos em comum.
