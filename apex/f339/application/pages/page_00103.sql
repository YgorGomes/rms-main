prompt --application/pages/page_00103
begin
--   Manifest
--     PAGE: 00103
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.11'
,p_default_workspace_id=>14422258495952708
,p_default_application_id=>339
,p_default_id_offset=>119132433203042183
,p_default_owner=>'RMSOWN'
);
wwv_flow_imp_page.create_page(
 p_id=>103
,p_name=>'RMS-ATUALIZACAO-DADOS-CADASTRAIS'
,p_alias=>'RMS-ATUALIZACAO-DADOS-CADASTRAIS'
,p_page_mode=>'MODAL'
,p_step_title=>unistr('Atualiza\00E7\00E3o de Dados Cadastrais')
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function buscarcep(){',
'',
'			 var cep  = document.getElementById(''P103_CEP'').value;',
'			 var urlrecebida =  ''https://viacep.com.br/ws/''+cep+''/json/'';',
'		     var xhttp       = new XMLHttpRequest();',
'			 ',
'    if (cep.length < 1) {',
'		',
'         document.getElementById(''P103_ENDERECO'').focus();',
'		 ',
'	}',
'	else {',
'		if 	((cep.length < 9)) {',
'			',
'			       ',
'			',
'					  msgCep();',
'					  ',
'					  document.getElementById(''P103_CEP'').value = '''';',
'						   ',
'					  document.getElementById(''P103_ENDERECO'').value = '''';',
'					  ',
'					  document.getElementById(''P103_BAIRRO'').value = '''';',
'					  ',
'					  document.getElementById(''P103_CIDADE'').value = '''';',
'					  ',
'					  document.getElementById(''P103_UF'').value = '''';',
'						  ',
'					  document.getElementById(''P103_NUMERO'').value = '''';',
'					  ',
'					  document.getElementById(''P103_COMPLEMENTO'').value = ''''; 				 ',
'					 ',
'						  }',
'		',
'		     else {',
'				 ',
'				 				 xhttp.open("GET", urlrecebida, true);',
'								 xhttp.onreadystatechange = function()',
'',
unistr('										 {//Fun\00E7\00E3o a ser chamada quando a requisi\00E7\00E3o retornar do servidor'),
'										  if (xhttp.readyState == 4 && xhttp.status == 200 ) ',
'										  {//Verifica se o retorno do servidor deu certo',
'											var resposta = JSON.parse(xhttp.responseText) ;',
'',
'											 ',
'	 							',
'								 {',
'									if ((typeof resposta.erro === ''undefined'')) {',
'									  console.log(resposta);',
'',
'									  document.getElementById(''P103_ENDERECO'').value = resposta.logradouro;',
'									  document.getElementById(''P103_ENDERECO_CONTAINER'').className += '' is-active'';',
'',
'									  document.getElementById(''P103_BAIRRO'').value = resposta.bairro;',
'									  document.getElementById(''P103_BAIRRO_CONTAINER'').className += '' is-active'';',
'',
'									  document.getElementById(''P103_CIDADE'').value = resposta.localidade;',
'									  document.getElementById(''P103_CIDADE_CONTAINER'').className += '' is-active'';',
'',
'									  document.getElementById(''P103_UF'').value = resposta.uf;',
'									  document.getElementById(''P103_UF_CONTAINER'').className += '' is-active'';							',
'									}',
'													  ',
'',
'									  else {',
'',
'													  msgCep();',
'',
'',
'									  document.getElementById(''P103_ENDERECO'').value = null;',
'',
'									  document.getElementById(''P103_BAIRRO'').value = null;',
'',
'									  document.getElementById(''P103_CIDADE'').value = null;',
'',
'									  document.getElementById(''P103_UF'').value = null;',
'',
'									  document.getElementById(''P103_NUMERO'').value = null;',
'',
'									  document.getElementById(''P103_COMPLEMENTO'').value = null;',
'										',
'',
'',
'											}',
'								 }',
'								}',
'							 }',
'				  xhttp.send();',
'			 }		',
'	}',
'}'))
,p_step_template=>wwv_flow_imp.id(251255879017003865)
,p_page_template_options=>'#DEFAULT#'
,p_dialog_width=>'1080'
,p_protection_level=>'C'
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(274289583562561712)
,p_plug_name=>'Buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401049327609715723)
,p_plug_display_sequence=>30
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_point=>'REGION_POSITION_03'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(507678309153516563)
,p_plug_name=>unistr('Endere\00E7o')
,p_region_name=>'RegionEndereco'
,p_region_template_options=>'#DEFAULT#:t-Region--textContent:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(508415172802062099)
,p_plug_name=>'Dados cadastrais'
,p_region_name=>'RegionDadosPessoais'
,p_region_template_options=>'#DEFAULT#:t-Region--stacked:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(173785004952631773)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(274289583562561712)
,p_button_name=>'SAVE'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--iconLeft:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Salvar Dados'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'RIGHT'
,p_button_redirect_url=>'javascript:saveButton(''SAVE'');'
,p_icon_css_classes=>'fa-check'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(161825232141205605)
,p_branch_name=>'Go To Page 6'
,p_branch_action=>'f?p=&APP_ID.:6:&SESSION.::&DEBUG.::P6_RETURN_103:A&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(262733691540091341)
,p_name=>'P103_WHATSAPP'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(508415172802062099)
,p_prompt=>'Whatsapp (DDD)'
,p_placeholder=>'Exemplo: (99) 99999-9999'
,p_display_as=>'PLUGIN_APEX MASK PLUGIN'
,p_cSize=>30
,p_cHeight=>1
,p_tag_attributes=>'onBlur="whatsappCheck(this.value,''P1_WHATSAPP'')"'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'attribute_01', '(00) 00000-0000',
  'attribute_02', 'N',
  'attribute_03', 'N',
  'attribute_04', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(458658184215712436)
,p_name=>'P103_CEP'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(507678309153516563)
,p_prompt=>'CEP'
,p_display_as=>'PLUGIN_APEX MASK PLUGIN'
,p_cSize=>30
,p_cHeight=>1
,p_tag_attributes=>'onBlur="buscarcep()";'
,p_colspan=>2
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'attribute_01', '00000-000',
  'attribute_02', 'N',
  'attribute_03', 'N',
  'attribute_04', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(458658554743712437)
,p_name=>'P103_ENDERECO'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(507678309153516563)
,p_prompt=>unistr('Endere\00E7o')
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_colspan=>7
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(458658925980712430)
,p_name=>'P103_RETORNO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(508415172802062099)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(458658940649712437)
,p_name=>'P103_NUMERO'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(507678309153516563)
,p_prompt=>unistr('N\00FAmero')
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(458659298070712430)
,p_name=>'P103_MENSAGEM'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(508415172802062099)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(458659342348712437)
,p_name=>'P103_COMPLEMENTO'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(507678309153516563)
,p_prompt=>'Complemento'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(458659721093712430)
,p_name=>'P103_NOME'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(508415172802062099)
,p_prompt=>'Nome'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_colspan=>6
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(458659754119712437)
,p_name=>'P103_BAIRRO'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(507678309153516563)
,p_prompt=>'Bairro'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(458660049205712430)
,p_name=>'P103_DATA_NASCIMENTO'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(508415172802062099)
,p_prompt=>'Data de Nascimento '
,p_display_as=>'PLUGIN_APEX MASK PLUGIN'
,p_cSize=>30
,p_cHeight=>1
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'attribute_01', '99/99/9999',
  'attribute_02', 'N',
  'attribute_03', 'N',
  'attribute_04', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(458660102497712437)
,p_name=>'P103_CIDADE'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(507678309153516563)
,p_prompt=>'Cidade'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(458660466588712431)
,p_name=>'P103_CPF'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(508415172802062099)
,p_prompt=>'CPF'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(458660557365712438)
,p_name=>'P103_UF'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(507678309153516563)
,p_prompt=>'Estado'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(458661246905712431)
,p_name=>'P103_CELULAR'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(508415172802062099)
,p_prompt=>'Celular (DDD)'
,p_placeholder=>'Exemplo: (99) 99999-9999'
,p_display_as=>'PLUGIN_APEX MASK PLUGIN'
,p_cSize=>30
,p_cHeight=>1
,p_tag_attributes=>'onBlur="celularCheck(this.value,''P1_CELULAR'')"'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'attribute_01', '(00) 00000-0000',
  'attribute_02', 'N',
  'attribute_03', 'N',
  'attribute_04', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(458662048709712432)
,p_name=>'P103_EMAIL'
,p_is_required=>true
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(508415172802062099)
,p_prompt=>'Email'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_tag_attributes=>'onBlur="validacaoEmail(''P1_EMAIL'')";'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_item_comment=>'onkeypress="validacaoEmail(f1.email)"'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(225643166380439506)
,p_name=>'Aviso'
,p_event_sequence=>10
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(225643275144439507)
,p_event_id=>wwv_flow_imp.id(225643166380439506)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_ALERT'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('Alguns de seus dados cadastrais podem estar incompletos ou incorretos! Verifique e Altere caso necess\00E1rio!<br><br>'),
'',
'Se todos dados estiverem corretos clique em <b>''Salvar Dados''</b>'))
,p_attribute_02=>unistr('Atualiza\00E7\00E3o de Dados')
,p_attribute_03=>'information'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(216182559000244184)
,p_name=>'Primeiro Acesso'
,p_event_sequence=>20
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(216182665430244185)
,p_event_id=>wwv_flow_imp.id(216182559000244184)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_EXECUTE_PLSQL_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'',
':GLOBAL_PRIMEIRO_ACESSO := 1;',
'',
'END;'))
,p_attribute_05=>'PLSQL'
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(161824019335205593)
,p_process_sequence=>10
,p_process_point=>'AFTER_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_CARREGA_DADOS'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
' SELECT NOME,',
'        DATA_NASCIMENTO,',
'        CPF_MASCARA,',
'        EMAIL,',
'        CELULAR,',
'        CEP,',
'        LOGRADOURO,',
'        NUMERO,',
'        COMPLEMENTO,',
'        BAIRRO,',
'        CIDADE,',
'        UF,',
'        WHATSAPP',
'   INTO :P103_NOME,',
'        :P103_DATA_NASCIMENTO,',
'        :P103_CPF,',
'        :P103_EMAIL,',
'        :P103_CELULAR,',
'        :P103_CEP,',
'        :P103_ENDERECO,',
'        :P103_NUMERO,',
'        :P103_COMPLEMENTO,',
'        :P103_BAIRRO,',
'        :P103_CIDADE,',
'        :P103_UF,',
'        :P103_WHATSAPP',
'   FROM VW_BENEFICIARIO_PORTAL',
'  WHERE ID = :GLOBAL_ID_CLIENTE_BENEFICIARIO;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>42691586132163410
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(161825048541205604)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PKG_RMS_CLIENTE'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'',
' PKG_RMS_CLIENTE.PRC_RMS_CLI_BENEFICIARIO_ALTERACAO(P_ID                                  => :GLOBAL_ID_CLIENTE_BENEFICIARIO,',
'                                                    P_ID_CONTRATO_PLANO                   => :GLOBAL_ID_CONTRATO_PLANO,',
'												    P_ID_BENEFICIARIO_TIPO                => 1,',
'												    P_ID_CLIENTE                          => :GLOBAL_ID_CLIENTE,',
'												    P_NOME                                => :P103_NOME,',
'												    P_EMAIL  					          => :P103_EMAIL,',
'												    P_CPF 						          => :P103_CPF,',
'												    P_CPF_TITULAR 				          => NULL,',
'												    P_RG 						          => NULL,',
'												    P_COD_EXTERNO 			              => NULL,',
'												    P_CELULAR 					          => :P103_CELULAR,',
'												    P_TELEFONE_FIXO 			          => NULL,',
'												    P_TELEFONE_COMERCIAL 	              => NULL,',
'												    P_DATA_NASCIMENTO 		              => :P103_DATA_NASCIMENTO,',
'												    P_SEXO 						          => NULL,',
'												    P_ESTADO_CIVIL 				          => NULL,',
'												    P_NOME_MAE 					          => NULL,',
'												    P_CEP 						          => :P103_CEP,',
'												    P_LOGRADOURO 				          => :P103_ENDERECO,',
'												    P_COMPLEMENTO 				          => :P103_COMPLEMENTO,',
'												    P_NUMERO 					          => :P103_NUMERO,',
'												    P_BAIRRO 					          => :P103_BAIRRO,',
'												    P_CIDADE 					          => :P103_CIDADE,',
'												    P_IBGE_CIDADE 				          => NULL,',
'												    P_UF 						          => :P103_UF,',
'												    P_IBGE_UF 					          => NULL,',
'												    P_TIPO_PLANO 				          => 1,',
'												    P_STATUS 					          => 1,',
'												    P_ID_CLIENTE_CONTRATO                 => :GLOBAL_ID_CLIENTE_CONTRATO,',
'                                                    P_WHATSAPP                            => :P103_WHATSAPP,',
'												    P_DATA_ALTERACAO 				      => SYSDATE,',
'												    P_USUARIO_ALTERACAO			          => :GLOBAL_APP_USER,',
'                                                    P_CANAL_ALTERACAO                     => 1,',
'												    P0_MENSAGEM                           => :P103_MENSAGEM);',
'',
'                                                  --  raise_application_error(-20001, ''teste'' || :P103_MENSAGEM);',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(173785004952631773)
,p_internal_uid=>42692615338163421
);
wwv_flow_imp.component_end;
end;
/
