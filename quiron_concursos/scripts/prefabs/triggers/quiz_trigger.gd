class_name QuizTrigger extends Area3D

@onready var _timer: Timer = %Timer

@onready var _question_background: ColorRect = %QuestionBackground

@onready var _question_container: VBoxContainer = %QuestionContainer
@onready var _question_title_label: Label = %QuestionTitleLabel
@onready var _timer_label: Label = %TimerLabel
@onready var _option_01_button: Button = %Option01Button
@onready var _option_02_button: Button = %Option02Button

@onready var _explanation_container: VBoxContainer = %ExplanationContainer
@onready var _explanation_label: Label = %ExplanationLabel

static var _questions_level_1: Array[Question] = []
static var _questions_level_2: Array[Question] = []
static var _questions_level_3: Array[Question] = []

var _question: Question = null

var _selected_option: String = ""

var _time_remaining: int = 30

var _player: Player = null

func _ready() -> void:
	var books: Node3D = %Books
	var book: MeshInstance3D = books.get_children().pick_random()
	
	book.visible = true

static func load_questions() -> void:
	QuizTrigger._questions_level_1.clear()
	QuizTrigger._questions_level_2.clear()
	QuizTrigger._questions_level_3.clear()
	
	# Facil: Estudante
	QuizTrigger._questions_level_1.push_back(Question.new_question("O motivo do ato administrativo discricionário está sujeito a controle jurisdicional?", ["Certo", "Errado"], "Mesmo em atos discricionários, o motivo deve ser lícito e congruente com o interesse público, sujeito a controle judicial.", 0))
	QuizTrigger._questions_level_1.push_back(Question.new_question("É vedada a contratação da execução de obras de engenharia pelo sistema de registro de preços?", ["Certo", "Errado"], "A Lei 14.133/2021 permite expressamente o uso do sistema de registro de preços para obras e serviços de engenharia.", 1))
	QuizTrigger._questions_level_1.push_back(Question.new_question("Pareceres de sondagem e levantamento topográfico são peças técnicas obrigatórias em anteprojetos de contratações integradas para obras?", ["Certo", "Errado"], "Esses documentos fornecem informações cruciais sobre o terreno, sendo essenciais para o planejamento seguro da obra.", 0))
	QuizTrigger._questions_level_1.push_back(Question.new_question("Quando se contrata múltiplas empresas para o mesmo serviço, deve-se manter controle individualizado de cada contratada?", ["Certo", "Errado"], "Necessário para responsabilização, gestão de desempenho e clareza na cobrança de cada prestador.", 0))
	QuizTrigger._questions_level_1.push_back(Question.new_question("Órgãos jurídicos devem auxiliar fiscais de contratos na prevenção de riscos contratuais?", ["Certo", "Errado"], "Esses órgãos fornecem subsídios jurídicos para dirimir dúvidas e evitar problemas na execução contratual.", 0))
	QuizTrigger._questions_level_1.push_back(Question.new_question("Ação negligente do agente público que cause lesão patrimonial configura automaticamente improbidade administrativa?", ["Certo", "Errado"], "Após Lei 14.230/2021, exige-se comprovação de dolo para configurar improbidade com lesão ao erário.", 1))
	QuizTrigger._questions_level_1.push_back(Question.new_question("A liberdade de expressão é um direito fundamental absoluto?", ["Certo", "Errado"], "Possui limites como proteção à dignidade humana, segurança pública e combate a discursos de ódio.", 1))
	QuizTrigger._questions_level_1.push_back(Question.new_question("A CF adota conceito amplo de patrimônio que inclui bens materiais e imateriais?", ["Certo", "Errado"], "Artigo 216 abrange bens imateriais como formas de expressão e modos de fazer tradicionais.", 0))
	QuizTrigger._questions_level_1.push_back(Question.new_question("Lei estadual pode restringir capacidade eleitoral passiva de membros do MP para chefia da instituição?", ["Certo", "Errado"], "Competência é privativa da União, sendo inconstitucional lei estadual sobre o tema.", 0))
	QuizTrigger._questions_level_1.push_back(Question.new_question("A adoção só pode ser efetivada a brasileiros natos ou naturalizados?", ["Certo", "Errado"], "Legislação prioriza o melhor interesse da criança, sem restrição de nacionalidade dos adotantes.", 1))
	QuizTrigger._questions_level_1.push_back(Question.new_question("A promoção de programas de saúde infantil é responsabilidade exclusiva do poder público?", ["Certo", "Errado"], "Constituição e ECA permitem participação complementar de entidades não governamentais.", 1))
	QuizTrigger._questions_level_1.push_back(Question.new_question("Estados e municípios devem aplicar mínimo de 25% da receita de impostos na manutenção do ensino?", ["Certo", "Errado"], "Regra fundamental para financiamento da educação pública conforme CF e LDB.", 0))
	QuizTrigger._questions_level_1.push_back(Question.new_question("Lei sobre normas gerais para organização do MP estadual é de iniciativa privativa do presidente?", ["Certo", "Errado"], "Artigo 61, §1º, II, 'd' da CF atribui iniciativa privativa ao Presidente da República.", 0))
	QuizTrigger._questions_level_1.push_back(Question.new_question("Lei de iniciativa parlamentar para bolsa-aluguel é inconstitucional mesmo sem criar órgãos ou modificar servidores?", ["Certo", "Errado"], "Pode ser constitucional se apenas detalhar execução de política pública existente.", 1))
	QuizTrigger._questions_level_1.push_back(Question.new_question("Municípios podem proibir discussão de questões de gênero nos currículos escolares?", ["Certo", "Errado"], "Competência legislativa concorrente não permite invadir diretrizes nacionais sobre temas transversais.", 1))
	QuizTrigger._questions_level_1.push_back(Question.new_question("A fiscalização contábil dos estados é exercida pelas assembleias legislativas e sistema de controle interno?", ["Certo", "Errado"], "Controle externo pelas assembleias e controle interno integrado por cada poder.", 0))
	QuizTrigger._questions_level_1.push_back(Question.new_question("Súmula vinculante do STF sempre produz efeitos imediatos, sem possibilidade de modulação?", ["Certo", "Errado"], "STF pode restringir efeitos ou postergar eficácia por decisão de 2/3 dos membros.", 1))
	QuizTrigger._questions_level_1.push_back(Question.new_question("O efeito vinculante das decisões em controle concentrado vincula o Legislativo no exercício da função de legislar?", ["Certo", "Errado"], "Decisões vinculam Judiciário e Administração, mas não impedem o Legislativo de criar novas leis.", 1))
	QuizTrigger._questions_level_1.push_back(Question.new_question("Lei que isenta pobres de custos para registro civil e RG é constitucional?", ["Certo", "Errado"], "Funde-se nos princípios da dignidade humana, acesso à justiça e igualdade material.", 0))
	QuizTrigger._questions_level_1.push_back(Question.new_question("Exigir requerimento administrativo prévio para ação judicial previdenciária viola inafastabilidade da jurisdição?", ["Certo", "Errado"], "Dispensável quando entendimento da administração é notória e reiteradamente contrário.", 1))
	QuizTrigger._questions_level_1.push_back(Question.new_question("O Ceará pode intervir em municípios por dívida fundada não paga em 2 anos consecutivos por força maior?", ["Certo", "Errado"], "A CF veda intervenção justamente quando o não pagamento decorre de força maior.", 1))
	QuizTrigger._questions_level_1.push_back(Question.new_question("Unidade, indivisibilidade e independência funcional são princípios do MP do Ceará?", ["Certo", "Errado"], "Princípios institucionais inerentes a todo Ministério Público brasileiro.", 0))
	QuizTrigger._questions_level_1.push_back(Question.new_question("Compete aos TRFs julgar recursos contra decisões de juízes estaduais no exercício da competência federal?", ["Certo", "Errado"], "Recursos de decisões em competência federal delegada são julgados pelos TRFs.", 0))
	QuizTrigger._questions_level_1.push_back(Question.new_question("Compete ao STF julgar mandados de segurança contra ato de ministro de Estado?", ["Certo", "Errado"], "Competência é do STJ, não do STF (ato de ministro ≠ ato do Presidente).", 1))
	QuizTrigger._questions_level_1.push_back(Question.new_question("Servidor readaptável não tem direito subjetivo à aposentadoria por incapacidade?", ["Certo", "Errado"], "Readaptação é medida prioritária; aposentadoria só quando impossível a readaptação.", 0))
	QuizTrigger._questions_level_1.push_back(Question.new_question("STF e tribunais superiores têm jurisdição apenas na capital federal?", ["Certo", "Errado"], "Têm jurisdição em todo território nacional.", 1))
	QuizTrigger._questions_level_1.push_back(Question.new_question("São princípios do MP: pluralidade, diversidade e independência funcional?", ["Certo", "Errado"], "Princípios constitucionais são unidade, indivisibilidade e independência funcional.", 1))
	QuizTrigger._questions_level_1.push_back(Question.new_question("A CF admite pena de morte em caso de guerra declarada?", ["Certo", "Errado"], "Artigo 5º, XLVII prevê exceção em caso de guerra declarada.", 0))
	QuizTrigger._questions_level_1.push_back(Question.new_question("A livre iniciativa é um dos fundamentos da República Federativa do Brasil?", ["Certo", "Errado"], "Prevista no artigo 1º, IV da Constituição como fundamento do Estado.", 0))
	QuizTrigger._questions_level_1.push_back(Question.new_question("Compete privativamente à União registrar e fiscalizar concessões de recursos hídricos e minerais?", ["Certo", "Errado"], "É competência concorrente com estados e DF (CF, art. 24).", 1))
	QuizTrigger._questions_level_1.push_back(Question.new_question("Ao Distrito Federal são atribuídas competências legislativas de estados e municípios?", ["Certo", "Errado"], "O DF acumula competências estaduais e municipais conforme artigo 32 da CF.", 0))

	# Medio: Estagiario
	QuizTrigger._questions_level_2.push_back(Question.new_question("Conselho gestor com única função de apreciar assunto tem caráter consultivo?", ["Certo", "Errado"], "Quando apenas analisa e opina sem poder decisório, caracteriza-se como consultivo.", 0))
	QuizTrigger._questions_level_2.push_back(Question.new_question("Pode ser exigida garantia de até 30% do valor inicial em contratos de obras de grande vulto?", ["Certo", "Errado"], "Lei 14.133/2021 permite seguro-garantia com cláusula de retomada nesse percentual.", 0))
	QuizTrigger._questions_level_2.push_back(Question.new_question("É permitido registro de preços sem indicação do total a adquirir quando serviço integra fornecimento de bens?", ["Certo", "Errado"], "A lei exige indicação do quantitativo total, mesmo que estimado.", 1))
	QuizTrigger._questions_level_2.push_back(Question.new_question("Contratos por inexigibilidade com empresas de notória especialização podem prever subcontratação?", ["Certo", "Errado"], "Proibida a subcontratação nesses casos, pois a especialização é intransferível.", 1))
	QuizTrigger._questions_level_2.push_back(Question.new_question("Em emergência, obras e serviços devem ser concluídos em até 6 meses para dispensar licitação?", ["Certo", "Errado"], "Prazo máximo é de 1 ano, conforme Lei 14.133/2021.", 1))
	QuizTrigger._questions_level_2.push_back(Question.new_question("A legislação prevê apenas teto máximo, sem mínimo, para multas em contratos administrativos?", ["Certo", "Errado"], "Lei estabelece limites mínimos e máximos proporcionais ao valor do contrato.", 1))
	QuizTrigger._questions_level_2.push_back(Question.new_question("Licitante vencedor tem 30 dias para prestar garantia após homologação?", ["Certo", "Errado"], "Prazo mínimo de 30 dias contados da homologação e antes da assinatura.", 0))
	QuizTrigger._questions_level_2.push_back(Question.new_question("O princípio da competitividade exige julgamento por critérios objetivos pré-definidos?", ["Certo", "Errado"], "Competitividade refere-se à ampla disputa; julgamento objetivo é princípio distinto.", 1))
	QuizTrigger._questions_level_2.push_back(Question.new_question("O MPCE integra a administração indireta do estado?", ["Certo", "Errado"], "MP é instituição autônoma e independente, não integrante da administração direta/indireta.", 1))
	QuizTrigger._questions_level_2.push_back(Question.new_question("Agente que recebe vantagem para tolerar contrabando comete improbidade com lesão ao erário?", ["Certo", "Errado"], "Enquadra-se em enriquecimento ilícito e atentado a princípios, não necessariamente lesão direta.", 1))
	QuizTrigger._questions_level_2.push_back(Question.new_question("A RFB busca integração pan-americana visando comunidade de nações?", ["Certo", "Errado"], "Foco é na integração latino-americana, não em toda a América (CF, art. 4º).", 1))
	QuizTrigger._questions_level_2.push_back(Question.new_question("Renúncia da nacionalidade brasileira permite readquirir nacionalidade originária?", ["Certo", "Errado"], "Emenda Constitucional 131/2023 permite reaquisição da nacionalidade originária.", 0))
	QuizTrigger._questions_level_2.push_back(Question.new_question("MP pode ajuizar habeas corpus em favor de terceiros?", ["Certo", "Errado"], "Possui legitimidade para garantir direitos fundamentais de terceiros.", 0))
	QuizTrigger._questions_level_2.push_back(Question.new_question("Convocar indígena para depoimento em CPI fora de suas terras viola liberdade de locomoção?", ["Certo", "Errado"], "CF veda remoção de grupos indígenas de suas terras, salvo exceções constitucionais.", 0))
	QuizTrigger._questions_level_2.push_back(Question.new_question("Cooperativas de garimpeiros têm prioridade na autorização de pesquisa em áreas atuantes?", ["Certo", "Errado"], "Previsão constitucional no artigo 174, §4º.", 0))
	QuizTrigger._questions_level_2.push_back(Question.new_question("Mandado de segurança pode ser impetrado contra agente de pessoa jurídica no exercício do poder público?", ["Certo", "Errado"], "Artigo 5º, LXIX da CF e Lei 12.016/2009 permitem contra agentes de entidades com atribuições públicas.", 0))
	QuizTrigger._questions_level_2.push_back(Question.new_question("Associação civil pode ajuizar ação popular para anular ato lesivo ao patrimônio público?", ["Certo", "Errado"], "Legitimidade ativa é exclusiva do cidadão (pessoa física). Instrumento adequado é ação civil pública.", 1))
	QuizTrigger._questions_level_2.push_back(Question.new_question("União pode instituir isenções fiscais permanentes para reduzir desigualdades regionais?", ["Certo", "Errado"], "Benefícios fiscais devem ter temporalidade definida para preservar equilíbrio federativo.", 1))
	QuizTrigger._questions_level_2.push_back(Question.new_question("Atos de improbidade administrativa acarretam perda dos direitos políticos?", ["Certo", "Errado"], "Consequências são suspensão dos direitos políticos, não perda definitiva (CF, art. 37, §4º).", 1))
	QuizTrigger._questions_level_2.push_back(Question.new_question("Proibição de pulverização aérea de agrotóxicos é matéria de competência concorrente?", ["Certo", "Errado"], "Envolve saúde e meio ambiente (CF, art. 24, VI e VIII), competência concorrente.", 0))
	QuizTrigger._questions_level_2.push_back(Question.new_question("Norma estadual que extingue punibilidade por prescrição em falta disciplinar é inconstitucional?", ["Certo", "Errado"], "Direito penal e processual penal são matérias de competência legislativa privativa da União.", 0))
	QuizTrigger._questions_level_2.push_back(Question.new_question("Normas programáticas criam dever para o legislador e permitem controle de inconstitucionalidade por omissão?", ["Certo", "Errado"], "Estabelecem diretrizes para atuação estatal e fundamentam controle de omissão.", 0))
	QuizTrigger._questions_level_2.push_back(Question.new_question("É permitido menção à vida sexual pregressa da vítima em crimes de violência contra a mulher?", ["Certo", "Errado"], "Lei 14.245/2021 proíbe inquirição sobre vida íntima, salvo relevância comprovada.", 1))
	QuizTrigger._questions_level_2.push_back(Question.new_question("Normas de eficácia plena podem ser restringidas pelo legislador infraconstitucional?", ["Certo", "Errado"], "Normas de eficácia plena são autoaplicáveis e não podem ser restringidas.", 1))
	QuizTrigger._questions_level_2.push_back(Question.new_question("Presidente fica suspenso após recebimento de denúncia por crime de responsabilidade pela Câmara?", ["Certo", "Errado"], "Suspensão ocorre após instauração do processo pelo Senado (CF, art. 86, §1º).", 1))
	QuizTrigger._questions_level_2.push_back(Question.new_question("Lei orgânica municipal deve reproduzir regras de sucessão do executivo federal?", ["Certo", "Errado"], "Municípios têm autonomia para organizar sua estrutura dentro dos princípios constitucionais.", 1))
	QuizTrigger._questions_level_2.push_back(Question.new_question("Órgãos públicos devem realizar avaliação de políticas públicas com divulgação de resultados?", ["Certo", "Errado"], "Previsão no artigo 37, §16 da CF (incluído pela EC 109/2021).", 0))
	QuizTrigger._questions_level_2.push_back(Question.new_question("Estados podem estabelecer regras diferenciadas para aposentadoria de servidores com deficiência?", ["Certo", "Errado"], "Artigo 40, §4º-A da CF permite lei complementar estadual com requisitos diferenciados.", 0))
	QuizTrigger._questions_level_2.push_back(Question.new_question("Servidor público federal aposenta-se aos 65 anos (homem) e 62 anos (mulher)?", ["Certo", "Errado"], "Regra geral do artigo 40, §1º, III da CF (EC 103/2019).", 0))

	# Difícil: Servidor
	QuizTrigger._questions_level_3.push_back(Question.new_question("Órgãos públicos devem instituir modelos de contratos padronizados com auxílio jurídico?", ["Certo", "Errado"], "Lei 14.133/2021 prevê elaboração de modelos padronizados com assessoramento técnico.", 0))
	QuizTrigger._questions_level_3.push_back(Question.new_question("Lei estadual pode conceder porte institucional a agentes penitenciários?", ["Certo", "Errado"], "Matéria bélica é de competência legislativa privativa da União (CF, art. 22, XXI).", 1))
	QuizTrigger._questions_level_3.push_back(Question.new_question("Lei municipal pode obrigar shoppings a ter ambulatório médico equipado?", ["Certo", "Errado"], "Invade competência privativa da União para legislar sobre direito civil (CF, art. 22, I).", 1))
	QuizTrigger._questions_level_3.push_back(Question.new_question("Atos administrativos discricionários são insuscetíveis de controle judicial?", ["Certo", "Errado"], "Podem ser controlados quanto à legalidade, finalidade, motivação e proporcionalidade.", 1))
	QuizTrigger._questions_level_3.push_back(Question.new_question("Posse em cargo público pode dispensar inspeção médica a critério da administração?", ["Certo", "Errado"], "Aptidão física/mental é requisito essencial e não pode ser dispensada (Lei 8.112/1990, art. 5º, VI).", 1))
	QuizTrigger._questions_level_3.push_back(Question.new_question("Criação de cargos públicos exige lei em sentido formal?", ["Certo", "Errado"], "Artigo 5º da Lei 8.112/1990 exige lei específica para criação de cargos.", 0))
	QuizTrigger._questions_level_3.push_back(Question.new_question("Decisão coordenada não se aplica a processos de licitação ou poder sancionador?", ["Certo", "Errado"], "Lei 9.784/1999, art. 49-A, §6º veda expressamente aplicação nesses casos.", 0))
	QuizTrigger._questions_level_3.push_back(Question.new_question("Excesso de poder envolve vício de competência e desvio de poder vício de finalidade?", ["Certo", "Errado"], "Excesso = ultrapassar limites da competência; Desvio = finalidade diversa da legal.", 0))
	QuizTrigger._questions_level_3.push_back(Question.new_question("Parcelas indenizatórias não são computadas nos limites remuneratórios constitucionais?", ["Certo", "Errado"], "Natureza indenizatória as exclui do cálculo, independente de previsão em lei complementar.", 1))
	QuizTrigger._questions_level_3.push_back(Question.new_question("Licitação é dispensável para contratar técnico de notória especialização para comissão de avaliação?", ["Certo", "Errado"], "Serviços técnicos especializados singularizados permitem dispensa (Lei 14.133/2021, art. 74, III).", 0))
	QuizTrigger._questions_level_3.push_back(Question.new_question("Adquirir bem de representante comercial exclusivo configura inexigibilidade de licitação?", ["Certo", "Errado"], "Quando há inviabilidade de competição, caracteriza-se inexigibilidade.", 0))
	QuizTrigger._questions_level_3.push_back(Question.new_question("Auditoria interna em estatais deve vincular-se ao conselho de administração?", ["Certo", "Errado"], "Lei 13.303/2016 determina vínculo com conselho ou comitê de auditoria estatutário.", 0))
	QuizTrigger._questions_level_3.push_back(Question.new_question("Pesquisa de preços pode admitir preço estimado com menos de três preços justificados?", ["Certo", "Errado"], "Excepcionalmente permitido com justificativa aprovada pela autoridade competente.", 0))
	QuizTrigger._questions_level_3.push_back(Question.new_question("Contratos de obras com proposta inferior a 85% do orçado exigem garantia adicional?", ["Certo", "Errado"], "Medida de segurança contra propostas inexequíveis.", 0))
	QuizTrigger._questions_level_3.push_back(Question.new_question("Controle judicial pode ignorar consequências práticas das decisões?", ["Certo", "Errado"], "Jurisprudência exige análise de proporcionalidade e impacto das decisões.", 1))
	QuizTrigger._questions_level_3.push_back(Question.new_question("Contratos administrativos devem obrigatoriamente estabelecer índice de reajuste com data-base vinculada à assinatura?", ["Certo", "Errado"], "Reajuste deve ter data-base vinculada à apresentação da proposta (Lei 14.133/2021, art. 25, §8º).", 1))
	QuizTrigger._questions_level_3.push_back(Question.new_question("Presidente pode extinguir cargos públicos vagos por decreto?", ["Certo", "Errado"], "Artigo 84, VI, 'b' da CF permite extinção de cargos vagos por decreto presidencial.", 0))
	QuizTrigger._questions_level_3.push_back(Question.new_question("Investidura em função pública ocorre com a nomeação?", ["Certo", "Errado"], "Ocorre com a posse, conforme artigo 7º da Lei 8.112/1990.", 1))
	QuizTrigger._questions_level_3.push_back(Question.new_question("PPPs permitem contraprestação por cessão de créditos não tributários?", ["Certo", "Errado"], "Lei 11.079/2004, art. 6º, I, 'd' permite expressamente essa forma de contraprestação.", 1))
	QuizTrigger._questions_level_3.push_back(Question.new_question("Grave perturbação da ordem pública autoriza contratação direta por inexigibilidade?", ["Certo", "Errado"], "Autoriza dispensa de licitação (Lei 14.133/2021, art. 74, VIII).", 1))
	QuizTrigger._questions_level_3.push_back(Question.new_question("Lei de improbidade aplica-se contra patrimônio de entidade privada que recebe subvenção pública?", ["Certo", "Errado"], "Artigo 1º, parágrafo único da Lei 8.429/1992 inclui entidades que recebem subvenção.", 0))
	QuizTrigger._questions_level_3.push_back(Question.new_question("Agências reguladoras devem encaminhar relatório anual circunstanciado ao Congresso?", ["Certo", "Errado"], "Previsão no artigo 8º da Lei 13.848/2019.", 0))
	QuizTrigger._questions_level_3.push_back(Question.new_question("Advogado-Geral da União é nomeado livremente pelo presidente entre maiores de 35 anos com notável saber jurídico?", ["Certo", "Errado"], "Requisitos do artigo 131, §1º da CF.", 0))
	QuizTrigger._questions_level_3.push_back(Question.new_question("É possível criar território federal com lei autorizativa da assembleia legislativa estadual?", ["Certo", "Errado"], "Criação é regulada por lei complementar federal, sem necessidade de autorização estadual (CF, art. 18, §2º).", 1))
	QuizTrigger._questions_level_3.push_back(Question.new_question("Municípios em territórios federais têm autonomia política?", ["Certo", "Errado"], "Artigo 33, §1º da CF aplica o regime de autonomia municipal aos territórios.", 0))
	QuizTrigger._questions_level_3.push_back(Question.new_question("Recursos sem despesa por rejeição da LOA podem ser usados via créditos especiais sem autorização legislativa?", ["Certo", "Errado"], "Créditos especiais exigem prévia e específica autorização legislativa.", 1))
	QuizTrigger._questions_level_3.push_back(Question.new_question("Audiências públicas devem permitir abordagem de diversas correntes de opinião?", ["Certo", "Errado"], "Princípio da pluralidade exige manifestação de defensores e opositores.", 0))
	QuizTrigger._questions_level_3.push_back(Question.new_question("Sanção presidencial supre vício de iniciativa em projeto sobre políticas públicas?", ["Certo", "Errado"], "Vício de iniciativa não é sanado pela posterior sanção.", 1))
	QuizTrigger._questions_level_3.push_back(Question.new_question("Mandado de injunção coletivo pode ser impetrado por entidade sindical?", ["Certo", "Errado"], "Lei 13.300/2016, art. 12, V confere legitimidade às entidades sindicais.", 0))
	QuizTrigger._questions_level_3.push_back(Question.new_question("Juiz deve adotar interpretação flexível para pertinência temática em ação civil pública?", ["Certo", "Errado"], "Exige-se relação lógica entre objeto da ação e finalidade estatutária da associação.", 0))
	
	QuizTrigger._questions_level_1.shuffle()
	QuizTrigger._questions_level_2.shuffle()
	QuizTrigger._questions_level_3.shuffle()

func _update_question_display() -> void:
	_time_remaining = 30
	
	_question_title_label.text = _question.title
	_timer_label.text = "Tempo restante: %d" % _time_remaining
	
	_option_01_button.text = _question.options[0]
	_option_02_button.text = _question.options[1]
	
	_explanation_label.text = _question.explanation
	
	_question_background.visible = true
	_question_container.visible = true
	_explanation_container.visible = false
	
	_timer.start()

func _show_explanation() -> void:
	_timer.stop()
	
	_question_container.visible = false
	_explanation_container.visible = true

func _on_body_entered(player: Player) -> void:
	if player.username == WebSocket.player_username:
		_player = player
		player.change_state(Player.State.IDLE)
		
		match _player.get_tier():
			0:
				_question = QuizTrigger._questions_level_1.pop_back()
			1:
				_question = QuizTrigger._questions_level_2.pop_back()
			2:
				_question = QuizTrigger._questions_level_3.pop_back()
		
		_update_question_display()

func _on_option_01_button_pressed() -> void:
	_selected_option = _option_01_button.text
	
	_show_explanation()

func _on_option_02_button_pressed() -> void:
	_selected_option = _option_02_button.text
	
	_show_explanation()

func _on_timer_timeout() -> void:
	_timer_label.text = "Tempo restante: %d" % _time_remaining
	
	if _time_remaining > 0:
		_time_remaining -= 1
		_timer.start()
	else:
		_player.change_state(Player.State.RUN)
		_question_background.visible = false
		_player = null

func _on_continue_button_pressed() -> void:
	if _question.is_correct(_selected_option):
		_player.change_state(Player.State.SPRINT)
	else:
		_player.change_state(Player.State.RUN)
	
	_question_background.visible = false
	_player = null
