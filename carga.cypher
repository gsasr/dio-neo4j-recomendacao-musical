// Restrições de identidade. Todos os registros pertencem à amostra fictícia.
CREATE CONSTRAINT ouvinte_id IF NOT EXISTS FOR (o:Ouvinte) REQUIRE o.id IS UNIQUE;
CREATE CONSTRAINT faixa_id IF NOT EXISTS FOR (f:Faixa) REQUIRE f.id IS UNIQUE;
CREATE CONSTRAINT artista_nome IF NOT EXISTS FOR (a:Artista) REQUIRE a.nome IS UNIQUE;
CREATE CONSTRAINT genero_nome IF NOT EXISTS FOR (g:Genero) REQUIRE g.nome IS UNIQUE;

UNWIND [{id:'lia',nome:'Lia'}, {id:'noa',nome:'Noa'}, {id:'maia',nome:'Maia'},
        {id:'davi',nome:'Davi'}, {id:'rui',nome:'Rui'}, {id:'sol',nome:'Sol'}] AS dado
MERGE (o:Ouvinte {id:dado.id}) SET o.nome=dado.nome;

UNWIND [{id:'f1',nome:'Aurora',artista:'Luzes do Sul',genero:'Indie'},
        {id:'f2',nome:'Fim de Tarde',artista:'Luzes do Sul',genero:'Indie'},
        {id:'f3',nome:'Maré Clara',artista:'Farol Trio',genero:'Jazz'},
        {id:'f4',nome:'Pátio Azul',artista:'Farol Trio',genero:'Jazz'},
        {id:'f5',nome:'Atlas de Vidro',artista:'Via Lunar',genero:'Eletrônica'},
        {id:'f6',nome:'Cais',artista:'Banda Mar',genero:'Instrumental'},
        {id:'f7',nome:'Linha do Horizonte',artista:'Banda Mar',genero:'Instrumental'}] AS dado
MERGE (f:Faixa {id:dado.id}) SET f.nome=dado.nome
MERGE (a:Artista {nome:dado.artista})
MERGE (g:Genero {nome:dado.genero})
MERGE (f)-[:GRAVADA_POR]->(a)
MERGE (f)-[:DO_GENERO]->(g);

// Uma aresta binária por combinação de ouvinte e faixa.
UNWIND [{ouvinte:'lia',faixas:['f1','f2']}, {ouvinte:'noa',faixas:['f1','f2','f3']},
        {ouvinte:'maia',faixas:['f2','f3','f4']}, {ouvinte:'davi',faixas:['f1','f5']},
        {ouvinte:'rui',faixas:['f6','f7']}] AS dado
MATCH (o:Ouvinte {id:dado.ouvinte})
UNWIND dado.faixas AS faixa
MATCH (f:Faixa {id:faixa})
MERGE (o)-[:OUVIU]->(f);
