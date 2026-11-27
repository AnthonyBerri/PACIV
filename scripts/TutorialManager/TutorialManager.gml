enum TUT_STEP {
	WELCOME = 1,
	PLACE_STRAIGHT = 2,
	ROTATE_AND_CURVE = 3,
	REMOVE_RAIL = 4,
	CONNECT_LINE = 5,
	FIRST_DELIVERY = 6,
	TIME_CONTROLS = 7,
	FINISH = 8,
	DONE = 9
}

function TutorialInit() {
	if (!variable_global_exists("tutorial_enabled")) {
		global.tutorial_enabled = true;
	}

	global.tutorial_modal_pause = false;

	if (!global.tutorial_enabled) {
		global.tutorial_step = TUT_STEP.DONE;
		global.tutorial_lock_clock = false;
		return;
	}

	var _need_reset = (!variable_global_exists("tutorial_seen"))
		|| (variable_global_exists("tutorial_reset_requested") && global.tutorial_reset_requested);

	if (_need_reset) {
		global.tutorial_reset_requested = false;
		global.tutorial_seen = {
			new_station: false,
			overload_warn: false,
			first_week: false
		};
		global.tutorial_step = TUT_STEP.WELCOME;
		global.tutorial_lock_clock = true;
		global.tut_straight_placed = 0;
		global.tut_rotated = false;
		global.tut_curve_placed = 0;
		global.tut_removed = 0;
		global.tut_line_connected = false;
		global.tut_delivered = false;
	}

	if (!instance_exists(O_MascotTutorial)) {
		instance_create_layer(0, 0, "Instances", O_MascotTutorial);
	}

	if (global.tutorial_step < TUT_STEP.DONE) {
		TutorialSetStep(global.tutorial_step);
	}
}

function TutorialSetStep(_step) {
	global.tutorial_step = _step;
	if (_step >= TUT_STEP.DONE) {
		global.tutorial_lock_clock = false;
		return;
	}

	global.tutorial_lock_clock = true;
	var _tip = undefined;

	switch (_step) {
		case TUT_STEP.WELCOME:
			_tip = {
				title: "PASSO 1/7 - BEM-VINDO A FERROVIA!",
				text: "Ola! Eu sou o seu guia! Aqui o relogio esta pausado para voce aprender com calma. Seu objetivo e ligar os Depositos [DEP] ate as Estacoes da mesma cor.",
				require_button: true,
				is_modal: false
			};
			break;
		case TUT_STEP.PLACE_STRAIGHT:
			global.tut_straight_placed = 0;
			_tip = {
				title: "PASSO 2/7 - CONSTRUINDO TRILHOS RETOS",
				text: "Com o Trilho Reto (Slot 1) selecionado, clique no mapa com o Botao Esquerdo do mouse (ou tecla Z) para colocar 3 trilhos retos.",
				require_button: false,
				is_modal: false
			};
			break;
		case TUT_STEP.ROTATE_AND_CURVE:
			global.tut_rotated = false;
			global.tut_curve_placed = 0;
			_tip = {
				title: "PASSO 3/7 - CURVAS E ROTACAO",
				text: "Agora selecione o Trilho Curvo com o Scroll do mouse (ou tecla 2), gire a peca com o Botao do Meio (ou tecla X) e coloque 1 curva no mapa!",
				require_button: false,
				is_modal: false
			};
			break;
		case TUT_STEP.REMOVE_RAIL:
			global.tut_removed = 0;
			_tip = {
				title: "PASSO 4/7 - REMOVER E REEMBOLSAR",
				text: "Errou um trilho? Clique com o Botao Direito do mouse (ou segure L) sobre qualquer trilho colocado para remove-lo e recebe-lo de volta no estoque!",
				require_button: false,
				is_modal: false
			};
			break;
		case TUT_STEP.CONNECT_LINE:
			_tip = {
				title: "PASSO 5/7 - CONECTANDO A LINHA",
				text: "Hora de operar! Construa um caminho continuo ligando o quadrado colorido do Deposito [DEP] ate o quadrado da Estacao da mesma cor.",
				require_button: false,
				is_modal: false
			};
			break;
		case TUT_STEP.FIRST_DELIVERY:
			_tip = {
				title: "PASSO 6/7 - ACOMPANHE A ENTREGA",
				text: "Muito bem! O trem partiu sozinho pelos trilhos! Aguarde ele chegar na estacao para atender o pedido e ganhar +1 ponto.",
				require_button: false,
				is_modal: false
			};
			break;
		case TUT_STEP.TIME_CONTROLS:
			_tip = {
				title: "PASSO 7/7 - PAUSAR E AVANCAR O TEMPO",
				text: "No topo da tela, use [||] (ou Espaco) para pausar e construir com calma, e [1x] / [2x] para acelerar o tempo. O botao ao lado (ou ESC) abre o Menu de Pausa!",
				require_button: true,
				is_modal: false
			};
			break;
		case TUT_STEP.FINISH:
			_tip = {
				title: "TUTORIAL CONCLUIDO!",
				text: "Perfeito! A cada fim de semana voce escolhera mais trilhos e uma Perk especial. Quando estiver pronto, confirme para liberar o relogio semanal!",
				require_button: true,
				is_modal: false
			};
			break;
	}

	if (_tip != undefined && instance_exists(O_MascotTutorial)) {
		with (O_MascotTutorial) {
			current_tip = _tip;
			slide_t = 0;
			closing = false;
			char_count = 0;
			read_timer = 0;
			post_task_delay = 0;
		}
	}
}

function TutorialGetTaskStatusText() {
	switch (global.tutorial_step) {
		case TUT_STEP.WELCOME:
			return "TAREFA: Leia a mensagem acima para comecar";
		case TUT_STEP.PLACE_STRAIGHT:
			return "TAREFA: Coloque 3 Trilhos Retos no mapa (" + string(min(3, global.tut_straight_placed)) + "/3)";
		case TUT_STEP.ROTATE_AND_CURVE:
			var _r_str = global.tut_rotated ? "OK" : "Pendente";
			return "TAREFA: Gire com X/Meio (" + _r_str + ") e coloque 1 Curva (" + string(min(1, global.tut_curve_placed)) + "/1)";
		case TUT_STEP.REMOVE_RAIL:
			return "TAREFA: Remova 1 trilho com Botao Direito ou L (" + string(min(1, global.tut_removed)) + "/1)";
		case TUT_STEP.CONNECT_LINE:
			return "TAREFA: Conecte o quadrado do [DEP] ao quadrado da Estacao";
		case TUT_STEP.FIRST_DELIVERY:
			return "TAREFA: Aguarde o trem concluir a 1a entrega na estacao";
		case TUT_STEP.TIME_CONTROLS:
			return "TAREFA: Leia a dica de controle de tempo acima";
		case TUT_STEP.FINISH:
			return "TAREFA: Confirme para iniciar o relogio semanal!";
	}
	return "";
}

function TutorialIsStepTaskDone() {
	switch (global.tutorial_step) {
		case TUT_STEP.PLACE_STRAIGHT:
			return (global.tut_straight_placed >= 3);
		case TUT_STEP.ROTATE_AND_CURVE:
			return (global.tut_rotated && global.tut_curve_placed >= 1);
		case TUT_STEP.REMOVE_RAIL:
			return (global.tut_removed >= 1);
		case TUT_STEP.CONNECT_LINE:
			return global.tut_line_connected;
		case TUT_STEP.FIRST_DELIVERY:
			return global.tut_delivered;
	}
	return false;
}

function TutorialNotifyRailPlaced(_type) {
	if (!variable_global_exists("tutorial_enabled") || !global.tutorial_enabled) return;
	if (global.tutorial_step == TUT_STEP.PLACE_STRAIGHT && _type == RAIL_TYPE.STRAIGHT) {
		global.tut_straight_placed += 1;
	} else if (global.tutorial_step == TUT_STEP.ROTATE_AND_CURVE && _type == RAIL_TYPE.TURN) {
		global.tut_curve_placed += 1;
	}
}

function TutorialNotifyRotated() {
	if (!variable_global_exists("tutorial_enabled") || !global.tutorial_enabled) return;
	if (global.tutorial_step == TUT_STEP.ROTATE_AND_CURVE) {
		global.tut_rotated = true;
	}
}

function TutorialNotifyRailRemoved() {
	if (!variable_global_exists("tutorial_enabled") || !global.tutorial_enabled) return;
	if (global.tutorial_step == TUT_STEP.REMOVE_RAIL) {
		global.tut_removed += 1;
	}
}

function TutorialTrigger(_tip_id) {
	if (!variable_global_exists("tutorial_enabled") || !global.tutorial_enabled) return;

	if (_tip_id == "first_dispatch") {
		global.tut_line_connected = true;
		return;
	}
	if (_tip_id == "first_delivery") {
		global.tut_delivered = true;
		return;
	}

	// Dicas contextuais apos o tutorial inicial terminar
	if (global.tutorial_step < TUT_STEP.DONE) return;
	if (!variable_global_exists("tutorial_seen")) return;
	if (variable_struct_exists(global.tutorial_seen, _tip_id) && global.tutorial_seen[$ _tip_id]) return;

	var _data = undefined;
	switch (_tip_id) {
		case "new_station":
			_data = {
				title: "NOVA ESTACAO NO MAPA!",
				text: "A cidade cresceu! O jogo foi pausado para voce ver a nova estacao. Construa trilhos para conecta-la a um deposito da mesma cor!",
				require_button: true,
				is_modal: true
			};
			break;
		case "overload_warn":
			_data = {
				title: "ALERTA DE DEMANDA!",
				text: "Cuidado! Uma estacao acumulou 4 pedidos. Se ela chegar a 6 pedidos e a barra vermelha encher, sera Fim de Jogo!",
				require_button: true,
				is_modal: true
			};
			break;
		case "first_week":
			_data = {
				title: "FIM DA PRIMEIRA SEMANA!",
				text: "Voce completou sua primeira semana! Escolha 1 dos 3 pacotes abaixo para receber mais trilhos e uma Perk especial.",
				require_button: true,
				is_modal: false
			};
			break;
	}

	if (_data == undefined) return;
	global.tutorial_seen[$ _tip_id] = true;

	if (_data.is_modal) {
		global.tutorial_modal_pause = true;
		global.game_paused = true;
	}

	if (!instance_exists(O_MascotTutorial)) {
		instance_create_layer(0, 0, "Instances", O_MascotTutorial);
	}
	with (O_MascotTutorial) {
		current_tip = _data;
		slide_t = 0;
		closing = false;
		char_count = 0;
		read_timer = 0;
		post_task_delay = 0;
	}
}
