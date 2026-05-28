import '../../domain/entities/question_entity.dart';

// Banco local de questões — não depende de Firebase nem de internet
class QuestionBank {
  static const Map<String, List<Map<String, dynamic>>> _raw = {
    'pt': [
      {
        'id': 'pt_001',
        'q': 'Assinale a alternativa em que o uso da vírgula está CORRETO:',
        'opts': [
          'Os alunos que estudaram bastante foram todos aprovados na prova.',
          'Os alunos, que estudaram bastante, foram aprovados com mérito.',
          'Maria, foi ao mercado, comprar frutas para o jantar.',
          'O professor explicou, a matéria, com muita paciência.',
          'João e Pedro, foram juntos para a escola naquela manhã.',
        ],
        'correct': 1,
        'exp':
            'A vírgula em "Os alunos, que estudaram bastante, foram aprovados" isola uma oração subordinada adjetiva EXPLICATIVA — refere-se a TODOS os alunos. As demais alternativas separam equivocadamente sujeito de predicado.',
      },
      {
        'id': 'pt_002',
        'q': 'Em relação à concordância verbal, está CORRETA a frase:',
        'opts': [
          'Fazem três anos que não o vejo por aqui.',
          'Houveram muitos problemas na reunião de ontem.',
          'Existem, nesta sala, apenas dez alunos matriculados.',
          'Deve haver muitas soluções para esse caso, fique calmo.',
          'Haviam várias pessoas esperando pacientemente na fila.',
        ],
        'correct': 2,
        'exp':
            'O verbo "existir" é transitivo e concorda com o sujeito "dez alunos" (plural). O verbo "haver" no sentido de existir é impessoal (singular): "Deve HAVER" ✓. "HAVIAM várias pessoas" ✗ — o correto é "havia".',
      },
      {
        'id': 'pt_003',
        'q':
            'A frase "Ele assistiu o filme ontem" está incorreta porque:',
        'opts': [
          'O verbo "assistir" nesse sentido é transitivo direto.',
          'O verbo "assistir" no sentido de "ver" exige a preposição "a".',
          'O verbo "assistir" é sempre intransitivo em qualquer contexto.',
          'O advérbio "ontem" deveria vir antes do verbo.',
          'O pronome "ele" está no caso oblíquo incorreto.',
        ],
        'correct': 1,
        'exp':
            'O verbo "assistir" no sentido de "ver/presenciar" é transitivo indireto — exige preposição "a". Correto: "Ele assistiu AO filme". No sentido de "prestar assistência" também é transitivo indireto.',
      },
      {
        'id': 'pt_004',
        'q': 'Qual alternativa apresenta corretamente as grafias das palavras?',
        'opts': [
          'excessão, excesso, excessivo, exceder',
          'exceção, excesso, excessivo, exceder',
          'exceção, excesso, excesivo, exseder',
          'excessão, excessso, excessivo, exceder',
          'exceção, excesoo, excessivo, exceder',
        ],
        'correct': 1,
        'exp':
            '"Exceção" (do latim exceptio), "excesso" (excessus), "excessivo" e "exceder" são as grafias corretas. "Excessão" não existe em português. "Excesso" e "excessivo" têm "ss", enquanto "exceder" e "exceção" não.',
      },
      {
        'id': 'pt_005',
        'q': 'Qual das frases apresenta SUJEITO INDETERMINADO?',
        'opts': [
          'Choveu bastante ontem na região serrana do estado.',
          'Vendem-se apartamentos modernos neste bairro residencial.',
          'É necessário mais cuidado no trânsito desta cidade.',
          'Precisa-se de funcionários qualificados para o setor jurídico.',
          'Há muitas oportunidades no mercado de trabalho atual.',
        ],
        'correct': 3,
        'exp':
            '"Precisa-se de funcionários" tem sujeito indeterminado: verbo na 3ª pessoa singular + "se" como índice de indeterminação, com complemento preposicionado. "Vendem-se apartamentos" é voz passiva sintética (sujeito = "apartamentos").',
      },
    ],
    'log': [
      {
        'id': 'log_001',
        'q':
            'Se todos os servidores públicos são concursados, e Maria é servidora pública, o que se conclui?',
        'opts': [
          'Maria pode ou não ser concursada, dependendo do cargo.',
          'Maria é necessariamente concursada.',
          'Maria não precisa ser concursada.',
          'Não é possível concluir com as informações dadas.',
          'Maria é concursada apenas se for efetiva.',
        ],
        'correct': 1,
        'exp':
            'Silogismo clássico (modus ponens): "Todo servidor é concursado" + "Maria é servidora" → "Maria é concursada". Se A→B e x∈A, então x∈B. Conclusão necessária e válida.',
      },
      {
        'id': 'log_002',
        'q': 'Na sequência 2, 6, 12, 20, 30, ___, qual é o próximo número?',
        'opts': ['38', '40', '42', '44', '46'],
        'correct': 2,
        'exp':
            'As diferenças consecutivas são 4, 6, 8, 10, 12 (razão 2). Logo: 30 + 12 = 42. Alternativa: n-ésimo termo = n×(n+1). Para n=6: 6×7 = 42.',
      },
      {
        'id': 'log_003',
        'q':
            'A negação correta de "Todos os funcionários chegaram no horário" é:',
        'opts': [
          'Nenhum funcionário chegou no horário do trabalho.',
          'Alguns funcionários não chegaram no horário determinado.',
          'Todos os funcionários chegaram com atraso.',
          'A maioria dos funcionários chegou fora do horário.',
          'Nenhum funcionário atrasou na entrada.',
        ],
        'correct': 1,
        'exp':
            'Negação da universal afirmativa ("Todo A é B") é a particular negativa ("Algum A não é B"). Negação de "Todos chegaram" = "Algum(ns) não chegaram" — basta um caso.',
      },
      {
        'id': 'log_004',
        'q':
            'Num escritório há 30 funcionários: 18 falam inglês, 15 espanhol, 8 os dois. Quantos não falam nenhum?',
        'opts': ['3', '4', '5', '6', '7'],
        'correct': 2,
        'exp':
            'Inclusão-Exclusão: |I ∪ E| = 18 + 15 - 8 = 25. Não falam nenhum: 30 - 25 = 5.',
      },
      {
        'id': 'log_005',
        'q': 'Se "P → Q" é verdadeira e Q é falsa, o que se conclui sobre P?',
        'opts': [
          'P pode ser verdadeira ou falsa.',
          'P é necessariamente verdadeira.',
          'P é necessariamente falsa.',
          'Não se pode concluir nada.',
          'P é verdadeira apenas às vezes.',
        ],
        'correct': 2,
        'exp':
            'Modus tollens: P→Q e ¬Q → ¬P. Se P fosse verdadeira, Q deveria ser verdadeira (pela implicação). Como Q é falsa, P é necessariamente falsa.',
      },
    ],
    'leg': [
      {
        'id': 'leg_001',
        'q': 'Segundo a CF/88, o Ministério Público é definido como:',
        'opts': [
          'Órgão integrante do Poder Executivo federal e estadual.',
          'Órgão auxiliar do Poder Judiciário na persecução criminal.',
          'Instituição permanente essencial à função jurisdicional do Estado.',
          'Autarquia federal dotada de personalidade jurídica própria.',
          'Órgão de controle externo vinculado ao TCU.',
        ],
        'correct': 2,
        'exp':
            'Art. 127 CF/88: "O Ministério Público é instituição permanente, essencial à função jurisdicional do Estado, incumbindo-lhe a defesa da ordem jurídica, do regime democrático e dos interesses sociais e individuais indisponíveis." O MP não integra nenhum dos três Poderes.',
      },
      {
        'id': 'leg_002',
        'q': 'São princípios INSTITUCIONAIS do Ministério Público (CF/88):',
        'opts': [
          'Hierarquia, disciplina e lealdade institucional.',
          'Unidade, indivisibilidade e independência funcional.',
          'Moralidade, publicidade e eficiência administrativa.',
          'Legalidade, impessoalidade e moralidade (LIMPE).',
          'Autonomia, especialidade e irredutibilidade de vencimentos.',
        ],
        'correct': 1,
        'exp':
            'Art. 127, §1º CF/88: UNIDADE (MP é um só), INDIVISIBILIDADE (membros se substituem) e INDEPENDÊNCIA FUNCIONAL (cada membro age segundo sua convicção jurídica).',
      },
      {
        'id': 'leg_003',
        'q': 'O princípio da IMPESSOALIDADE na adm. pública determina que:',
        'opts': [
          'O agente mantenha relações pessoais próximas com os cidadãos.',
          'O agente aja sem favoritismos ou perseguições pessoais, visando o interesse público.',
          'O agente priorize o atendimento de pessoas conhecidas.',
          'Servidores mais antigos sejam tratados de forma diferenciada.',
          'O agente use discricionariedade para beneficiar cidadãos vulneráveis.',
        ],
        'correct': 1,
        'exp':
            'A impessoalidade (art. 37 CF) impede que o agente use o cargo para beneficiar ou prejudicar pessoas por razões pessoais. O ato administrativo visa exclusivamente o interesse público.',
      },
      {
        'id': 'leg_004',
        'q': 'Segundo o Código de Ética (Dec. 1.171/94), é VEDADO ao servidor:',
        'opts': [
          'Exercer com dedicação as atribuições do cargo público.',
          'Ser assíduo e pontual ao serviço em todos os dias.',
          'Usar bens e recursos públicos para atividades particulares.',
          'Tratar com urbanidade e respeito os cidadãos.',
          'Manter conduta compatível com a moralidade administrativa.',
        ],
        'correct': 2,
        'exp':
            'O Dec. 1.171/94 proíbe expressamente o uso de bens públicos para fins particulares, aceitar presentes de quem tenha interesse em decisão do servidor, e práticas que comprometam a boa imagem da administração.',
      },
      {
        'id': 'leg_005',
        'q': 'Quanto às funções do MP, é CORRETO afirmar:',
        'opts': [
          'O MP tem competência exclusiva para prender suspeitos em flagrante.',
          'O MP julga processos criminais em primeira instância.',
          'O MP promove, privativamente, a ação penal pública, salvo exceções.',
          'O MP pode lavrar autos de infração de trânsito.',
          'O MP integra o Poder Executivo e está subordinado ao Governador.',
        ],
        'correct': 2,
        'exp':
            'Art. 129, I CF/88: é função do MP "promover, privativamente, a ação penal pública, na forma da lei". O MP não julga (função do Judiciário) e não integra o Executivo.',
      },
    ],
    'dir': [
      {
        'id': 'dir_001',
        'q':
            'O princípio da Adm. Pública que exige divulgação dos atos para conhecimento público é:',
        'opts': [
          'Legalidade',
          'Impessoalidade',
          'Moralidade',
          'Publicidade',
          'Eficiência',
        ],
        'correct': 3,
        'exp':
            'LIMPE (art. 37 CF/88): Legalidade, Impessoalidade, Moralidade, PUBLICIDADE e Eficiência. A publicidade é condição de eficácia dos atos — salvo hipóteses legais de sigilo.',
      },
      {
        'id': 'dir_002',
        'q':
            'O poder de editar normas gerais e abstratas como decretos denomina-se:',
        'opts': [
          'Poder disciplinar',
          'Poder hierárquico',
          'Poder normativo ou regulamentar',
          'Poder de polícia',
          'Poder vinculado',
        ],
        'correct': 2,
        'exp':
            'O poder NORMATIVO (regulamentar) = prerrogativa de expedir normas gerais e abstratas para complementar a lei. Ex: decretos, portarias, resoluções. ≠ poder disciplinar (pune servidores) e de polícia (restringe direitos).',
      },
      {
        'id': 'dir_003',
        'q': 'São direitos fundamentais do caput do art. 5º da CF/88:',
        'opts': [
          'Vida, liberdade, segurança, emprego e propriedade.',
          'Vida, liberdade, igualdade, segurança e propriedade.',
          'Vida, saúde, educação, segurança e propriedade.',
          'Liberdade, igualdade, moradia, segurança e propriedade.',
          'Vida, liberdade, lazer, segurança e propriedade.',
        ],
        'correct': 1,
        'exp':
            'Art. 5º, caput CF/88: "...inviolabilidade do direito à vida, à liberdade, à igualdade, à segurança e à propriedade." Mnemônico: VLISP.',
      },
      {
        'id': 'dir_004',
        'q':
            'O ato administrativo com DESVIO DE FINALIDADE (desvio de poder) é:',
        'opts': [
          'Válido, desde que tenha atingido resultado benéfico.',
          'Anulável, a critério discricionário da Administração.',
          'Nulo, por vício insanável no elemento finalidade.',
          'Inexistente juridicamente.',
          'Irregular, mas passível de convalidação.',
        ],
        'correct': 2,
        'exp':
            'Desvio de poder: agente usa o poder para fim diverso do previsto em lei. É vício no elemento FINALIDADE — torna o ato NULO (vício insanável, não comporta convalidação).',
      },
      {
        'id': 'dir_005',
        'q': 'A responsabilidade dos servidores públicos abrange:',
        'opts': [
          'Apenas a esfera penal.',
          'Apenas a esfera civil para reparação ao erário.',
          'As esferas civil, penal e administrativa, de forma independente.',
          'A esfera administrativa e penal, mas nunca a civil.',
          'Apenas a esfera administrativa interna.',
        ],
        'correct': 2,
        'exp':
            'O servidor responde nas três esferas de forma INDEPENDENTE: civil (reparação de danos), penal (crimes funcionais) e administrativa (infrações via sindicância/PAD). A absolvição penal só afasta as demais se reconhecida inexistência do fato ou negativa de autoria.',
      },
    ],
    'adm': [
      {
        'id': 'adm_001',
        'q': 'As funções clássicas da administração, segundo Fayol, são:',
        'opts': [
          'Planejar, organizar, coordenar, comandar e controlar.',
          'Planejar, executar, verificar e agir (PDCA).',
          'Liderar, motivar, comunicar, delegar e controlar.',
          'Organizar, dirigir, staffing, coordenar e avaliar.',
          'Planejar, implementar, avaliar, corrigir e relatar.',
        ],
        'correct': 0,
        'exp':
            'Fayol (1916) definiu 5 funções: POC³ — Prever/Planejar, Organizar, Coordenar, Comandar e Controlar. Base da Teoria Clássica da Administração.',
      },
      {
        'id': 'adm_002',
        'q': 'O modelo burocrático de Weber caracteriza-se principalmente por:',
        'opts': [
          'Flexibilidade nas normas e ênfase nas relações informais.',
          'Formalismo, hierarquia rígida, impessoalidade e competência técnica.',
          'Foco em resultados e forte descentralização das decisões.',
          'Valorização da criatividade individual e inovação.',
          'Ausência de hierarquia para facilitar a comunicação horizontal.',
        ],
        'correct': 1,
        'exp':
            'Burocracia weberiana: formalismo (normas escritas), hierarquia definida, impessoalidade (tratamento igual de casos iguais), especialização por competência técnica e separação entre propriedade pública e privada.',
      },
      {
        'id': 'adm_003',
        'q': 'A Reforma Gerencial brasileira (PDRAE/1995) tinha como objetivo:',
        'opts': [
          'Retornar ao modelo patrimonialista.',
          'Fortalecer a burocracia weberiana com mais normas.',
          'Substituir o controle de processos pelo controle de resultados.',
          'Estatizar serviços que haviam sido privatizados.',
          'Eliminar a administração indireta.',
        ],
        'correct': 2,
        'exp':
            'PDRAE propôs: controle de RESULTADOS (não de processos), descentralização, eficiência, foco no cidadão-cliente, criação de agências reguladoras e avaliação de desempenho.',
      },
      {
        'id': 'adm_004',
        'q': 'Planejamento ESTRATÉGICO na administração pública refere-se à:',
        'opts': [
          'Organização das atividades rotineiras do dia a dia.',
          'Definição de objetivos de longo prazo e estratégias para alcançá-los.',
          'Elaboração do orçamento anual e controle das despesas.',
          'Gestão de conflitos interpessoais entre servidores.',
          'Distribuição de tarefas operacionais entre setores.',
        ],
        'correct': 1,
        'exp':
            'Planejamento estratégico = definir missão, visão, objetivos de longo prazo e estratégias, analisando ambiente interno (forças/fraquezas) e externo (oportunidades/ameaças). Orienta políticas públicas de médio e longo prazo.',
      },
      {
        'id': 'adm_005',
        'q': 'A Gestão por Competências (Dec. 5.707/2006) visa principalmente:',
        'opts': [
          'Reduzir o quadro de servidores por demissões incentivadas.',
          'Alinhar as competências dos servidores às necessidades estratégicas.',
          'Centralizar todas as decisões na cúpula do governo.',
          'Criar competição entre servidores para aumentar produtividade.',
          'Substituir concursos por processos seletivos simplificados.',
        ],
        'correct': 1,
        'exp':
            'Dec. 5.707/2006: identificar competências necessárias, mapear as dos servidores (CHA: Conhecimentos, Habilidades e Atitudes), identificar lacunas e orientar ações de capacitação.',
      },
    ],
  };

  /// Retorna questões de um subject como entidades
  static List<QuestionEntity> getBySubject(String subjectId) {
    final raw = _raw[subjectId] ?? [];
    return raw
        .map((m) => QuestionEntity(
              id: m['id'] as String,
              subjectId: subjectId,
              source: 'bank',
              question: m['q'] as String,
              options: List<String>.from(m['opts'] as List),
              correct: m['correct'] as int,
              explanation: m['exp'] as String,
            ))
        .toList();
  }
}
