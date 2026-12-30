unit upersonagens_data;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Ucore, upersonagens_catalogo;

procedure PopularCatalogoEfugio(Gerenciador: TGerenciadorCatalogoMesa);

implementation

procedure AddHabArr(var Arr: array of THabilidadeTemplate; Idx: Integer;
  const ANome, ADescricao: string; const ACusto: string = ''; const ALimite: string = '';
  AEhSpoiler: Boolean = False);
begin
  Arr[Idx].Nome := ANome;
  Arr[Idx].Descricao := ADescricao;
  Arr[Idx].Custo := ACusto;
  Arr[Idx].Limite := ALimite;
  Arr[Idx].Requisito := '';
  Arr[Idx].DesbloqueadaInicialmente := True;
  Arr[Idx].SemDescricaoNaFonte := False;
  Arr[Idx].EhSpoilerMestre := AEhSpoiler;
end;

procedure AddLemArr(var Arr: array of TLembrancaTemplate; Idx: Integer;
  const ANivel, ATexto: string; AEhSpoiler: Boolean = False);
begin
  Arr[Idx].Nivel := ANivel;
  Arr[Idx].Texto := ATexto;
  Arr[Idx].EhSpoilerMestre := AEhSpoiler;
end;

function CriarAlanBatista: TPersonagemTemplate;
begin
  Result := TPersonagemTemplate.Create;
  with Result do
  begin
    Id := 'alan-batista';
    NomeExibicao := 'Alan Batista';
    Categoria := catNormal;
    Dificuldade := difPesadelo;
    RetratoArquivo := 'assets/retratos/alan-batista.png';
    LigacaoEnredo := 'Média';
    Altura := '1.70m';
    IdadeTexto := '19 Anos';
    Nacionalidade := 'Brasileiro';
    Tendencia := 'Caótico Mau';
    Linguas := 'Português; Inglês e Francês';
    Conceito := '1.74m/23 anos/Brasileiro/Caótico Mal/Paladar Aguçado/Um autêntico alquimista sabe tudo. Sempre bem informado, Alan usa as melhores estratégias possíveis, jogando sujo quando necessário';
    Citacao := '"Por que acha que irei contribuir a essa loucura? Fique longe de mim!"';
    DivergenciaNota := 'OneNote (Vida 11, San 14, Arm 1/1/0/0/1, Mov 9m, PESADELO) diverge do Discord (Vida 9, San 15, Arm 3/2/1/0/4, Mov 12m, Difícil).';

    VidaMax := 11; SanidadeMax := 14;
    ArmCON := 1; ArmPER := 1; ArmCOR := 0; ArmFIS := 0; ArmCRB := 1;
    Corpo := 0; Movimento := 9;
    RublosIniciais := 400;
    ExigeEscolhaPocoes := True;

    NotasPublicas.Add('Tem uma bolsa com diversas poções dentro (começa com 10 poções à escolha).');
    NotasPublicas.Add('É um estrategista, mas não gosta de ficar no fronte.');
    NotasPublicas.Add('Mente frágil, facilmente manipulável, extremamente narcisista.');

    AdicionarPericia('Alquimia', 'Cognição', 70, tpNormal, 35, 14, False, True);
    AdicionarPericia('Inteligência', 'Cognição', 80);
    AdicionarPericia('Poder', 'Cognição', 30);
    AdicionarPericia('Psicologia', 'Cognição', 70);
    AdicionarPericia('Medicina', 'Cognição', 50);
    AdicionarPericia('Primeiros Socorros', 'Cognição', 50);
    AdicionarPericia('Cognição', 'Cognição', 60);

    AdicionarPericia('Acrobacia', 'Físico', 40, tpNormal, 20, 10, True);
    AdicionarPericia('Arremesso', 'Físico', 70);
    AdicionarPericia('Atletismo', 'Físico', 40);
    AdicionarPericia('Constituição', 'Físico', 40);
    AdicionarPericia('Destreza', 'Físico', 70);
    AdicionarPericia('Força', 'Físico', 30);
    AdicionarPericia('Físico', 'Físico', 40);

    AdicionarPericia('Avaliação', 'Diligência', 30);
    AdicionarPericia('Escutar', 'Diligência', 50);
    AdicionarPericia('Encontrar', 'Diligência', 50);
    AdicionarPericia('Furtividade', 'Diligência', 60);
    AdicionarPericia('Diligência', 'Diligência', 50);

    AdicionarPericia('Aparência', 'Interpessoal', 60);
    AdicionarPericia('Intimidar', 'Interpessoal', 20);
    AdicionarPericia('Lábia', 'Interpessoal', 60);
    AdicionarPericia('Interpessoal', 'Interpessoal', 40);

    AdicionarPericia('Atirar (pistolas)', 'Batalha', 30);
    AdicionarPericia('Atirar (Pesadas)', 'Batalha', 20);
    AdicionarPericia('Bloqueio', 'Batalha', 30);
    AdicionarPericia('Esquiva', 'Batalha', 50);
    AdicionarPericia('Luta', 'Batalha', 40);
    AdicionarPericia('Batalha', 'Batalha', 40);

    AdicionarPericia('Curiosidades', 'Geral', 60);
    AdicionarPericia('Mecânica', 'Geral', 30);
    AdicionarPericia('Sobrevivência', 'Geral', 40);
    AdicionarPericia('Linguagem', 'Geral', 60);
    AdicionarPericia('Geral', 'Geral', 40);

    AdicionarHabilidade('Alquimia', 'Começa com 10 poções de sua escolha, podendo criar mais com os ingredientes necessários.');
    AdicionarHabilidade('Organizado', 'Saque rápido para poções; poções de arremesso nunca causam dano em aliados.');
    AdicionarHabilidade('Perverso', 'Ao arremessar poções de efeito negativo, causa 1d3 de dano adicional.');
    AdicionarHabilidade('Sem Escrúpulos', 'Sucesso em Psicologia acumula +1 até +5 (+2 manipulação, +1 empatia); falha zera ou reduz metade.');
    AdicionarHabilidade('Humor Ácido', 'Em falha extrema social, piada ácida concede +2 no próximo teste social contra o alvo (ou -2 se falhar).');

    AdicionarLembranca('Normal/Bom/Extremo', 'Última lembrança: laboratório fazendo experimentos com poções; dor de cabeça constante; escuta várias vozes na cabeça.');
    NotasSpoilerMestre.Add('Caixa Aflição truncada no OneNote (# Aflição ****).');
  end;
end;

function CriarBentoBismark: TPersonagemTemplate;
begin
  Result := TPersonagemTemplate.Create;
  with Result do
  begin
    Id := 'bento-bismark';
    NomeExibicao := 'Bento Bismark';
    Categoria := catBonus;
    Dificuldade := difPesadelo;
    RetratoArquivo := 'assets/retratos/bento-bismark.png';
    LigacaoEnredo := 'Alta';
    Altura := '1.75m';
    IdadeTexto := '36 Anos';
    Nacionalidade := 'Alemão';
    Tendencia := 'Leal Neutro';
    Linguas := 'Alemão; Inglês e Russo';
    Conceito := '1.75m/36 Anos/Alemão/Leal Neutro/Um homem agraciado com o perdão de seu salvador, que se tornou padre para se redimir do seu passado.';
    Citacao := '"O Senhor concede redenção a todos, mas é cruel com os blasfemos."';

    VidaMax := 8; SanidadeMax := 25;
    ArmCON := 1; ArmPER := 0; ArmCOR := 2; ArmFIS := 0; ArmCRB := 5;
    Corpo := 0; Movimento := 9;
    RublosIniciais := 500;

    NotasPublicas.Add('Busca redenção pelos pecados de um passado sombrio.');
    NotasPublicas.Add('Realiza orações e maldições com bíblia e crucifixo.');
    NotasPublicas.Add('Não sabe luta corpo a corpo nem a distância.');

    AdicionarPericia('Espiritismo', 'Cognição', 60, tpNormal, 30, 12, False, True);
    AdicionarPericia('Inteligência', 'Cognição', 55);
    AdicionarPericia('Poder', 'Cognição', 70);
    AdicionarPericia('Psicologia', 'Cognição', 70);
    AdicionarPericia('Medicina', 'Cognição', 30);
    AdicionarPericia('Primeiros Socorros', 'Cognição', 25);
    AdicionarPericia('Cognição', 'Cognição', 50);

    AdicionarPericia('Acrobacia', 'Físico', 10);
    AdicionarPericia('Arremesso', 'Físico', 25);
    AdicionarPericia('Atletismo', 'Físico', 20);
    AdicionarPericia('Constituição', 'Físico', 30);
    AdicionarPericia('Destreza', 'Físico', 45);
    AdicionarPericia('Força', 'Físico', 15);
    AdicionarPericia('Físico', 'Físico', 25);

    AdicionarPericia('Avaliação', 'Diligência', 50);
    AdicionarPericia('Escutar', 'Diligência', 40);
    AdicionarPericia('Encontrar', 'Diligência', 60);
    AdicionarPericia('Furtividade', 'Diligência', 25);
    AdicionarPericia('Diligência', 'Diligência', 45);

    AdicionarPericia('Aparência', 'Interpessoal', 99, tpNormal, 50, 20);
    AdicionarPericia('Intimidar', 'Interpessoal', 15);
    AdicionarPericia('Lábia', 'Interpessoal', 55);
    AdicionarPericia('Interpessoal', 'Interpessoal', 55);

    AdicionarPericia('Atirar (pistolas)', 'Batalha', 5);
    AdicionarPericia('Atirar (Pesadas)', 'Batalha', 5);
    AdicionarPericia('Bloqueio', 'Batalha', 5);
    AdicionarPericia('Esquiva', 'Batalha', 5);
    AdicionarPericia('Luta', 'Batalha', 5);
    AdicionarPericia('Batalha', 'Batalha', 5);

    AdicionarPericia('Curiosidades', 'Geral', 35);
    AdicionarPericia('Mecânica', 'Geral', 5);
    AdicionarPericia('Sobrevivência', 'Geral', 5);
    AdicionarPericia('Fé', 'Geral', 90, tpNormal, 45, 18, False, True);
    AdicionarPericia('Linguagem', 'Geral', 90);
    AdicionarPericia('Geral', 'Geral', 45);

    AdicionarHabilidade('Fé Divina', 'Consegue recitar orações e maldições (bíblia para orações, crucifixo invertido para maldições).');
    AdicionarHabilidade('Espíritos Determinados', 'No início da batalha escolhe um aliado ou a si mesmo para ganhar 1 PS por turno até o fim.');
    AdicionarHabilidade('Inabalável', 'Não pode enlouquecer e pode usar Poder para Testes de Sanidade.');
    AdicionarHabilidade('Feito Para Durar', 'Role Espiritismo para reiniciar os turnos de morrendo de um aliado.', '1d3 PS máximo', '', 'Ação Completa+Reação');
    AdicionarHabilidade('Recuperação Sublime', 'Recupera até 10 de sanidade por sessão conforme feitos e tendência.');
    AdicionarHabilidade('Clarividência', 'Role Espiritismo para até +3 vantagens em testes Diligentes, Gerais e Cognitivos.', '1d4 PS', 'Cena');

    AdicionarLembranca('Normal/Bom/Extremo', 'Recorda nome e vida normal até um grande evento mudar seu rumo; busca redenção por pecados passados.');

    AdicionarMarca('Talar', 'Ao acertar um ataque em um marcado, ganha 3 pontos de força hereditária e remove a marca.', False, True);
    AdicionarMarca('Saulo', 'Ao acertar tiro em um marcado, cura o dano em PV temporário, remove aflição e regenera 1d6 PS.', False, True);
    AdicionarMarca('Roy', 'Alvo marcado não causa o dobro de dano nem desvantagem em reação pelo frenesi.', False, True);
    AdicionarMarca('Joshua', 'Acertar um alvo marcado remove a arma da mão ou reduz eficiência da arma.', False, True);
    AdicionarMarca('Britânico', 'Matar um alvo marcado desbloqueia uma habilidade de memória muscular e remove a marca.', False, True);
    AdicionarMarca('Jaspe', 'Alvo marcado tem fracasso garantido em ataques desarmados contra Jaspe se não tiver arma.', False, True);
    AdicionarMarca('Robert', 'Analisar alvo marcado revela ficha completa do inimigo e dá +1 ponto bônus de melhorias.', False, True);
    AdicionarMarca('Alan', 'Acertar marcado com poção espalha a marca para inimigos próximos e causa +1d6 dano.', False, True);
    AdicionarMarca('Wilhem', 'Ao atacar alvo marcado, ganha 1 ponto de habilidade para poderes de sentido.', False, True);
    AdicionarMarca('Daisuke Ira', 'Para alvos marcados, Letal Tempo não reinicia turnos ao se movimentar.', False, True);
    AdicionarMarca('Daisuke Redenção', 'Alvo marcado tem fracasso garantido em manobras desarmadas contra Daisuke.', False, True);
    AdicionarMarca('Katya', 'Acertar marcado corpo-a-corpo causa Sangrando e reduz fome para 0.', False, True);
    AdicionarMarca('Daniel', 'Vê os pontos de vida atuais de alvos marcados.', False, True);
    AdicionarMarca('Bento', 'Maldição em alvo marcado não gasta PS e é uma categoria mais rápida.', False, True);
    AdicionarMarca('Peter', 'Ao matar um alvo Marcado, ganha uma habilidade.', False, True);
    AdicionarMarca('Bóris', 'Ao...', True, True);

    NotasSpoilerMestre.Add('Oficializou casamento de Moacir, apaixonou-se pela noiva; evento trágico no casamento.');
    NotasSpoilerMestre.Add('Ao entrar na catedral: teste de Espiritismo para visão ou -1d6 sanidade.');
  end;
end;

function CriarDaniel: TPersonagemTemplate;
begin
  Result := TPersonagemTemplate.Create;
  with Result do
  begin
    Id := 'daniel';
    NomeExibicao := 'Daniel';
    Categoria := catBonus;
    Dificuldade := difPesadelo;
    RetratoArquivo := 'assets/retratos/daniel.png';
    LigacaoEnredo := 'Média';
    Altura := '1.78m';
    IdadeTexto := '28 Anos';
    Nacionalidade := 'Brasileiro';
    Tendencia := 'Neutro Bom';
    Linguas := 'Português; Inglês e Espanhol';
    Conceito := '1.93m/35 anos/Leal Bom/Um médico russo de grande estatura, barbudo de cabelos encaracolados (muito simpático, como todo bom médico). Tripas e corpos dilacerados sempre fizeram parte de sua rotina como cirurgião, então poucas imagens são verdadeiramente chocantes.';
    Citacao := '"O que está acontecendo? Quem são essas pessoas? Olá? Qual teu vulgo?"';
    DivergenciaNota := 'OneNote (Vida 13, San 18, Arm 2/1/0/0/1, Corpo 1, Mov 9m, PESADELO) diverge do Discord (Vida 14, San 40, Arm 0/0/1/3/2, Corpo 3, Mov 3m, Intermediário).';

    VidaMax := 13; SanidadeMax := 18;
    ArmCON := 2; ArmPER := 1; ArmCOR := 0; ArmFIS := 0; ArmCRB := 1;
    Corpo := 1; Movimento := 9;
    RublosIniciais := 600;

    AdicionarPericia('Cirurgia', 'Cognição', 70, tpNormal, 35, 14, False, True);
    AdicionarPericia('Inteligência', 'Cognição', 65);
    AdicionarPericia('Poder', 'Cognição', 45);
    AdicionarPericia('Psicologia', 'Cognição', 60);
    AdicionarPericia('Medicina', 'Cognição', 80, tpNormal, 40, 14, True);
    AdicionarPericia('Primeiros Socorros', 'Cognição', 65);
    AdicionarPericia('Cognição', 'Cognição', 60);

    AdicionarPericia('Acrobacia', 'Físico', 35);
    AdicionarPericia('Arremesso', 'Físico', 40);
    AdicionarPericia('Atletismo', 'Físico', 55);
    AdicionarPericia('Constituição', 'Físico', 75);
    AdicionarPericia('Destreza', 'Físico', 60);
    AdicionarPericia('Força', 'Físico', 50);
    AdicionarPericia('Físico', 'Físico', 55);

    AdicionarPericia('Avaliação', 'Diligência', 45);
    AdicionarPericia('Escutar', 'Diligência', 60);
    AdicionarPericia('Encontrar', 'Diligência', 65);
    AdicionarPericia('Furtividade', 'Diligência', 40);
    AdicionarPericia('Diligência', 'Diligência', 55);

    AdicionarPericia('Aparência', 'Interpessoal', 60);
    AdicionarPericia('Intimidar', 'Interpessoal', 25);
    AdicionarPericia('Lábia', 'Interpessoal', 55);
    AdicionarPericia('Interpessoal', 'Interpessoal', 50);

    AdicionarPericia('Atirar (pistolas)', 'Batalha', 35);
    AdicionarPericia('Atirar (Pesadas)', 'Batalha', 25);
    AdicionarPericia('Bloqueio', 'Batalha', 40);
    AdicionarPericia('Esquiva', 'Batalha', 55);
    AdicionarPericia('Luta', 'Batalha', 45);
    AdicionarPericia('Batalha', 'Batalha', 35);

    AdicionarPericia('Curiosidades', 'Geral', 60);
    AdicionarPericia('Mecânica', 'Geral', 35);
    AdicionarPericia('Sobrevivência', 'Geral', 50);
    AdicionarPericia('Linguagem', 'Geral', 65);
    AdicionarPericia('Geral', 'Geral', 50);

    AdicionarHabilidade('Médico de Campo', 'Testes de Primeiros Socorros com vantagem em combate.');
    AdicionarHabilidade('Cirurgião Experiente', 'Cirurgias complexas com Cirurgia: cura 2d6+4 vida em aliado.', '1 Kit Médico', '1 por cena');
    AdicionarHabilidade('Resiliência', 'Ao sofrer dano, teste de Constituição para reduzir dano pela metade.');
    AdicionarHabilidade('Compaixão', 'Ao curar aliado, ele recupera 1d4 de sanidade adicional.');

    AdicionarLembranca('Normal', 'Hospital, plantão movimentado; forte necessidade de ajudar mesmo arriscando a própria vida.');
    AdicionarLembranca('Bom', 'Paciente especial que prometeu salvar a qualquer custo.');
    AdicionarLembranca('Extremo', 'Lembra o nome do paciente e o que aconteceu, isso o assombra.');
    NotasSpoilerMestre.Add('Regra oculta nas lembranças: "perde o tanto de sanidade que o aliado perdeu no teste".');
  end;
end;

function CriarCobaiaFugitiva: TPersonagemTemplate;
begin
  Result := TPersonagemTemplate.Create;
  with Result do
  begin
    Id := 'cobaia-fugitiva';
    NomeExibicao := 'Cobaia Fugitiva';
    NomeDefinivelPeloJogador := True;
    Categoria := catNormal;
    Dificuldade := difFacil;
    RetratoArquivo := 'assets/retratos/cobaia-fugitiva.png';
    LigacaoEnredo := 'Baixa';
    Altura := '1.65m';
    IdadeTexto := '22 Anos';
    Nacionalidade := '???';
    Tendencia := 'Neutro Mal';
    Linguas := 'Português; Nenhuma outra';
    Conceito := '1.68m/24 Anos/Russa/Neutro mal/ Uma Moça muito inteligente e adepta; que gastou anos com a cara nos livros. Ela se recusa a fracassar, mesmo nas horas mais sombrias';
    Citacao := '"Não aguento mais, eu preciso sair daqui."';

    VidaMax := 10; SanidadeMax := 16;
    ArmCON := 1; ArmPER := 1; ArmCOR := 2; ArmFIS := 1; ArmCRB := 2;
    Corpo := 0; Movimento := 12;
    RublosIniciais := 100;

    AdicionarPericia('Mutação', 'Cognição', 60, tpNormal, 30, 12, False, True);
    AdicionarPericia('Inteligência', 'Cognição', 45);
    AdicionarPericia('Poder', 'Cognição', 55);
    AdicionarPericia('Psicologia', 'Cognição', 35);
    AdicionarPericia('Medicina', 'Cognição', 25);
    AdicionarPericia('Primeiros Socorros', 'Cognição', 30);
    AdicionarPericia('Cognição', 'Cognição', 40);

    AdicionarPericia('Acrobacia', 'Físico', 70);
    AdicionarPericia('Arremesso', 'Físico', 45);
    AdicionarPericia('Atletismo', 'Físico', 65);
    AdicionarPericia('Constituição', 'Físico', 55);
    AdicionarPericia('Destreza', 'Físico', 75);
    AdicionarPericia('Força', 'Físico', 40);
    AdicionarPericia('Físico', 'Físico', 65);

    AdicionarPericia('Avaliação', 'Diligência', 35);
    AdicionarPericia('Escutar', 'Diligência', 70);
    AdicionarPericia('Encontrar', 'Diligência', 65);
    AdicionarPericia('Furtividade', 'Diligência', 75);
    AdicionarPericia('Diligência', 'Diligência', 60);

    AdicionarPericia('Aparência', 'Interpessoal', 40);
    AdicionarPericia('Intimidar', 'Interpessoal', 20);
    AdicionarPericia('Lábia', 'Interpessoal', 35);
    AdicionarPericia('Interpessoal', 'Interpessoal', 30);

    AdicionarPericia('Atirar (pistolas)', 'Batalha', 25);
    AdicionarPericia('Atirar (Pesadas)', 'Batalha', 15);
    AdicionarPericia('Bloqueio', 'Batalha', 45);
    AdicionarPericia('Esquiva', 'Batalha', 65, tpNormal, 32, 14, True);
    AdicionarPericia('Luta', 'Batalha', 55);
    AdicionarPericia('Batalha', 'Batalha', 50);

    AdicionarPericia('Curiosidades', 'Geral', 50);
    AdicionarPericia('Mecânica', 'Geral', 30);
    AdicionarPericia('Sobrevivência', 'Geral', 60);
    AdicionarPericia('Linguagem', 'Geral', 40);
    AdicionarPericia('Geral', 'Geral', 45);

    AdicionarHabilidade('Fuga Ágil', 'Move 12m/turno e tem vantagem em Esquiva.');
    AdicionarHabilidade('Mutação Instável', '1x/cena rola 1d6: 1-2 +2 Corpo; 3-4 +3m Mov; 5-6 vantagem em Físico.', '', '1 por cena');
    AdicionarHabilidade('Resistência Sobrenatural', 'Resistência a veneno e ácido (dano pela metade).');
    AdicionarHabilidade('Sentidos Aguçados', 'Vantagem em Escutar e Encontrar.');
    AdicionarHabilidade('Pressentimento', 'Sem descrição na fonte (consta apenas na lista de apresentação).', '', '', '', True, True);

    AdicionarLembranca('Normal', 'Laboratório e experimentos dolorosos; necessidade de se esconder e sobreviver.');
    AdicionarLembranca('Bom', 'Cientista que ajudou a fugir, sentimento de gratidão.');
    AdicionarLembranca('Extremo', 'Nome do laboratório e o que tentavam fazer.');
    NotasSpoilerMestre.Add('Aflição Egoísta: desvantagem social ao tentar ajudar alguém; vantagem em Fuga e Sobrevivência.');
  end;
end;

function CriarColombiano: TPersonagemTemplate;
begin
  Result := TPersonagemTemplate.Create;
  with Result do
  begin
    Id := 'colombiano';
    NomeExibicao := 'Colombiano';
    NomeDefinivelPeloJogador := True;
    Categoria := catBonus;
    Dificuldade := difDificil;
    RetratoArquivo := 'assets/retratos/colombiano.png';
    LigacaoEnredo := 'Média';
    Altura := '1.82m';
    IdadeTexto := '34 Anos';
    Nacionalidade := 'Colombiano';
    Tendencia := 'Caótico Mau';
    Linguas := 'Espanhol; Inglês';
    Conceito := '1.82m/34 Anos/Colombiano/Caótico Mal/ Uniforme Laranja de prisioneiro, olhar insuportável, pouco amigável. Traficante, criminoso e delinquente. Ficou louco comendo bananada de macumba, depois disso nunca mais se tornou o mesmo. Seus comparsas começaram a duvidar dele, mas ele não ligava. Uma energia emanava, ele nunca entendeu o que era ou de onde vinha, mas talvez seja a única coisa da qual ele é leal, e completamente grato por isso. Desde aquele dia, ele segue caótico e livre para fazer quaisquer abominações que ele queira. Ele acabou se interessando menos nos seus comparsas, além do mais, ser alguém livre de responsabilidades mentais acabava afastando pessoas aos poucos. Ele tinha um corvo, que por algum motivo o seguia pra todos os lugares. Ele ganhou um animal de estimação depois de comer essa coisa estranha na rua. Esse pombo fala com ele a todo momento. Seu melhor amigo para bate papos. Eles se odeiam mas também se amam, vão ficar discutindo o tempo inteiro.';
    Citacao := '"EU TENHO UMA BOMBA!"';

    UsaSanidade := False;
    SanidadeOcultaNoCatalogo := True;
    VidaMax := 9; SanidadeMax := 0;
    ArmCON := 0; ArmPER := 0; ArmCOR := 1; ArmFIS := 1; ArmCRB := 4;
    Corpo := 1; Movimento := 9;
    RublosIniciais := 0;

    NotasPublicas.Add('Não possui Sanidade (completamente louco).');
    NotasPublicas.Add('Começa algemado e acompanhado de Orichá (Vida 4/4).');

    AdicionarPericia('Inteligência', 'Cognição', 25);
    AdicionarPericia('Poder', 'Cognição', 5);
    AdicionarPericia('Psicologia', 'Cognição', 5);
    AdicionarPericia('Medicina', 'Cognição', 15);
    AdicionarPericia('Primeiros Socorros', 'Cognição', 10);
    AdicionarPericia('Cognição', 'Cognição', 10);

    AdicionarPericia('Acrobacia', 'Físico', 25);
    AdicionarPericia('Arremesso', 'Físico', 25);
    AdicionarPericia('Atletismo', 'Físico', 30);
    AdicionarPericia('Constituição', 'Físico', 40);
    AdicionarPericia('Destreza', 'Físico', 35);
    AdicionarPericia('Força', 'Físico', 40);
    AdicionarPericia('Físico', 'Físico', 30);

    AdicionarPericia('Avaliação', 'Diligência', 10);
    AdicionarPericia('Escutar', 'Diligência', 20, tpNormal, 12, 5, True);
    AdicionarPericia('Encontrar', 'Diligência', 25);
    AdicionarPericia('Furtividade', 'Diligência', 20);
    AdicionarPericia('Diligência', 'Diligência', 20);

    AdicionarPericia('Aparência', 'Interpessoal', 1, tpReduzida);
    AdicionarPericia('Intimidar', 'Interpessoal', 99, tpNormal, 50, 20);
    AdicionarPericia('Lábia', 'Interpessoal', 10);
    AdicionarPericia('Interpessoal', 'Interpessoal', 35);

    AdicionarPericia('Atirar (Leves)', 'Batalha', 50);
    AdicionarPericia('Atirar (Pesadas)', 'Batalha', 50);
    AdicionarPericia('Bloqueio', 'Batalha', 15);
    AdicionarPericia('Esquiva', 'Batalha', 5);
    AdicionarPericia('Luta', 'Batalha', 35);
    AdicionarPericia('Batalha', 'Batalha', 30);

    AdicionarPericia('Curiosidades', 'Geral', 5);
    AdicionarPericia('Crime', 'Geral', 60, tpNormal, 30, 12, False, True);
    AdicionarPericia('Mecânica', 'Geral', 5);
    AdicionarPericia('Sobrevivência', 'Geral', 25);
    AdicionarPericia('Sorte', 'Geral', 30);
    AdicionarPericia('Linguagem', 'Geral', 5);
    AdicionarPericia('Geral', 'Geral', 15);

    AdicionarHabilidade('Loucura', 'Não pode ser derrubado/empurrado/agarrado; atitudes insanas dão vantagem (até 5d100); imune à insanidade.');
    AdicionarHabilidade('Sangue Fervendo', 'Ao entrar em Morrendo, continua de pé atacando quem o derrubou até um dos dois morrer.');
    AdicionarHabilidade('Re-Rolada', 'Resultado 69, 96, 6 ou 9 permite rolar novamente (vale o novo).');
    AdicionarHabilidade('Incontrolável', 'Contra-ataques ilimitados; empate no contra-ataque conta como acerto.');
    AdicionarHabilidade('No Toque', 'Inimigo que contra-ataca pode ser intimidado após o contra-ataque.');
    AdicionarHabilidade('Persistência', 'Sem descrição na ficha (consta na apresentação).', '', '', '', True, True);
    AdicionarHabilidade('Livre!', 'Sem descrição na ficha (consta na apresentação).', '', '', '', True, True);

    AdicionarLembranca('Normal', 'Comeu doce estranho com símbolo amarelo e velas negras; nunca mais foi o mesmo.');
    AdicionarLembranca('Bom', 'Afastou-se dos comparsas; o corvo/pombo Orichá começou a falar com ele.');
    AdicionarLembranca('Extremo', 'Sequestrado em contêiner; ao sair gritou "EU TENHO UMA BOMBA!".');

    NotasSpoilerMestre.Add('Orichá (Vida 4/4, Cognição 99) possui Cegar, Arranhão (1d2 CRB), Pedrada, Do Além (Ambages), Previsão, O Pacto e Carniceiro.');
  end;
end;

function CriarDaisukeSatou: TPersonagemTemplate;
var
  CamIra, CamRed: TCaminhoVariante;
begin
  Result := TPersonagemTemplate.Create;
  with Result do
  begin
    Id := 'daisuke-satou';
    NomeExibicao := 'Daisuke Satou';
    Categoria := catBonus;
    Dificuldade := difMuitoFacil;
    RetratoArquivo := 'assets/retratos/daisuke-casual.png';
    LigacaoEnredo := 'Média';
    Altura := '1.67m';
    IdadeTexto := '63 Anos';
    Nacionalidade := 'Japonês';
    Tendencia := 'Leal Neutro';
    Linguas := 'Japonês; Inglês';
    Conceito := 'Japonês/1.67m/63 Anos/Leal Neutro/Um Samurai da "Velha guarda", aposentado há tempos. Escolha qual caminho Daisuke tomou: O Caminho da Ira ou da Redenção.' + LineEnding +
      '     Ira: Você permanece rancoroso desde que seu clã foi absolvido. Sua vila foi atacada por soldados, Você Protegeu a Vila antes de ser pego, com espada e quimono.' + LineEnding +
      '     Redenção: Algo aconteceu no passado. Por algum motivo você nunca mais usará armas para combater e fará o possível para não tirar mais vidas. Você foi capturado nas mesmas circunstâncias, mas sem revidar. Usando uma roupa casual preta.';
    Citacao := '"..."';

    ArmaduraOcultaNoCatalogo := True;
    ExigeEscolhaCaminho := True;
    VidaMax := 13; SanidadeMax := 30;
    ArmCON := 0; ArmPER := 1; ArmCOR := 1; ArmFIS := 1; ArmCRB := 3;
    Corpo := 1; Movimento := 15;
    RublosIniciais := 0;

    AdicionarPericia('Inteligência', 'Cognição', 50);
    AdicionarPericia('Poder', 'Cognição', 60);
    AdicionarPericia('Psicologia', 'Cognição', 60);
    AdicionarPericia('Medicina', 'Cognição', 30);
    AdicionarPericia('Primeiros Socorros', 'Cognição', 25);
    AdicionarPericia('Cognição', 'Cognição', 45);

    AdicionarPericia('Acrobacia', 'Físico', 70);
    AdicionarPericia('Arremesso', 'Físico', 20);
    AdicionarPericia('Atletismo', 'Físico', 50);
    AdicionarPericia('Constituição', 'Físico', 50);
    AdicionarPericia('Destreza', 'Físico', 85);
    AdicionarPericia('Força', 'Físico', 45);
    AdicionarPericia('Físico', 'Físico', 55);

    AdicionarPericia('Avaliação', 'Diligência', 20);
    AdicionarPericia('Escutar', 'Diligência', 60);
    AdicionarPericia('Encontrar', 'Diligência', 30);
    AdicionarPericia('Furtividade', 'Diligência', 55);
    AdicionarPericia('Diligência', 'Diligência', 40);

    AdicionarPericia('Aparência', 'Interpessoal', 50);
    AdicionarPericia('Intimidar', 'Interpessoal', 30);
    AdicionarPericia('Lábia', 'Interpessoal', 50);
    AdicionarPericia('Interpessoal', 'Interpessoal', 45);

    AdicionarPericia('Atirar (Leves)', 'Batalha', 10);
    AdicionarPericia('Atirar (Pesadas)', 'Batalha', 5);
    AdicionarPericia('Bloqueio', 'Batalha', 30);
    AdicionarPericia('Esquiva', 'Batalha', 35);
    AdicionarPericia('Luta', 'Batalha', 80);
    AdicionarPericia('Manobras', 'Batalha', 70, tpNormal, 35, 14, False, True);
    AdicionarPericia('Refletir Balas', 'Batalha', 70, tpNormal, 35, 14, False, True);
    AdicionarPericia('Batalha', 'Batalha', 40);

    AdicionarPericia('Curiosidades', 'Geral', 5);
    AdicionarPericia('Mecânica', 'Geral', 5);
    AdicionarPericia('Sobrevivência', 'Geral', 20);
    AdicionarPericia('Sorte', 'Geral', 15);
    AdicionarPericia('Linguagem', 'Geral', 5);
    AdicionarPericia('Geral', 'Geral', 10);

    // Caminho Ira
    CamIra.Nome := 'Ira';
    CamIra.Descricao := 'Quimono e katana; rancoroso pela vila atacada, busca vingança.';
    CamIra.RetratoArquivo := 'assets/retratos/daisuke-kimono.png';
    CamIra.ArmCON := 0; CamIra.ArmPER := 1; CamIra.ArmCOR := 3; CamIra.ArmFIS := 2; CamIra.ArmCRB := 0;
    CamIra.PericiaEspecialNome := 'Refletir Balas';
    CamIra.PericiaEspecialValor := 70;
    SetLength(CamIra.Habilidades, 4);
    AddHabArr(CamIra.Habilidades, 0, 'Letal Tempo (Ira)', 'Cada turno atacando com arma cortante dá ataque extra (até 5, duas mãos até 6).');
    AddHabArr(CamIra.Habilidades, 1, 'Serviçal do Samurai', 'Bainha dá +1 Slot G só para espada; saque rápido da katana.');
    AddHabArr(CamIra.Habilidades, 2, 'Duelo Rápido', '+3m movimento e causa Marcado ao sacar katana.', '', '', True);
    AddHabArr(CamIra.Habilidades, 3, 'Corte Relâmpago', 'Contra-ataca atirador sem barreira com katana (Teste de Refletir Balas).');
    SetLength(CamIra.Lembrancas, 4);
    AddLemArr(CamIra.Lembrancas, 0, 'Fracasso', 'Chuva e lâminas; foi samurai, mais nada.');
    AddLemArr(CamIra.Lembrancas, 1, 'Normal', 'Samurai que perdeu tudo que amava e jurou vingança.');
    AddLemArr(CamIra.Lembrancas, 2, 'Bom', 'Nome de quem destruiu a vila e onde estão.');
    AddLemArr(CamIra.Lembrancas, 3, 'Extremo', 'Juramento de sangue; katana é o que resta do clã.');
    AdicionarCaminho(CamIra);

    // Caminho Redencao
    CamRed.Nome := 'Redenção';
    CamRed.Descricao := 'Roupa casual preta; nunca mais empunhará armas nem tirará vidas.';
    CamRed.RetratoArquivo := 'assets/retratos/daisuke-casual.png';
    CamRed.ArmCON := 0; CamRed.ArmPER := 1; CamRed.ArmCOR := 1; CamRed.ArmFIS := 1; CamRed.ArmCRB := 3;
    CamRed.PericiaEspecialNome := 'Manobras';
    CamRed.PericiaEspecialValor := 70;
    SetLength(CamRed.Habilidades, 5);
    AddHabArr(CamRed.Habilidades, 0, 'Letal Tempo (Redenção)', 'Ataque desarmado acerta 1/2/3 socos por grau de sucesso.');
    AddHabArr(CamRed.Habilidades, 1, 'Concentração Interior', 'Fim de sessão, teste de Poder dá até 3 bônus na próxima sessão.');
    AddHabArr(CamRed.Habilidades, 2, 'Desvio', 'Esquiva flechas/virotes/arremessos sem cobertura com vantagem.');
    AddHabArr(CamRed.Habilidades, 3, 'Pontos de Pressão', 'Dano atravessa armadura (Teste de Manobras).');
    AddHabArr(CamRed.Habilidades, 4, 'Poupar', 'Só golpes não letais; zerar PV deixa inconsciente em vez de Morrendo.');
    SetLength(CamRed.Lembrancas, 4);
    AddLemArr(CamRed.Lembrancas, 0, 'Fracasso', 'Ventania e folhas; foi samurai, mais nada.');
    AddLemArr(CamRed.Lembrancas, 1, 'Normal', 'Abandonou a espada e buscou paz interior.');
    AddLemArr(CamRed.Lembrancas, 2, 'Bom', 'Motivo de abandonar a espada e quem prometeu proteger.');
    AddLemArr(CamRed.Lembrancas, 3, 'Extremo', 'Juramento de nunca tirar vida; missão proteger inocentes.');
    AdicionarCaminho(CamRed);

    NotasSpoilerMestre.Add('Ao enlouquecer comete Sepukku; katana possui espírito vingativo.');
  end;
end;

function CriarJaspeProcur: TPersonagemTemplate;
begin
  Result := TPersonagemTemplate.Create;
  with Result do
  begin
    Id := 'jaspe-procur';
    NomeExibicao := 'Jaspe Procur';
    Categoria := catNormal;
    Dificuldade := difIntermediario;
    RetratoArquivo := 'assets/retratos/jaspe-procur.png';
    LigacaoEnredo := 'Alta';
    Altura := '1.72m';
    IdadeTexto := '26 Anos';
    Nacionalidade := 'Brasileiro';
    Tendencia := 'Neutro';
    SentidoAgucado := 'Visão aguçada';
    Linguas := 'Português; Inglês';
    Conceito := '1.76m/32 anos/Leal Neutro/Brasileiro/Visão aguçada/Jaspe, mais conhecido como "Jaspe do taekwondo", é um Professor de Taekwondo, Fotógrafo e jornalista. Planeja investigar e desmascarar uma organização secreta e levar a público';
    Citacao := '"Eu tento não pensar muito nisso, as coisas nunca correm da forma que esperamos. O que me resta é lutar."';

    VidaMax := 11; SanidadeMax := 20;
    ArmCON := 1; ArmPER := 2; ArmCOR := 0; ArmFIS := 1; ArmCRB := 2;
    Corpo := 0; Movimento := 9;
    RublosIniciais := 450;

    AdicionarPericia('Fotografia', 'Cognição', 75, tpNormal, 37, 15, False, True);
    AdicionarPericia('Inteligência', 'Cognição', 65);
    AdicionarPericia('Poder', 'Cognição', 50);
    AdicionarPericia('Psicologia', 'Cognição', 60);
    AdicionarPericia('Medicina', 'Cognição', 30);
    AdicionarPericia('Primeiros Socorros', 'Cognição', 35);
    AdicionarPericia('Cognição', 'Cognição', 55);

    AdicionarPericia('Acrobacia', 'Físico', 55);
    AdicionarPericia('Arremesso', 'Físico', 40);
    AdicionarPericia('Atletismo', 'Físico', 50);
    AdicionarPericia('Constituição', 'Físico', 45);
    AdicionarPericia('Destreza', 'Físico', 65);
    AdicionarPericia('Força', 'Físico', 35);
    AdicionarPericia('Físico', 'Físico', 50);

    AdicionarPericia('Avaliação', 'Diligência', 65);
    AdicionarPericia('Escutar', 'Diligência', 70);
    AdicionarPericia('Encontrar', 'Diligência', 80);
    AdicionarPericia('Furtividade', 'Diligência', 65);
    AdicionarPericia('Diligência', 'Diligência', 70);

    AdicionarPericia('Aparência', 'Interpessoal', 55);
    AdicionarPericia('Intimidar', 'Interpessoal', 25);
    AdicionarPericia('Lábia', 'Interpessoal', 60);
    AdicionarPericia('Interpessoal', 'Interpessoal', 50);

    AdicionarPericia('Atirar (pistolas)', 'Batalha', 40);
    AdicionarPericia('Atirar (Pesadas)', 'Batalha', 25);
    AdicionarPericia('Bloqueio', 'Batalha', 35);
    AdicionarPericia('Esquiva', 'Batalha', 60);
    AdicionarPericia('Luta', 'Batalha', 40);
    AdicionarPericia('Batalha', 'Batalha', 35);

    AdicionarPericia('Curiosidades', 'Geral', 70);
    AdicionarPericia('Mecânica', 'Geral', 45);
    AdicionarPericia('Sobrevivência', 'Geral', 50);
    AdicionarPericia('Linguagem', 'Geral', 60);
    AdicionarPericia('Geral', 'Geral', 55);

    AdicionarHabilidade('Olho Clínico', 'Vantagem em Encontrar e Avaliação para detalhes.');
    AdicionarHabilidade('Câmera Amaldiçoada', 'Captura entidades invisíveis.', '1 Carga da Câmera');
    AdicionarHabilidade('Fuga Rápida', 'Move 12m/turno fugindo de perigo.');
    AdicionarHabilidade('Intuição', '1x/sessão pergunta ao mestre e recebe resposta vaga mas útil.', '', '1 por sessão');

    AdicionarLembranca('Normal', 'Investigando desaparecimento em cidade pequena.');
    AdicionarLembranca('Bom', 'Foto de algo que não deveria existir; passou a ser perseguido.');
    AdicionarLembranca('Extremo', 'Lembra o que estava na foto e quem o perseguia.');
    NotasSpoilerMestre.Add('Câmera Amaldiçoada (5/5): Capturar Entidade (1 carga), Flash Cegante 5m (2 cargas), Revelar Verdade (3 cargas).');
  end;
end;

function CriarJoshuaPrado: TPersonagemTemplate;
begin
  Result := TPersonagemTemplate.Create;
  with Result do
  begin
    Id := 'joshua-prado';
    NomeExibicao := 'Joshua Prado';
    Categoria := catNormal;
    Dificuldade := difIntermediario;
    RetratoArquivo := 'assets/retratos/joshua-prado.png';
    LigacaoEnredo := 'Média';
    Altura := '1.80m';
    IdadeTexto := '30 Anos';
    Nacionalidade := 'Brasileiro';
    Tendencia := 'Leal Bom';
    Linguas := 'Português; Inglês';
    Conceito := '1.78m/27 anos/Neutro/Holandês/Cabelos e pele escura. Um mestre armeiro de armas do exército e assistente de engenharia';
    Citacao := '';

    VidaMax := 12; SanidadeMax := 15;
    ArmCON := 2; ArmPER := 1; ArmCOR := 1; ArmFIS := 2; ArmCRB := 1;
    Corpo := 1; Movimento := 9;
    RublosIniciais := 700;
    ExigeEscolhaFobia := True;

    AdicionarPericia('Tática Militar', 'Cognição', 70, tpNormal, 35, 14, False, True);
    AdicionarPericia('Inteligência', 'Cognição', 55);
    AdicionarPericia('Poder', 'Cognição', 60);
    AdicionarPericia('Psicologia', 'Cognição', 50);
    AdicionarPericia('Medicina', 'Cognição', 40);
    AdicionarPericia('Primeiros Socorros', 'Cognição', 55);
    AdicionarPericia('Cognição', 'Cognição', 45);

    AdicionarPericia('Acrobacia', 'Físico', 50);
    AdicionarPericia('Arremesso', 'Físico', 55);
    AdicionarPericia('Atletismo', 'Físico', 70);
    AdicionarPericia('Constituição', 'Físico', 65);
    AdicionarPericia('Destreza', 'Físico', 60);
    AdicionarPericia('Força', 'Físico', 65);
    AdicionarPericia('Físico', 'Físico', 65);

    AdicionarPericia('Avaliação', 'Diligência', 45);
    AdicionarPericia('Escutar', 'Diligência', 60);
    AdicionarPericia('Encontrar', 'Diligência', 65);
    AdicionarPericia('Furtividade', 'Diligência', 50);
    AdicionarPericia('Diligência', 'Diligência', 55);

    AdicionarPericia('Aparência', 'Interpessoal', 60);
    AdicionarPericia('Intimidar', 'Interpessoal', 65);
    AdicionarPericia('Lábia', 'Interpessoal', 45);
    AdicionarPericia('Interpessoal', 'Interpessoal', 50);

    AdicionarPericia('Atirar (pistolas)', 'Batalha', 75);
    AdicionarPericia('Atirar (Pesadas)', 'Batalha', 65);
    AdicionarPericia('Bloqueio', 'Batalha', 60);
    AdicionarPericia('Esquiva', 'Batalha', 65);
    AdicionarPericia('Luta', 'Batalha', 70);
    AdicionarPericia('Batalha', 'Batalha', 65);

    AdicionarPericia('Curiosidades', 'Geral', 45);
    AdicionarPericia('Mecânica', 'Geral', 55);
    AdicionarPericia('Sobrevivência', 'Geral', 65);
    AdicionarPericia('Linguagem', 'Geral', 50);
    AdicionarPericia('Geral', 'Geral', 50);

    AdicionarHabilidade('Treinamento Militar', 'Vantagem em Atirar e Luta em combate organizado.');
    AdicionarHabilidade('Reflexos Rápidos', 'Reage duas vezes por turno.');
    AdicionarHabilidade('Liderança', 'Aliados próximos têm vantagem em Poder e Psicologia.');
    AdicionarHabilidade('Fobia', 'Escolha uma fobia; confrontado, desvantagem em todos os testes e perde 1d6 sanidade/turno.');

    AdicionarLembranca('Normal', 'Missão militar em zona de guerra; proteger os outros.');
    AdicionarLembranca('Bom', 'Perdeu companheiro de equipe e jurou nunca repetir.');
    AdicionarLembranca('Extremo', 'Nome do companheiro e o que aconteceu na missão.');
    NotasSpoilerMestre.Add('Caixa Tratar Arma: Limpeza (não trava), Modificação (acessórios) e Recarga Rápida (movimento).');
  end;
end;

function CriarKatyaIvanev: TPersonagemTemplate;
begin
  Result := TPersonagemTemplate.Create;
  with Result do
  begin
    Id := 'katya-ivanev';
    NomeExibicao := 'Katya Ivanev';
    Categoria := catBonus;
    Dificuldade := difPesadelo;
    RetratoArquivo := 'assets/retratos/katya-ivanev.png';
    LigacaoEnredo := 'Alta';
    Altura := '1.75m';
    IdadeTexto := '24 Anos';
    Nacionalidade := 'Russa';
    Tendencia := 'Caótica Neutra';
    SentidoAgucado := 'Olfato aguçado';
    Linguas := 'Russo; Inglês';
    Conceito := '1.65m/Russa/Caótico Neutro/Oufato aguçado/Olhos escuros puxados, Pele branca acinzentada, cabelo escuro longo amarrado. veste um Casaco de Pele branco com colete e Calças de tecido simples. Uma sobrevivente faminta, caçadora e astuta';
    Citacao := '"Você encontrou comida? Eu estou morrendo de fome."';
    DivergenciaNota := 'OneNote traz PESADELO e duas tabelas de Fome (A: 0/100 vs B: 50/100); Discord traz Fácil (Arremesso 85, Sobrevivência 80).';

    VidaMax := 12; SanidadeMax := 14;
    ArmCON := 1; ArmPER := 2; ArmCOR := 2; ArmFIS := 1; ArmCRB := 3;
    Corpo := 1; Movimento := 12;
    RublosIniciais := 300;
    ExigeEscolhaArmaInicial := True;

    AdicionarPericia('Caça', 'Cognição', 75, tpNormal, 37, 15, False, True);
    AdicionarPericia('Inteligência', 'Cognição', 50);
    AdicionarPericia('Poder', 'Cognição', 55);
    AdicionarPericia('Psicologia', 'Cognição', 45);
    AdicionarPericia('Medicina', 'Cognição', 35);
    AdicionarPericia('Primeiros Socorros', 'Cognição', 40);
    AdicionarPericia('Cognição', 'Cognição', 45);

    AdicionarPericia('Acrobacia', 'Físico', 65);
    AdicionarPericia('Arremesso', 'Físico', 65);
    AdicionarPericia('Atletismo', 'Físico', 70);
    AdicionarPericia('Constituição', 'Físico', 60);
    AdicionarPericia('Destreza', 'Físico', 70);
    AdicionarPericia('Força', 'Físico', 60);
    AdicionarPericia('Físico', 'Físico', 65);

    AdicionarPericia('Avaliação', 'Diligência', 50);
    AdicionarPericia('Escutar', 'Diligência', 70);
    AdicionarPericia('Encontrar', 'Diligência', 75);
    AdicionarPericia('Furtividade', 'Diligência', 75);
    AdicionarPericia('Diligência', 'Diligência', 65);

    AdicionarPericia('Aparência', 'Interpessoal', 60);
    AdicionarPericia('Intimidar', 'Interpessoal', 55);
    AdicionarPericia('Lábia', 'Interpessoal', 40);
    AdicionarPericia('Interpessoal', 'Interpessoal', 40);

    AdicionarPericia('Atirar (pistolas)', 'Batalha', 45);
    AdicionarPericia('Atirar (Pesadas)', 'Batalha', 35);
    AdicionarPericia('Bloqueio', 'Batalha', 55);
    AdicionarPericia('Esquiva', 'Batalha', 65);
    AdicionarPericia('Luta', 'Batalha', 70);
    AdicionarPericia('Batalha', 'Batalha', 60);

    AdicionarPericia('Curiosidades', 'Geral', 50);
    AdicionarPericia('Mecânica', 'Geral', 35);
    AdicionarPericia('Sobrevivência', 'Geral', 70);
    AdicionarPericia('Linguagem', 'Geral', 30, tpNormal, 30, 15, True);
    AdicionarPericia('Geral', 'Geral', 55);

    AdicionarHabilidade('Caçadora Experiente', 'Vantagem em Caça e Sobrevivência para rastrear e caçar.');
    AdicionarHabilidade('Sentidos Aguçados', 'Vantagem em Escutar e Encontrar.');
    AdicionarHabilidade('Fúria Selvagem', 'Em combate +2 Corpo e vantagem em Luta por 3 turnos.');
    AdicionarHabilidade('Emoção', 'Quando aliado cai em batalha, vantagem em todos os testes por 2 turnos e recupera 1d6 sanidade.');
    AdicionarHabilidade('Revigorar', 'Consta só na lista de apresentação (substituída por Emoção na ficha).', '', '', '', True, True);
    AdicionarHabilidade('Fúria do Tigre Branco', 'Vida < 25%: +4 Corpo, +6m Movimento, vantagem Batalha por 3 turnos; depois exausta e perde 2d6 sanidade.', '', '', '', False, False, True);

    AdicionarLembranca('Normal', 'Caçando em floresta densa; proteger outros e achar quem destruiu a família.');
    AdicionarLembranca('Bom', 'Rosto do líder que atacou a vila; jurou vingança.');
    AdicionarLembranca('Extremo', 'Nome do líder e onde está.');
    NotasSpoilerMestre.Add('Duas versões da tabela de Fome (A: Caça 0/100 vs B: Fome 50/100) pendentes de decisão oficial.');
  end;
end;

function CriarOBritanico: TPersonagemTemplate;
begin
  Result := TPersonagemTemplate.Create;
  with Result do
  begin
    Id := 'o-britanico';
    NomeExibicao := 'O Britânico';
    NomeDefinivelPeloJogador := True;
    NomeSecretoMestre := 'Erik';
    Categoria := catNormal;
    Dificuldade := difIntermediario;
    RetratoArquivo := 'assets/retratos/o-britanico.png';
    LigacaoEnredo := 'Média';
    Altura := '1.68m';
    IdadeTexto := '25 Anos';
    Nacionalidade := 'Alemão';
    Tendencia := 'Caótico Neutro';
    SentidoAgucado := 'Audição aguçada';
    Linguas := 'Inglês; Alemão';
    Conceito := '1.68m/25 Anos/Alemão/Caótico Neutro/Audição aguçada/Veste uma jaqueta escura e um cachecol acinzentado. É um Artista e idealista Urbano, talvez um charlatão; Capaz de escapar e se esconder facilmente. Com Suas vantagens pessoais e sua sorte, se torna adequado para completar seus objetivos e evasão rápida com ataques furtivos de sobra';
    Citacao := '"Teria sorte até demais pra sair daqui. Mas não é mais questão de sorte."';

    VidaMax := 10; SanidadeMax := 30;
    ArmCON := 1; ArmPER := 2; ArmCOR := 1; ArmFIS := 1; ArmCRB := 2;
    Corpo := 1; Movimento := 12;
    RublosIniciais := 0;

    NotasPublicas.Add('10 perícias Normais, 10 Reduzidas e 10 Aumentadas.');
    NotasPublicas.Add('Perde 1d3 PS se não conseguir um item novo até o fim da sessão.');

    AdicionarPericia('Inteligência', 'Cognição', 45, tpNormal);
    AdicionarPericia('Poder', 'Cognição', 35, tpReduzida);
    AdicionarPericia('Psicologia', 'Cognição', 25, tpReduzida);
    AdicionarPericia('Medicina', 'Cognição', 40, tpNormal);
    AdicionarPericia('Primeiros Socorros', 'Cognição', 40, tpAumentada);
    AdicionarPericia('Cognição', 'Cognição', 35, tpReduzida);

    AdicionarPericia('Acrobacia', 'Físico', 60, tpReduzida);
    AdicionarPericia('Arremesso', 'Físico', 40, tpNormal);
    AdicionarPericia('Atletismo', 'Físico', 65, tpReduzida);
    AdicionarPericia('Constituição', 'Físico', 45, tpReduzida);
    AdicionarPericia('Destreza', 'Físico', 65, tpNormal);
    AdicionarPericia('Força', 'Físico', 35, tpNormal);
    AdicionarPericia('Físico', 'Físico', 50, tpReduzida);

    AdicionarPericia('Avaliação', 'Diligência', 55, tpReduzida);
    AdicionarPericia('Escutar', 'Diligência', 55, tpReduzida);
    AdicionarPericia('Encontrar', 'Diligência', 55, tpReduzida);
    AdicionarPericia('Furtividade', 'Diligência', 75, tpNormal);
    AdicionarPericia('Diligência', 'Diligência', 60, tpReduzida);

    AdicionarPericia('Aparência', 'Interpessoal', 50, tpNormal);
    AdicionarPericia('Intimidar', 'Interpessoal', 40, tpReduzida);
    AdicionarPericia('Lábia', 'Interpessoal', 50, tpAumentada);
    AdicionarPericia('Interpessoal', 'Interpessoal', 50, tpReduzida);

    AdicionarPericia('Atirar (Leves)', 'Batalha', 50, tpAumentada);
    AdicionarPericia('Atirar (Pesadas)', 'Batalha', 40, tpNormal);
    AdicionarPericia('Bloqueio', 'Batalha', 35, tpNormal);
    AdicionarPericia('Esquiva', 'Batalha', 45, tpAumentada);
    AdicionarPericia('Luta', 'Batalha', 45, tpNormal);
    AdicionarPericia('Modo Rajada', 'Batalha', 45, tpAumentada, -1, -1, False, True);
    AdicionarPericia('Batalha', 'Batalha', 40, tpReduzida);

    AdicionarPericia('Curiosidades', 'Geral', 40, tpNormal);
    AdicionarPericia('Mecânica', 'Geral', 30, tpReduzida);
    AdicionarPericia('Sobrevivência', 'Geral', 40, tpAumentada);
    AdicionarPericia('Tática', 'Geral', 60, tpAumentada, -1, -1, False, True);
    AdicionarPericia('Sorte', 'Geral', 80, tpAumentada);
    AdicionarPericia('Linguagem', 'Geral', 20, tpNormal, 20, 8, True);
    AdicionarPericia('Geral', 'Geral', 40, tpReduzida);

    AdicionarHabilidade('Memória Muscular', 'Matar de formas específicas desbloqueia habilidades.', '', '', '', True, False, True);
    AdicionarHabilidade('Sumir', 'Começa furtivo se ninguém olhando; ataque surpresa move metade e volta a furtivo.', '', '', 'Mate com ataque surpresa', False, False, True);
    AdicionarHabilidade('Evadir Ataque', 'Esquivar de tiro faz acertar alvo atrás; usa Tática em vez de Esquiva.', '', '', 'Mate alvo do qual já se esquivou', False, False, True);
    AdicionarHabilidade('Bate e Volta', 'Mover antes/depois da ação padrão.', '', '', 'Mate após gastar todo movimento até o alvo', False, False, True);
    AdicionarHabilidade('Corte Triplo', 'Arma cortante leve: Bom +1 corte, Extremo +2 cortes (metade do dano cada).', '', '', 'Mate com arma cortante leve', False, False, True);
    AdicionarHabilidade('Golpe Sujo', 'Ataques surpresa com vantagem em teste e dano.', '', '', 'Mate pelas costas', False, False, True);
    AdicionarHabilidade('Vulto', 'Furtivo em batalha vira ação de movimento.', '', '', 'Mate indefeso com surpresa', False, False, True);
    AdicionarHabilidade('Massacre Discreto', '+1 dano furtivo permanente por assassinato furtivo.', '', '', 'Mate mais de um alvo numa cena', False, False, True);
    AdicionarHabilidade('Adepto', 'Pular obstáculos, escalar e levantar como ação livre.', '', '', 'Mate com surpresa por arremesso', False, False, True);
    AdicionarHabilidade('Meticulosidade', 'Primeiro tiro com arma leve da cena tem vantagem.', '', '', 'Mate com arma de fogo leve', False, False, True);
    AdicionarHabilidade('Mão Ligeira', 'Saque rápido para armas leves.', '', '', 'Mate alvo com arma de fogo em mãos', False, False, True);
    AdicionarHabilidade('Barganha', 'Até 3 vantagens em Lábia para negociações/preços.', '', '', 'Mate furtivamente alvo com quem conversou', False, False, True);
    AdicionarHabilidade('Sem Piedade', 'Sufocar com vantagem e 3 dano/turno.', '', '', 'Mate sufocando', False, False, True);
    AdicionarHabilidade('Executor', 'Finalizar inimigo derrubado ignorando PV (ação padrão).', '', '', 'Mate alvo no chão', False, False, True);

    AdicionarLembranca('Fracasso', 'Lembra que é alemão e treinado para matar; não lembra nome nem família.', True);
    AdicionarLembranca('Normal', 'Tréveris, Alemanha; cheiro de café e sinos; recrutado jovem.', True);
    AdicionarLembranca('Bom', 'Yakov como mentor; memória muscular como chave.', True);
    AdicionarLembranca('Extremo', 'Nome verdadeiro Erik; britânico que abandonou nacionalidade pelo serviço secreto alemão; ligado a Anastael.', True);

    NotasSpoilerMestre.Add('Nome real: Erik. Ao desbloquear todas as habilidades, rouba habilidade de quem matar e perde metade da sanidade máxima.');
  end;
end;

function CriarRobertNanini: TPersonagemTemplate;
begin
  Result := TPersonagemTemplate.Create;
  with Result do
  begin
    Id := 'robert-nanini';
    NomeExibicao := 'Robert Nanini';
    Categoria := catNormal;
    Dificuldade := difIntermediario;
    RetratoArquivo := 'assets/retratos/robert-nanini.png';
    LigacaoEnredo := 'Alta';
    Altura := '1.75m';
    IdadeTexto := '29 Anos';
    Nacionalidade := 'Italiano';
    Tendencia := 'Neutro';
    Linguas := 'Italiano; Inglês e Latim';
    Conceito := '1.60m/20 Anos/Austro-húngaro/Leal Bom/Tato como sentido aguçado/Um Exímio Avaliador de antiguidades e relíquias misteriosas. Robert é um tanto frágil, mas sabe se virar bem rápido com o decorrer do tempo';
    Citacao := '"A maioria das relíquias são muito frágeis. É um trabalho milimétrico, e uma gama de conhecimentos são adquiridos."';
    DivergenciaNota := 'Página com alterações conflitantes no OneNote: Versão A (Neutro, Ocultismo 70/Avaliação 80/Lábia 70) vs Versão B (Neutro Mau, 80/85/75, Pacto Sombrio). Ficha usa Versão A.';

    VidaMax := 11; SanidadeMax := 22;
    ArmCON := 1; ArmPER := 1; ArmCOR := 2; ArmFIS := 1; ArmCRB := 3;
    Corpo := 0; Movimento := 9;
    RublosIniciais := 800;

    AdicionarPericia('Ocultismo', 'Cognição', 70, tpNormal, 35, 14, False, True);
    AdicionarPericia('Inteligência', 'Cognição', 70);
    AdicionarPericia('Poder', 'Cognição', 60);
    AdicionarPericia('Psicologia', 'Cognição', 65);
    AdicionarPericia('Medicina', 'Cognição', 35);
    AdicionarPericia('Primeiros Socorros', 'Cognição', 30);
    AdicionarPericia('Cognição', 'Cognição', 65);

    AdicionarPericia('Acrobacia', 'Físico', 45);
    AdicionarPericia('Arremesso', 'Físico', 40);
    AdicionarPericia('Atletismo', 'Físico', 45);
    AdicionarPericia('Constituição', 'Físico', 50);
    AdicionarPericia('Destreza', 'Físico', 55);
    AdicionarPericia('Força', 'Físico', 35);
    AdicionarPericia('Físico', 'Físico', 40);

    AdicionarPericia('Avaliação', 'Diligência', 80);
    AdicionarPericia('Escutar', 'Diligência', 55);
    AdicionarPericia('Encontrar', 'Diligência', 65);
    AdicionarPericia('Furtividade', 'Diligência', 50);
    AdicionarPericia('Diligência', 'Diligência', 60);

    AdicionarPericia('Aparência', 'Interpessoal', 65);
    AdicionarPericia('Intimidar', 'Interpessoal', 50);
    AdicionarPericia('Lábia', 'Interpessoal', 70);
    AdicionarPericia('Interpessoal', 'Interpessoal', 65);

    AdicionarPericia('Atirar (pistolas)', 'Batalha', 45);
    AdicionarPericia('Atirar (Pesadas)', 'Batalha', 30);
    AdicionarPericia('Bloqueio', 'Batalha', 40);
    AdicionarPericia('Esquiva', 'Batalha', 55);
    AdicionarPericia('Luta', 'Batalha', 40);
    AdicionarPericia('Batalha', 'Batalha', 35);

    AdicionarPericia('Curiosidades', 'Geral', 75);
    AdicionarPericia('Mecânica', 'Geral', 40);
    AdicionarPericia('Sobrevivência', 'Geral', 45);
    AdicionarPericia('Linguagem', 'Geral', 70);
    AdicionarPericia('Geral', 'Geral', 60);

    AdicionarHabilidade('Colecionador', 'Vantagem em Avaliação e Ocultismo para identificar relíquias.');
    AdicionarHabilidade('Teia de Sangue', 'Gasta pontos de melhoria nas trilhas Persistência, Crueldade, Manipulação, Tática e Recursos.');
    AdicionarHabilidade('Manipulação', 'Vantagem em Lábia e Psicologia.');
    AdicionarHabilidade('Conhecimento Oculto', 'Testa Ocultismo para informações sobrenaturais, rituais e segredos.');
    AdicionarHabilidade('Pacto Sombrio', 'Citado na Versão B, sem descrição na ficha.', '', '', '', True, True);
    AdicionarHabilidade('Conhecimento Proibido', 'Citado na Versão B, sem descrição na ficha.', '', '', '', True, True);

    AdicionarLembranca('Normal', 'Loja de antiguidades examinando relíquia.');
    AdicionarLembranca('Bom', 'Pacto com entidade antiga: poder pela alma.');
    AdicionarLembranca('Extremo', 'Nome da entidade e o que ela quer.');
    NotasSpoilerMestre.Add('Caixas extras: Estatuetas (Corvo/Serpente/Lobo), Cálice de Sangue e trilhas completas da Teia de Sangue.');
  end;
end;

function CriarRoyTalkerk: TPersonagemTemplate;
begin
  Result := TPersonagemTemplate.Create;
  with Result do
  begin
    Id := 'roy-talkerk';
    NomeExibicao := 'Roy Talkerk';
    Categoria := catNormal;
    Dificuldade := difIntermediario;
    RetratoArquivo := 'assets/retratos/roy-talkerk.png';
    LigacaoEnredo := 'Baixa';
    Altura := '1.90m';
    IdadeTexto := '32 Anos';
    Nacionalidade := 'Americano';
    Tendencia := 'Caótico Bom';
    Linguas := 'Inglês; Espanhol';
    Conceito := '1.90m/42 Anos/Leal Mau/Alemão. Um General do exército Alemão, pertencente a um grupo de mercenários de alto escalão. Não entende sarcasmo, leva tudo ao pé da letra e é muito rigoroso';
    Citacao := '"Não deixe as cicatrizes te pararem, filho! Ordens são ordens!"';

    VidaMax := 14; SanidadeMax := 12;
    ArmCON := 3; ArmPER := 2; ArmCOR := 1; ArmFIS := 3; ArmCRB := 1;
    Corpo := 2; Movimento := 9;
    RublosIniciais := 200;

    AdicionarPericia('Boxe', 'Cognição', 80, tpNormal, 40, 16, False, True);
    AdicionarPericia('Inteligência', 'Cognição', 40);
    AdicionarPericia('Poder', 'Cognição', 50);
    AdicionarPericia('Psicologia', 'Cognição', 35);
    AdicionarPericia('Medicina', 'Cognição', 25);
    AdicionarPericia('Primeiros Socorros', 'Cognição', 30);
    AdicionarPericia('Cognição', 'Cognição', 35);

    AdicionarPericia('Acrobacia', 'Físico', 50);
    AdicionarPericia('Arremesso', 'Físico', 55);
    AdicionarPericia('Atletismo', 'Físico', 70);
    AdicionarPericia('Constituição', 'Físico', 75);
    AdicionarPericia('Destreza', 'Físico', 60);
    AdicionarPericia('Força', 'Físico', 80);
    AdicionarPericia('Físico', 'Físico', 75);

    AdicionarPericia('Avaliação', 'Diligência', 35);
    AdicionarPericia('Escutar', 'Diligência', 50);
    AdicionarPericia('Encontrar', 'Diligência', 55);
    AdicionarPericia('Furtividade', 'Diligência', 35);
    AdicionarPericia('Diligência', 'Diligência', 45);

    AdicionarPericia('Aparência', 'Interpessoal', 55);
    AdicionarPericia('Intimidar', 'Interpessoal', 70);
    AdicionarPericia('Lábia', 'Interpessoal', 40);
    AdicionarPericia('Interpessoal', 'Interpessoal', 45);

    AdicionarPericia('Atirar (pistolas)', 'Batalha', 30);
    AdicionarPericia('Atirar (Pesadas)', 'Batalha', 25);
    AdicionarPericia('Bloqueio', 'Batalha', 70);
    AdicionarPericia('Esquiva', 'Batalha', 60);
    AdicionarPericia('Luta', 'Batalha', 85);
    AdicionarPericia('Batalha', 'Batalha', 65);

    AdicionarPericia('Curiosidades', 'Geral', 35);
    AdicionarPericia('Mecânica', 'Geral', 45);
    AdicionarPericia('Sobrevivência', 'Geral', 55);
    AdicionarPericia('Linguagem', 'Geral', 40);
    AdicionarPericia('Geral', 'Geral', 40);

    AdicionarHabilidade('Punho de Ferro', 'Socos causam 1d8+Corpo de dano contundente.');
    AdicionarHabilidade('Resistência', 'Sofre metade do dano contundente.');
    AdicionarHabilidade('Fúria', 'Com vida abaixo de 50%: +2 Corpo e vantagem em Luta.');
    AdicionarHabilidade('Determinação', '1x/sessão pode ignorar efeito incapacitante.', '', '1 por sessão');
    AdicionarHabilidade('Mão Pesada', 'Consta só na apresentação, sem descrição na ficha (substituída por Determinação).', '', '', '', True, True);

    AdicionarLembranca('Normal', 'Ringue contra oponente maior; proteger outros contra injustiça.');
    AdicionarLembranca('Bom', 'Perdeu luta importante e jurou nunca desistir.');
    AdicionarLembranca('Extremo', 'Nome do oponente e o que aconteceu após a luta.');
  end;
end;

function CriarSauloDendriel: TPersonagemTemplate;
begin
  Result := TPersonagemTemplate.Create;
  with Result do
  begin
    Id := 'saulo-dendriel';
    NomeExibicao := 'Saulo Dendriel';
    Categoria := catNormal;
    Dificuldade := difIntermediario;
    RetratoArquivo := 'assets/retratos/saulo-dendriel.png';
    LigacaoEnredo := 'Média';
    Altura := '1.78m';
    IdadeTexto := '27 Anos';
    Nacionalidade := 'Brasileiro';
    Tendencia := 'Neutro';
    Linguas := 'Português; Inglês e Tupi';
    Conceito := '1.86m/39 Anos/Caótico Bom/Ruivo com a barba a fazer. Um Ex-Militar cansado de tanta guerra. Mesmo sendo um veterano, Parece que sua má sorte o leva para outras zonas caóticas (em todas Saulo está do lado perdedor)';
    Citacao := '"Vivi a minha vida inteira correndo riscos, isso não é nada perto do que já passei."';

    VidaMax := 12; SanidadeMax := 16;
    ArmCON := 2; ArmPER := 2; ArmCOR := 1; ArmFIS := 2; ArmCRB := 2;
    Corpo := 1; Movimento := 12;
    RublosIniciais := 350;

    AdicionarPericia('Selva', 'Cognição', 75, tpNormal, 37, 15, False, True);
    AdicionarPericia('Inteligência', 'Cognição', 55);
    AdicionarPericia('Poder', 'Cognição', 45);
    AdicionarPericia('Psicologia', 'Cognição', 50);
    AdicionarPericia('Medicina', 'Cognição', 40);
    AdicionarPericia('Primeiros Socorros', 'Cognição', 45);
    AdicionarPericia('Cognição', 'Cognição', 50);

    AdicionarPericia('Acrobacia', 'Físico', 65);
    AdicionarPericia('Arremesso', 'Físico', 60);
    AdicionarPericia('Atletismo', 'Físico', 70);
    AdicionarPericia('Constituição', 'Físico', 65);
    AdicionarPericia('Destreza', 'Físico', 70);
    AdicionarPericia('Força', 'Físico', 60);
    AdicionarPericia('Físico', 'Físico', 65);

    AdicionarPericia('Avaliação', 'Diligência', 55);
    AdicionarPericia('Escutar', 'Diligência', 70);
    AdicionarPericia('Encontrar', 'Diligência', 75);
    AdicionarPericia('Furtividade', 'Diligência', 75);
    AdicionarPericia('Diligência', 'Diligência', 70);

    AdicionarPericia('Aparência', 'Interpessoal', 50);
    AdicionarPericia('Intimidar', 'Interpessoal', 45);
    AdicionarPericia('Lábia', 'Interpessoal', 25, tpNormal, 25, 12, True);
    AdicionarPericia('Interpessoal', 'Interpessoal', 40);

    AdicionarPericia('Atirar (pistolas)', 'Batalha', 65);
    AdicionarPericia('Atirar (Pesadas)', 'Batalha', 55);
    AdicionarPericia('Bloqueio', 'Batalha', 55);
    AdicionarPericia('Esquiva', 'Batalha', 65);
    AdicionarPericia('Luta', 'Batalha', 60);
    AdicionarPericia('Tática', 'Batalha', 55);
    AdicionarPericia('Batalha', 'Batalha', 60);

    AdicionarPericia('Curiosidades', 'Geral', 55);
    AdicionarPericia('Mecânica', 'Geral', 45);
    AdicionarPericia('Sobrevivência', 'Geral', 85);
    AdicionarPericia('Linguagem', 'Geral', 50);
    AdicionarPericia('Geral', 'Geral', 60);

    AdicionarHabilidade('Rastreador', 'Vantagem em Sobrevivência e Encontrar para rastrear.');
    AdicionarHabilidade('Hoplofilia', 'Atração por armas de fogo; vantagem em Atirar e identifica armas/munições.');
    AdicionarHabilidade('Armadilhas', 'Armadilhas naturais improvisadas causam 2d6 de dano.');
    AdicionarHabilidade('Camuflagem', 'Vantagem em Furtividade em ambientes naturais.');
    AdicionarHabilidade('Selva', 'Consta na lista como habilidade sem descrição (perícia especial 75).', '', '', '', True, True);

    AdicionarLembranca('Normal', 'Selva seguindo rastros; proteger a natureza e voltar para casa.');
    AdicionarLembranca('Bom', 'Ruína antiga com presença sobrenatural.');
    AdicionarLembranca('Extremo', 'O que viu na ruína que o fez fugir aterrorizado.');
  end;
end;

function CriarTalar: TPersonagemTemplate;
begin
  Result := TPersonagemTemplate.Create;
  with Result do
  begin
    Id := 'talar';
    NomeExibicao := 'Talar';
    Categoria := catNormal;
    Dificuldade := difIntermediario;
    RetratoArquivo := 'assets/retratos/talar.png';
    LigacaoEnredo := 'Média';
    Altura := '1.85m';
    IdadeTexto := '35 Anos';
    Nacionalidade := 'Nórdico';
    Tendencia := 'Leal Neutro';
    Linguas := 'Nórdico Antigo; Inglês';
    Conceito := '1.77m/Idade desconhecida/Neutro Bom/Blusa azul acinzentada rasgada, calça jeans cinza rasgada, cabelo liso raspado a crescer, olhos castanhos escuros';
    Citacao := '"Saiba que estamos no mesmo barco, e farei o possível para não ver um motim em minha tripulação."';
    DivergenciaNota := 'Ficha usa BAL (3) em vez de PER na armadura (mapeado para PER na ficha atual).';

    HabilidadesOcultasNoCatalogo := True;
    VidaMax := 13; SanidadeMax := 18;
    ArmCON := 2; ArmPER := 3; ArmCOR := 1; ArmFIS := 2; ArmCRB := 2;
    Corpo := 2; Movimento := 9;
    RublosIniciais := 250;

    AdicionarPericia('Força Hereditária', 'Cognição', 70, tpNormal, 35, 14, False, True);
    AdicionarPericia('Inteligência', 'Cognição', 45);
    AdicionarPericia('Poder', 'Cognição', 60);
    AdicionarPericia('Psicologia', 'Cognição', 40);
    AdicionarPericia('Medicina', 'Cognição', 30);
    AdicionarPericia('Primeiros Socorros', 'Cognição', 35);
    AdicionarPericia('Cognição', 'Cognição', 40);

    AdicionarPericia('Acrobacia', 'Físico', 50);
    AdicionarPericia('Arremesso', 'Físico', 65);
    AdicionarPericia('Atletismo', 'Físico', 75);
    AdicionarPericia('Constituição', 'Físico', 80);
    AdicionarPericia('Destreza', 'Físico', 60);
    AdicionarPericia('Força', 'Físico', 85);
    AdicionarPericia('Físico', 'Físico', 80);

    AdicionarPericia('Avaliação', 'Diligência', 40);
    AdicionarPericia('Escutar', 'Diligência', 60);
    AdicionarPericia('Encontrar', 'Diligência', 55);
    AdicionarPericia('Furtividade', 'Diligência', 35);
    AdicionarPericia('Diligência', 'Diligência', 50);

    AdicionarPericia('Aparência', 'Interpessoal', 60);
    AdicionarPericia('Intimidar', 'Interpessoal', 75);
    AdicionarPericia('Lábia', 'Interpessoal', 40);
    AdicionarPericia('Interpessoal', 'Interpessoal', 45);

    AdicionarPericia('Atirar (pistolas)', 'Batalha', 35);
    AdicionarPericia('Atirar (Pesadas)', 'Batalha', 30);
    AdicionarPericia('Bloqueio', 'Batalha', 70);
    AdicionarPericia('Esquiva', 'Batalha', 55);
    AdicionarPericia('Luta', 'Batalha', 85);
    AdicionarPericia('Batalha', 'Batalha', 70);

    AdicionarPericia('Curiosidades', 'Geral', 40);
    AdicionarPericia('Mecânica', 'Geral', 35);
    AdicionarPericia('Sobrevivência', 'Geral', 65);
    AdicionarPericia('Linguagem', 'Geral', 45);
    AdicionarPericia('Geral', 'Geral', 45);

    AdicionarHabilidade('Força Hereditária', 'Acumula até 5 pontos ao acertar corpo a corpo: gasta para +1 dano/ponto, +1 Corpo (2 pts/1 turno) ou curar 1d6 (3 pts).');
    AdicionarHabilidade('Fúria Ancestral', 'Com vida abaixo de 50%: +3 Corpo e vantagem em Luta e Força.');
    AdicionarHabilidade('Resistência Nórdica', 'Dano de frio/gelo pela metade; vantagem em Constituição contra frio.');
    AdicionarHabilidade('???', 'Habilidade secreta oculta no OneNote.', '', '', '', False, True, True);

    AdicionarLembranca('Normal', 'Aldeia nórdica treinando com o pai.');
    AdicionarLembranca('Bom', 'Bênção dos ancestrais em ritual; sua força vem deles.');
    AdicionarLembranca('Extremo', 'Nome do ancestral e preço pedido.');
    NotasSpoilerMestre.Add('Memória trancada: desbloqueia ao atingir 5 pontos de Força Hereditária pela primeira vez.');
  end;
end;

function CriarWilhemBrew: TPersonagemTemplate;
begin
  Result := TPersonagemTemplate.Create;
  with Result do
  begin
    Id := 'wilhem-brew';
    NomeExibicao := 'Wilhem Brew';
    Categoria := catNormal;
    Dificuldade := difPesadelo;
    RetratoArquivo := 'assets/retratos/wilhem-brew.png';
    LigacaoEnredo := 'Baixa';
    Altura := '1.72m';
    IdadeTexto := '21 Anos';
    Nacionalidade := 'Americano';
    Tendencia := 'Neutro';
    SentidoAgucado := 'Todos os sentidos exceto visão (cego)';
    Linguas := 'Inglês; Nenhuma outra';
    Conceito := '1.72m/21 Anos/Americano. Cabelo curto, raspado dos lados';
    Citacao := '"Não existem milagres. Mas existem possibilidades, não é?"';

    PericiasOcultasNoCatalogo := True;
    HabilidadesOcultasNoCatalogo := True;
    VidaMax := 8; SanidadeMax := 25;
    ArmCON := 0; ArmPER := 0; ArmCOR := 0; ArmFIS := 0; ArmCRB := 0;
    Corpo := -1; Movimento := 9;
    RublosIniciais := 0;

    NotasPublicas.Add('No catálogo público todas as perícias, habilidades e informações começam ocultas (???).');

    AdicionarPericia('Inteligência', 'Cognição', 50);
    AdicionarPericia('Poder', 'Cognição', 30);
    AdicionarPericia('Psicologia', 'Cognição', 20);
    AdicionarPericia('Medicina', 'Cognição', 30);
    AdicionarPericia('Primeiros Socorros', 'Cognição', 20);
    AdicionarPericia('Cognição', 'Cognição', 30);

    AdicionarPericia('Acrobacia', 'Físico', 55);
    AdicionarPericia('Arremesso', 'Físico', 40);
    AdicionarPericia('Atletismo', 'Físico', 35);
    AdicionarPericia('Constituição', 'Físico', 25);
    AdicionarPericia('Destreza', 'Físico', 60);
    AdicionarPericia('Força', 'Físico', 30);
    AdicionarPericia('Físico', 'Físico', 40);

    AdicionarPericia('Avaliação', 'Diligência', 40);
    AdicionarPericia('Escutar', 'Diligência', 65);
    AdicionarPericia('Encontrar', 'Diligência', 5);
    AdicionarPericia('Furtividade', 'Diligência', 40);
    AdicionarPericia('Sentidos', 'Diligência', 60, tpNormal, 30, 12, False, True);
    AdicionarPericia('Diligência', 'Diligência', 40);

    AdicionarPericia('Aparência', 'Interpessoal', 35);
    AdicionarPericia('Intimidar', 'Interpessoal', 20);
    AdicionarPericia('Lábia', 'Interpessoal', 30);
    AdicionarPericia('Interpessoal', 'Interpessoal', 30);

    AdicionarPericia('Atirar (Leves)', 'Batalha', 40);
    AdicionarPericia('Atirar (Pesadas)', 'Batalha', 35, tpNormal, 15, 6, True);
    AdicionarPericia('Bloqueio', 'Batalha', 50);
    AdicionarPericia('Esquiva', 'Batalha', 50);
    AdicionarPericia('Luta', 'Batalha', 50);
    AdicionarPericia('Batalha', 'Batalha', 45);

    AdicionarPericia('Curiosidades', 'Geral', 25);
    AdicionarPericia('Mecânica', 'Geral', 25);
    AdicionarPericia('Sobrevivência', 'Geral', 20);
    AdicionarPericia('Sorte', 'Geral', 35);
    AdicionarPericia('Linguagem', 'Geral', 30);
    AdicionarPericia('Geral', 'Geral', 25);

    AdicionarHabilidade('Sentidos Apurados', 'Cego (falha visão), mas sentidos apurados; não pode ser surpreendido; teste de sanidade exige tirar MAIS que a sanidade atual.', '', '', '', True, False, True);
    AdicionarHabilidade('Dado Viciado', 'Força resultado para Extremo em qualquer teste.', '', '3/3', '', True, False, True);
    AdicionarHabilidade('Cega Confiança', 'Ganha +1 PE por turno sem dano; gasta PE para sanidade, vida, reações, movimento, ação ou Dado Viciado.', '', '', '', True, False, True);
    AdicionarHabilidade('Gambito Rápido', 'Corpo-a-corpo sem armas de fogo: acumula até 3 reações (-1D no ataque inimigo, +1 dano se acertar).', '', '', '', True, False, True);
    AdicionarHabilidade('Driver (12/12)', 'Implante no lobo temporal: 7 vantagens e 7 desvantagens. Se quebrar ou morrer, explode (2d8 área, morte instantânea).', '', '', '', True, False, True);

    AdicionarLembranca('Fracasso', 'Quase nada, nem nome; cobaia aparentemente livre.', True);
    AdicionarLembranca('Normal', 'Nome Wilhem, 1914/1915, sobreviver e descobrir quem é.', True);
    AdicionarLembranca('Bom', 'Experimento Driver implantado no cérebro.', True);
    AdicionarLembranca('Extremo', 'Única cobaia que sobreviveu à cirurgia; pano verde no bolso.', True);
    NotasSpoilerMestre.Add('Ficha inteira de Wilhem é [SPOILER] até confirmação definitiva do jogador.');
  end;
end;

procedure PopularCatalogoEfugio(Gerenciador: TGerenciadorCatalogoMesa);
begin
  if Gerenciador = nil then Exit;
  Gerenciador.LimparTemplates;

  // 10 Personagens Normais
  Gerenciador.AdicionarTemplate(CriarTalar);
  Gerenciador.AdicionarTemplate(CriarSauloDendriel);
  Gerenciador.AdicionarTemplate(CriarCobaiaFugitiva);
  Gerenciador.AdicionarTemplate(CriarRoyTalkerk);
  Gerenciador.AdicionarTemplate(CriarJoshuaPrado);
  Gerenciador.AdicionarTemplate(CriarOBritanico);
  Gerenciador.AdicionarTemplate(CriarJaspeProcur);
  Gerenciador.AdicionarTemplate(CriarRobertNanini);
  Gerenciador.AdicionarTemplate(CriarAlanBatista);
  Gerenciador.AdicionarTemplate(CriarWilhemBrew);

  // 5 Personagens Bonus
  Gerenciador.AdicionarTemplate(CriarDaisukeSatou);
  Gerenciador.AdicionarTemplate(CriarKatyaIvanev);
  Gerenciador.AdicionarTemplate(CriarDaniel);
  Gerenciador.AdicionarTemplate(CriarColombiano);
  Gerenciador.AdicionarTemplate(CriarBentoBismark);
end;

end.
