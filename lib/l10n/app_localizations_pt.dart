// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Dinâmicas Cristãs';

  @override
  String get homeTitle => 'Dinâmicas\nCristãs';

  @override
  String get language => 'Idioma';

  @override
  String get chooseGame => 'Escolha um jogo';

  @override
  String get bingoTitle => 'Bingo Cristão';

  @override
  String get bingoDescription =>
      'Cante as cartas bíblicas e complete sua cartela.';

  @override
  String get charadesTitle => 'Mímica';

  @override
  String get charadesDescription =>
      'Faça mímica sem falar para sua equipe adivinhar.';

  @override
  String get printablesTitle => 'Para imprimir';

  @override
  String get printablesDescription => 'Cartelas e cartas para jogar no papel.';

  @override
  String get howToPlay => 'Como você vai jogar?';

  @override
  String get player => 'Jogador';

  @override
  String get playerDescription => 'Marque na sua cartela as cartas que ouvir.';

  @override
  String get moderator => 'Moderador';

  @override
  String get moderatorDescription => 'Tire as cartas e veja as que já saíram.';

  @override
  String cardCount(int number, int total) {
    return 'Carta $number de $total';
  }

  @override
  String get nextCard => 'Próxima carta';

  @override
  String get historyEmpty => 'As cartas que já saíram aparecem aqui';

  @override
  String get history => 'Já saíram';

  @override
  String get gameOver => 'Fim de jogo!';

  @override
  String get allCardsDrawn => 'Todas as cartas já saíram.';

  @override
  String get newGame => 'Novo jogo';

  @override
  String get newGameQuestion => 'Novo jogo?';

  @override
  String get startOver => 'Começar do zero';

  @override
  String get cancel => 'Cancelar';

  @override
  String get eraseHistory =>
      'O histórico de cartas desta partida será apagado.';

  @override
  String get eraseMarks =>
      'Suas marcas serão apagadas e você receberá outra cartela.';

  @override
  String get myBoard => 'Minha cartela';

  @override
  String markedCount(int number, int total) {
    return '$number de $total marcadas';
  }

  @override
  String get winFull => '🎉 BINGO 🎉';

  @override
  String get winFullMessage => 'Você completou a cartela inteira!';

  @override
  String get paperA4 => 'Papel A4';

  @override
  String get paperLetter => 'Papel carta';

  @override
  String get boards => 'Cartelas';

  @override
  String boardsDescription(int count) {
    return '$count cartas por folha. Cada cartela sai diferente.';
  }

  @override
  String get allCards => 'Todas as cartas';

  @override
  String allCardsDescription(int cards, int sheets) {
    return 'As $cards cartas para recortar e cantar. São $sheets folhas.';
  }

  @override
  String get print => 'Imprimir';

  @override
  String get sharePdf => 'Compartilhar PDF';

  @override
  String get pdfError =>
      'Não foi possível criar o PDF. Tente com menos cartelas.';

  @override
  String boardCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cartelas',
      one: '1 cartela',
    );
    return '$_temp0';
  }

  @override
  String get fewerBoards => 'Menos cartelas';

  @override
  String get moreBoards => 'Mais cartelas';

  @override
  String boardNumber(int number) {
    return 'Cartela $number';
  }

  @override
  String get boardsFile => 'cartelas-bingo-cristao';

  @override
  String get cardsFile => 'cartas-bingo-cristao';

  @override
  String get teams => 'Equipes';

  @override
  String get turnTime => 'Tempo por turno';

  @override
  String get difficulty => 'Dificuldade';

  @override
  String get easy => 'Fácil';

  @override
  String get hard => 'Difícil';

  @override
  String get all => 'Tudo';

  @override
  String get categories => 'Categorias';

  @override
  String get chooseCategory => 'Escolha uma categoria';

  @override
  String get start => 'Começar';

  @override
  String get teamRed => 'Equipe Vermelha';

  @override
  String get teamBlue => 'Equipe Azul';

  @override
  String get teamYellow => 'Equipe Amarela';

  @override
  String get teamGreen => 'Equipe Verde';

  @override
  String round(int number, int total) {
    return 'Rodada $number de $total';
  }

  @override
  String get startTurn => 'Começar turno';

  @override
  String get passPhone =>
      'Passe o celular para quem vai fazer a mímica.\nOs outros, sem olhar.';

  @override
  String get pause => 'Pausar';

  @override
  String get resume => 'Continuar';

  @override
  String seconds(int count) {
    return '$count segundos';
  }

  @override
  String get skip => 'Pular';

  @override
  String get limitPasses => 'Limitar os pulos';

  @override
  String get passesPerTurn => 'Pulos por turno';

  @override
  String get fewer => 'Menos';

  @override
  String get more => 'Mais';

  @override
  String get guessed => 'Acertaram';

  @override
  String points(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pontos',
      one: '1 ponto',
    );
    return '$_temp0';
  }

  @override
  String get fixWords => 'Confirme as palavras que adivinharam.';

  @override
  String get seeResult => 'Ver resultado';

  @override
  String get nextTeam => 'Próxima equipe';

  @override
  String get result => 'Resultado';

  @override
  String get tie => 'Empate!';

  @override
  String winner(String team) {
    return 'Vitória da\n$team!';
  }

  @override
  String get playAgain => 'Jogar de novo';

  @override
  String get leaveQuestion => 'Sair?';

  @override
  String get leaveMessage => 'Os pontos desta partida serão perdidos.';

  @override
  String get leave => 'Sair';

  @override
  String get unscrambleTitle => 'Decifre';

  @override
  String get unscrambleDescription =>
      'Ordene as letras antes que o tempo acabe.';

  @override
  String get medium => 'Médio';

  @override
  String get expert => 'Especialista';

  @override
  String letterRange(int min, int max) {
    return 'De $min a $max letras';
  }

  @override
  String letterMinimum(int min) {
    return '$min letras ou mais';
  }

  @override
  String record(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Recorde: $count andares',
      one: 'Recorde: 1 andar',
      zero: 'Ainda sem recorde',
    );
    return '$_temp0';
  }

  @override
  String floors(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count andares',
      one: '1 andar',
    );
    return '$_temp0';
  }

  @override
  String get tapLetters => 'Toque nas letras em ordem';

  @override
  String get almost => 'Quase. Toque em uma letra para tirá-la.';

  @override
  String get shuffle => 'Misturar';

  @override
  String get hint => 'Dica';

  @override
  String get letter => 'Letra';

  @override
  String get timeUp => 'O tempo acabou!';

  @override
  String get wellDone => 'Muito bem!';

  @override
  String get theWordWas => 'A palavra era';

  @override
  String get nextWord => 'Próxima palavra';

  @override
  String get seeTower => 'Ver minha torre';

  @override
  String get yourTower => 'Sua torre';

  @override
  String get newRecord => 'Novo recorde!';

  @override
  String get emptyTower => 'Desta vez não houve andares. Tente de novo!';

  @override
  String get wordTime => 'Tempo por palavra';

  @override
  String get leaveTower => 'Esta partida vai terminar. Seu recorde fica salvo.';

  @override
  String get chooseLevel => 'Escolha um nível';

  @override
  String get giveUp => 'Não sei';

  @override
  String livesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'restam $count vidas',
      one: 'resta 1 vida',
      zero: 'sem vidas',
    );
    return '$_temp0';
  }

  @override
  String get showCategory => 'Mostrar categoria';

  @override
  String get showCategoryDetail => 'Diz se é um nome, um lugar, um verbo…';

  @override
  String categoryIs(String name) {
    return 'Categoria: $name';
  }

  @override
  String get categoryName => 'Nome';

  @override
  String get categoryPlace => 'Lugar';

  @override
  String get categoryPeople => 'Personagem ou grupo';

  @override
  String get categoryBook => 'Livro da Bíblia';

  @override
  String get categoryThing => 'Objeto';

  @override
  String get categoryFood => 'Comida';

  @override
  String get categoryNature => 'Natureza';

  @override
  String get categoryFeeling => 'Sentimento ou virtude';

  @override
  String get categoryVerb => 'Verbo';

  @override
  String get categoryEvent => 'Acontecimento';

  @override
  String get categoryBelief => 'Ensino';

  @override
  String get endMatch => 'Fim da partida';

  @override
  String get endMatchQuestion => 'Terminar a partida?';

  @override
  String get endMatchMessage => 'Vocês verão o resumo e quem ganhou.';

  @override
  String get endMatchUneven =>
      'Atenção: nem todas as equipes jogaram o mesmo número de turnos.';

  @override
  String get endMatchAction => 'Terminar';

  @override
  String get categoryAnimal => 'Animal';

  @override
  String get categoryParable => 'Parábola';

  @override
  String categoryCount(int count, int total) {
    return '$count de $total marcadas';
  }

  @override
  String get selectAll => 'Marcar todas';

  @override
  String get selectNone => 'Desmarcar todas';

  @override
  String wordCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count palavras',
      one: '1 palavra',
    );
    return '$_temp0';
  }

  @override
  String get needCategories => 'Marque mais categorias para este nível';

  @override
  String get soundOn => 'Ativar som';

  @override
  String get soundOff => 'Silenciar';

  @override
  String get impostorTitle => 'O Impostor';

  @override
  String get impostorDescription => 'Alguém finge saber a palavra. Descubram!';

  @override
  String get players => 'Jogadores';

  @override
  String playerNumber(int number) {
    return 'Jogador $number';
  }

  @override
  String get addPlayer => 'Adicionar jogador';

  @override
  String get removePlayer => 'Remover jogador';

  @override
  String get impostors => 'Impostores';

  @override
  String twoNeeds(int count) {
    return 'Para 2 impostores são precisos $count jogadores.';
  }

  @override
  String get impostorHint => 'O impostor vê a categoria';

  @override
  String get impostorHintDetail => 'Mais fácil para ele. Bom para começar.';

  @override
  String get passTo => 'Passe o telefone para';

  @override
  String get onlyYou => 'Que ninguém mais olhe.';

  @override
  String get seeSecret => 'Ver minha palavra';

  @override
  String get yourWord => 'A palavra secreta é';

  @override
  String get youAreImpostor => 'Você é o impostor';

  @override
  String get pretend => 'Finja que sabe a palavra.';

  @override
  String yourPartner(String name) {
    return 'O outro impostor é $name';
  }

  @override
  String get hideSecret => 'Já vi, esconder';

  @override
  String roundNumber(int number) {
    return 'Rodada $number';
  }

  @override
  String get giveClues => 'Cada um diz uma só palavra como dica, nesta ordem:';

  @override
  String get startTalk => 'Já deram as dicas';

  @override
  String get whoIsIt => 'Quem é o impostor?';

  @override
  String get talkNow => 'Conversem e decidam em quem votar.';

  @override
  String get voteNow => 'Votar';

  @override
  String get voteTitle => 'Quem será eliminado?';

  @override
  String get voteHelp => 'Todos apontam ao mesmo tempo. Toque no mais votado.';

  @override
  String voteOut(String name) {
    return 'Eliminar $name';
  }

  @override
  String get choosePlayer => 'Toque em um jogador';

  @override
  String get nobodyOut => 'Empate: ninguém sai';

  @override
  String get wasInnocent => 'Não era o impostor';

  @override
  String get wasImpostor => 'Era o impostor!';

  @override
  String playersLeft(int count) {
    return 'Restam $count jogadores';
  }

  @override
  String get nextRound => 'Próxima rodada';

  @override
  String get seeWinner => 'Ver quem ganhou';

  @override
  String get lastChance => 'Última chance';

  @override
  String lastChanceHelp(String name) {
    return '$name, diga a palavra secreta em voz alta. Se acertar, você ganha.';
  }

  @override
  String get guessRight => 'Acertou';

  @override
  String get guessWrong => 'Não acertou';

  @override
  String get groupWins => 'O grupo ganha!';

  @override
  String impostorWins(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Os impostores ganham!',
      one: 'O impostor ganha!',
    );
    return '$_temp0';
  }

  @override
  String impostorWas(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Os impostores eram',
      one: 'O impostor era',
    );
    return '$_temp0';
  }

  @override
  String get leaveImpostor => 'Esta partida vai terminar.';

  @override
  String get instructions => 'Como se joga';

  @override
  String get whoWins => 'Quem ganha';

  @override
  String get understood => 'Entendi';

  @override
  String get bingoSteps =>
      'Uma pessoa é o moderador. Os demais são jogadores, cada um com seu celular ou um tabuleiro impresso.\nO moderador tira as cartas e diz o nome em voz alta.\nSe a carta está no seu tabuleiro, toque nela para marcar.\nQuando completar uma linha, grite: Bingo!';

  @override
  String get bingoGoal =>
      'Antes de começar, combinem como se ganha: uma linha ou coluna, uma diagonal ou o tabuleiro cheio.';

  @override
  String get bingoTip =>
      'Para conferir um ganhador, o moderador toca em “Terminar jogo” e vê todas as cartas que saíram.';

  @override
  String get charadesSteps =>
      'Formem as equipes. Em cada turno joga uma equipe, e um dos integrantes atua.\nSó quem atua vê a palavra. Não pode falar nem fazer sons.\nSe a equipe adivinhar, toque em “Acertaram”. Se for muito difícil, toque em “Pular”. Vocês podem limitar os pulos por turno.\nQuando o tempo acabar, confirmem as palavras e passem o celular para a outra equipe.';

  @override
  String charadesGoal(int rounds) {
    return 'Cada palavra adivinhada vale um ponto. Depois de $rounds rodadas, ganha a equipe com mais pontos.';
  }

  @override
  String get charadesTip =>
      'Pouco tempo? “Fim da partida” mostra o resumo antes de terminar as rodadas.';

  @override
  String unscrambleSteps(int lives) {
    return 'Escolha as categorias, o tempo e um nível.\nToque nas letras em ordem para formar a palavra. Se errar, toque em uma letra para tirá-la.\nCada acerto soma um andar à sua torre.\nSe não souber a palavra, toque em “Não sei”. Você só pode passar $lives vezes.';
  }

  @override
  String get unscrambleGoal =>
      'Faça a torre mais alta e supere seu recorde. Se o tempo acabar, o jogo termina.';

  @override
  String unscrambleTip(int helps) {
    return '“Dica” explica a palavra e “Letra” coloca uma no lugar. Você tem $helps ajudas por partida.';
  }

  @override
  String get impostorSteps =>
      'Passem o celular. Todos veem a mesma palavra secreta, menos o impostor.\nUm de cada vez, digam uma só palavra como dica. O impostor finge.\nConversem por um minuto e votem. O mais votado é eliminado e o app revela quem era.\nSe não era o impostor, joguem outra rodada com a mesma palavra.';

  @override
  String get impostorGoal =>
      'O grupo, se eliminar o impostor. O impostor, se chegar ao final ou se adivinhar a palavra ao ser descoberto.';

  @override
  String get impostorTip =>
      'Deem dicas nem muito claras nem muito estranhas. Os eliminados não falam.';

  @override
  String get endGame => 'Terminar jogo';

  @override
  String get keepPlaying => 'Continuar jogando';

  @override
  String get review => 'Conferir';

  @override
  String get backToBoard => 'Voltar ao tabuleiro';

  @override
  String drawnCards(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Saíram $count cartas',
      one: 'Saiu 1 carta',
    );
    return '$_temp0';
  }

  @override
  String get drawnCardsHelp =>
      'Procure aqui as cartas do ganhador e toque nas que encontrar. Se faltar uma, ela não saiu.';

  @override
  String get reviewHelp =>
      'Diga estas cartas ao moderador e toque nas que saíram.';

  @override
  String get privacyTitle => 'Privacidade';

  @override
  String get adChoices => 'Alterar permissões de anúncios';

  @override
  String get privacyText =>
      'Não pedimos cadastro nem criamos contas. Não coletamos seu nome, e-mail ou contatos.\nOs nomes dos jogadores, os recordes e as partidas ficam salvos só no seu celular. Eles são apagados ao desinstalar o app ou ao limpar os dados dele.\nO app mostra anúncios do Google AdMob. Para mostrá-los e evitar fraudes, o Google pode receber dados como o endereço IP, identificadores do aparelho, o modelo do celular, a localização aproximada e se você tocou em um anúncio.\nPedimos anúncios não personalizados e adequados para todos os públicos. Em alguns países vamos perguntar antes de mostrá-los.\nO Google explica como usa esses dados em policies.google.com/technologies/partner-sites.\nO app não é dirigido a menores de 13 anos.\nPara perguntas ou pedidos sobre privacidade: github.com/GenioLibre/Dinamicas_App/issues.';

  @override
  String get hiddenTitle => 'Carta Oculta';

  @override
  String get hiddenDescription =>
      'Reconheça a carta antes que os quadros se abram.';

  @override
  String get hiddenEasy =>
      'Os quadros se abrem um a um. Escolham entre 4 nomes.';

  @override
  String get hiddenMedium =>
      'Atrás dos quadros, a imagem vem borrada, ampliada, em negativo ou de cabeça para baixo. Respondam em voz alta.';

  @override
  String get hiddenHard =>
      'Efeitos mais fortes, redemoinhos e metade das cartas de cabeça para baixo. Respondam em voz alta.';

  @override
  String hiddenSteps(int seconds) {
    return 'Formem as equipes. Cada uma tem um botão da sua cor.\nA carta começa coberta e seus quadros se abrem um a um. No Médio e no Difícil, a imagem de trás também vem alterada.\nSe sua equipe a reconhecer, toque no botão dela. Vocês têm $seconds segundos para responder.\nNo Fácil, escolham entre 4 nomes. Nos outros níveis, digam em voz alta e depois vejam a carta.';
  }

  @override
  String hiddenGoal(int cards) {
    return 'Quanto menos quadros abertos, mais pontos: de 5 a 1. Depois de $cards cartas, ganha a equipe com mais pontos.';
  }

  @override
  String get hiddenTip =>
      'Se errarem no Fácil, ficam fora dessa carta e os outros continuam. Nos outros níveis, cada rival ganha 1 ponto.';

  @override
  String get seeCard => 'Ver a carta';

  @override
  String get sayName => 'Digam o nome em voz alta e depois vejam a carta.';

  @override
  String teamGuessed(String team) {
    return 'A $team acertou?';
  }

  @override
  String get nobodyKnows => 'Ninguém sabe';

  @override
  String get nobodyScored => 'Ninguém acertou';

  @override
  String get rivalsScore => 'Errou: 1 ponto para cada rival';

  @override
  String get favorites => 'Favoritos';

  @override
  String get moreGames => 'Mais jogos';

  @override
  String get addFavorite => 'Adicionar aos favoritos';

  @override
  String get removeFavorite => 'Remover dos favoritos';

  @override
  String get memoryTitle => 'Memória';

  @override
  String get memoryDescription => 'Vire as cartas e encontre os pares.';

  @override
  String get memoryPlayers => 'Jogadores ou equipes';

  @override
  String get memoryPairs => 'Pares';

  @override
  String memoryTurn(String team) {
    return 'Vez da $team';
  }

  @override
  String memoryMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tentativas',
      one: '1 tentativa',
    );
    return '$_temp0';
  }

  @override
  String memoryBest(String moves) {
    return 'Recorde: $moves';
  }

  @override
  String get memorySteps =>
      'Escolha quantos jogam e quantos pares há.\nNa sua vez, vire duas cartas.\nSe forem iguais, você ganha o par e joga de novo.\nSe forem diferentes, elas se escondem e passa a vez.';

  @override
  String get memoryGoal =>
      'Quem encontrar mais pares. Se jogar só, tente usar menos tentativas que no seu recorde.';

  @override
  String get memoryTip =>
      'Preste atenção também nas cartas que os outros viram.';
}
