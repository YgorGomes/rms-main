prompt --application/pages/page_00090
begin
--   Manifest
--     PAGE: 00090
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
 p_id=>90
,p_name=>unistr('Or\00E7amento/Agendamento')
,p_alias=>'AGENDAMENTO1'
,p_page_mode=>'MODAL'
,p_step_title=>unistr('Or\00E7amento/Agendamento')
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function buscarcep(){',
'    ',
'    var cep  = document.getElementById(''P90_CEP_SUGERIDO'').value;',
'	var urlrecebida =  ''https://viacep.com.br/ws/''+cep+''/json/'';',
'	var xhttp       = new XMLHttpRequest();',
'    var lSpinner$ = apex.util.showSpinner();  ',
'			 ',
'    if (cep.length < 1) {',
'',
'        document.getElementById(''P90_UF_SUGERIDO'').focus();',
'        lSpinner$.remove();',
'    }',
'	else {',
'',
'		if 	((cep.length < 9)) {',
'            ',
'            msgCep();',
'					  ',
'			document.getElementById(''P90_CEP_SUGERIDO'').value = '''';',
'						   ',
'			document.getElementById(''P90_BAIRRO_SUGERIDO'').value = '''';',
'					  ',
'			document.getElementById(''P90_CIDADE_SUGERIDA'').value = '''';',
'					  ',
'			document.getElementById(''P90_UF_SUGERIDO'').value = '''';',
'						  ',
'			lSpinner$.remove(); ',
'		}',
'		',
'		else {',
'            ',
'            xhttp.open("GET", urlrecebida, true);',
'			xhttp.onreadystatechange = function(){',
unistr('                //Fun\00E7\00E3o a ser chamada quando a requisi\00E7\00E3o retornar do servidor'),
'				if (xhttp.readyState == 4 && xhttp.status == 200 ) {',
'                    //Verifica se o retorno do servidor deu certo',
'					var resposta = JSON.parse(xhttp.responseText) ;',
'',
'                    {',
'                        if ((typeof resposta.erro === ''undefined'')) {',
'',
'                            console.log(resposta);',
'',
'                            document.getElementById(''P90_BAIRRO_SUGERIDO'').value = resposta.bairro.toUpperCase();',
'							document.getElementById(''P90_BAIRRO_SUGERIDO_CONTAINER'').className += '' is-active'';',
'',
'                            document.getElementById(''P90_CIDADE_SUGERIDA'').value = resposta.localidade.toUpperCase();',
'                            document.getElementById(''P90_UF_SUGERIDO'').value = resposta.uf;',
'							document.getElementById(''P90_UF_SUGERIDO_CONTAINER'').className += '' is-active'';',
'',
'                            lSpinner$.remove(); ',
'						}',
'',
'                        else {',
'',
'                            msgCep();',
'',
'                            document.getElementById(''P90_BAIRRO_SUGERIDO'').value = null;',
'                            document.getElementById(''P90_CIDADE_SUGERIDA'').value = null;',
'                            document.getElementById(''P90_UF_SUGERIDO'').value = null;',
'                        ',
'                        }',
'					}',
'				}',
'		    }',
'		xhttp.send();',
'        lSpinner$.remove(); ',
'	    }',
'	}',
'}'))
,p_step_template=>wwv_flow_imp.id(251255879017003865)
,p_page_template_options=>'#DEFAULT#'
,p_dialog_height=>'800'
,p_protection_level=>'C'
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(140674050910140593)
,p_plug_name=>unistr('Aprovar Or\00E7amento')
,p_region_template_options=>'#DEFAULT#:t-Region--noBorder:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>110
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_item_display_point=>'BELOW'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('<h1 align="center"> Or\00E7amento Aceito! </h1>'),
unistr('<h2>Instru\00E7\00F5es </h2>'),
'<ul>',
unistr('<li>Em at\00E9 48 horas, voc\00EA receber\00E1 as informa\00E7\00F5es de data e hor\00E1rio do seu agendamento.</li>'),
'</ul>',
'<br>'))
,p_plug_display_condition_type=>'EXPRESSION'
,p_plug_display_when_condition=>':P90_STATUS = ''OK'' AND :P90_TIPO_SOLICITACAO IN (41,42)'
,p_plug_display_when_cond2=>'PLSQL'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(233673197352867936)
,p_plug_name=>'Recusar'
,p_region_template_options=>'#DEFAULT#:t-Region--stacked:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>90
,p_include_in_reg_disp_sel_yn=>'Y'
,p_location=>null
,p_plug_display_condition_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_plug_display_when_condition=>'P90_MOVIMENTO'
,p_plug_display_when_cond2=>'R'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(233675035504867955)
,p_plug_name=>'Aprovar Agendamento'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader js-removeLandmark:t-Region--noBorder:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>100
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_item_display_point=>'BELOW'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<h1 align="center"> Agendamento confirmado! </h1>',
unistr('<h2>Instru\00E7\00F5es </h2>'),
'<ul>',
unistr('<li>Fa\00E7a o download da guia do agendamento pelo bot\00E3o abaixo</li>'),
unistr('<li>Chegue no hor\00E1rio com anteced\00EAncia</li>'),
unistr('<li>O pagamento ser\00E1 realizado no local e data agendados, conforme as condi\00E7\00F5es de pagamento do credenciado</li>'),
unistr('<li>Leve um documento de identifica\00E7\00E3o e outros documentos importantes para o atendimento</li>'),
unistr('<li>Caso aconte\00E7a algum imprevisto, entre em contato com nossa central com 24 horas de anteced\00EAncia para realizarmos o cancelamento do agendamento</li>'),
'</ul>',
'<br>'))
,p_plug_display_condition_type=>'EXPRESSION'
,p_plug_display_when_condition=>':P90_STATUS = ''OK'' AND :P90_TIPO_SOLICITACAO NOT IN (41,42)'
,p_plug_display_when_cond2=>'PLSQL'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(246968691790925517)
,p_plug_name=>'IMPRESSAO PADRAO'
,p_parent_plug_id=>wwv_flow_imp.id(233675035504867955)
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'BELOW'
,p_location=>null
,p_plug_display_condition_type=>'NOT_EXISTS'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1',
'  FROM DUAL',
' WHERE PKG_RMS_COPART.FNC_REDE_CREDENCIADA(:GLOBAL_ID_CONTRATO_PLANO) = 2'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(246968766680925518)
,p_plug_name=>'IMPRESSAO COPART'
,p_parent_plug_id=>wwv_flow_imp.id(233675035504867955)
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'BELOW'
,p_location=>null
,p_plug_display_condition_type=>'EXISTS'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1',
'  FROM DUAL',
' WHERE PKG_RMS_COPART.FNC_REDE_CREDENCIADA(:GLOBAL_ID_CONTRATO_PLANO) = 2'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(184932998047554345)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(246968691790925517)
,p_button_name=>'IMPRIMIR'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--iconRight:t-Button--stretch:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Download guia'
,p_warn_on_unsaved_changes=>null
,p_icon_css_classes=>'fa-print'
,p_grid_new_row=>'N'
,p_grid_column_span=>6
,p_grid_column=>4
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(246968879447925519)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(246968766680925518)
,p_button_name=>'IMPRIMIR_COPART'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--iconRight:t-Button--stretch:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Download guia'
,p_warn_on_unsaved_changes=>null
,p_icon_css_classes=>'fa-print'
,p_grid_new_row=>'N'
,p_grid_column_span=>6
,p_grid_column=>4
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(207366814840744733)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(233673197352867936)
,p_button_name=>'BTN_VOLTAR'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--simple:t-Button--iconLeft:t-Button--hoverIconPush:t-Button--padTop'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Voltar'
,p_button_position=>'BOTTOM'
,p_button_alignment=>'LEFT'
,p_button_execute_validations=>'N'
,p_icon_css_classes=>'fa-arrow-left'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(184931509714554343)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(233673197352867936)
,p_button_name=>'BTN_CONFIRMAR'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--iconLeft:t-Button--hoverIconPush:t-Button--padTop'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Confirmar'
,p_button_position=>'BOTTOM'
,p_button_alignment=>'RIGHT'
,p_icon_css_classes=>'fa-check'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(184937677070554350)
,p_branch_name=>'BTN_CONFIRMAR'
,p_branch_action=>'f?p=&APP_ID.:3:&SESSION.::&DEBUG.:3::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(184931509714554343)
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(134327644600967385)
,p_branch_name=>'BTN_VOLTAR'
,p_branch_action=>'f?p=&APP_ID.:10:&SESSION.::&DEBUG.:10:P10_ID_PROTOCOLO:&P90_ID_PROTOCOLO.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(207366814840744733)
,p_branch_sequence=>30
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(133132308540368093)
,p_branch_name=>'BTN_ACAO_DINAMICA'
,p_branch_action=>'f?p=&APP_ID.:10:&SESSION.::&DEBUG.:10:P10_ID_PROTOCOLO:&P90_ID_PROTOCOLO.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>40
,p_branch_condition_type=>'REQUEST_IN_CONDITION'
,p_branch_condition=>'VOLTAR'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(140674177975140594)
,p_name=>'P90_TIPO_SOLICITACAO'
,p_item_sequence=>180
,p_item_plug_id=>wwv_flow_imp.id(448419884746949256)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(184931911353554344)
,p_name=>'P90_MOTIVO_REJEICAO'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(233673197352867936)
,p_use_cache_before_default=>'NO'
,p_prompt=>unistr('Motivo Rejei\00E7\00E3o')
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select NOME_REJEICAO_MOTIVO, ID_REJEICAO_MOTIVO',
'  from crm_rejeicao_motivo',
' where tipo_rejeicao = ''PRESTADOR''',
' --  and ID_REJEICAO_MOTIVO != 1',
'ORDER BY 2'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'--Selecione--'
,p_cHeight=>1
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(184932243430554344)
,p_name=>'P90_DESCRICAO'
,p_is_required=>true
,p_item_sequence=>170
,p_item_plug_id=>wwv_flow_imp.id(233673197352867936)
,p_use_cache_before_default=>'NO'
,p_prompt=>unistr('Explique aqui com suas palavras, o porque da rejei\00E7\00E3o:')
,p_placeholder=>'- Digite aqui -'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cHeight=>5
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'N',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(184933335006554346)
,p_name=>'P90_MOVIMENTO'
,p_item_sequence=>30
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(184933739687554346)
,p_name=>'P90_ID_PROTOCOLO'
,p_item_sequence=>40
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(184934224764554346)
,p_name=>'P90_STATUS'
,p_item_sequence=>50
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(184934556755554347)
,p_name=>'P90_ID_TRANSACAO_PRESTADOR'
,p_item_sequence=>60
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(184935013830554347)
,p_name=>'P90_ID_PRESTADOR'
,p_item_sequence=>70
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(202375961967684631)
,p_name=>'P90_ID_VALOR_SUGERIDO'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(233673197352867936)
,p_prompt=>unistr('Valor Aceit\00E1vel')
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ID_VALOR_SUGERIDO',
'  FROM CRM_PRESTADOR_REJEICAO ',
' WHERE ID_PRESTADOR_REJEICAO = :P91_ID_PRESTADOR_REJEICAO;'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_CHECKBOX'
,p_lov=>'STATIC(,):R$120,00 - R$300,001R$300,00 - R$500,002'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--large'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '2')).to_clob
,p_multi_value_type=>'SEPARATED'
,p_multi_value_separator=>':'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(202376243470686654)
,p_name=>'P90_CEP_SUGERIDO'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(233673197352867936)
,p_prompt=>'CEP'
,p_placeholder=>'00000-000'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT CEP_SUGERIDO',
'  FROM CRM_PRESTADOR_REJEICAO ',
' WHERE ID_PRESTADOR_REJEICAO = :P91_ID_PRESTADOR_REJEICAO;'))
,p_source_type=>'QUERY'
,p_display_as=>'PLUGIN_APEX MASK PLUGIN'
,p_cSize=>9
,p_cHeight=>1
,p_tag_attributes=>'onBlur="buscarcep()";'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'attribute_01', '99999-999',
  'attribute_02', 'N',
  'attribute_03', 'N',
  'attribute_04', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(202376589987688415)
,p_name=>'P90_UF_SUGERIDO'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(233673197352867936)
,p_prompt=>'Estado'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT UF_SUGERIDO',
'  FROM CRM_PRESTADOR_REJEICAO ',
' WHERE ID_PRESTADOR_REJEICAO = :P91_ID_PRESTADOR_REJEICAO;'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select DISTINCT(SIGLA_UF) DISPLAY, SIGLA_UF R',
'  from RMS_IBGE_UF',
'  ORDER BY 1'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Selecione -'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'case_sensitive', 'N',
  'display_as', 'POPUP',
  'fetch_on_search', 'Y',
  'initial_fetch', 'FIRST_ROWSET',
  'manual_entry', 'N',
  'match_type', 'CONTAINS',
  'min_chars', '0')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(202376878475690926)
,p_name=>'P90_CIDADE_SUGERIDA'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(233673197352867936)
,p_prompt=>'Cidade'
,p_placeholder=>'- Digite aqui -'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT CIDADE_SUGERIDA',
'  FROM CRM_PRESTADOR_REJEICAO ',
' WHERE ID_PRESTADOR_REJEICAO = :P91_ID_PRESTADOR_REJEICAO;'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'  select DISTINCT(UPPER(NOME_CIDADE)) DISPLAY, ',
'         NOME_CIDADE ',
'    from RMS_IBGE_UF',
'   ORDER BY 1'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Selecione -'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'case_sensitive', 'N',
  'display_as', 'POPUP',
  'fetch_on_search', 'Y',
  'initial_fetch', 'FIRST_ROWSET',
  'manual_entry', 'N',
  'match_type', 'CONTAINS',
  'min_chars', '0')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(202377174009692522)
,p_name=>'P90_BAIRRO_SUGERIDO'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(233673197352867936)
,p_prompt=>'Bairro'
,p_placeholder=>'- Digite aqui -'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT BAIRRO_SUGERIDO',
'  FROM CRM_PRESTADOR_REJEICAO ',
' WHERE ID_PRESTADOR_REJEICAO = :P91_ID_PRESTADOR_REJEICAO;'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>100
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(202377436587694273)
,p_name=>'P90_DATA_SUGERIDA'
,p_item_sequence=>140
,p_item_plug_id=>wwv_flow_imp.id(233673197352867936)
,p_prompt=>'Data'
,p_format_mask=>'DD/MM/YYYY HH24:MI:SS'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT to_char(DATA_SUGERIDA,''DD/MM/YYYY HH24:MI:SS'')',
'  FROM CRM_PRESTADOR_REJEICAO ',
' WHERE ID_PRESTADOR_REJEICAO = :P91_ID_PRESTADOR_REJEICAO;'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DATE_PICKER'
,p_cSize=>30
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'min_date', '&P91_MIN_DATE.',
  'navigation_list_for', 'NONE',
  'show', 'button',
  'show_other_months', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(202377820928695937)
,p_name=>'P90_MIN_DATE'
,p_item_sequence=>150
,p_item_plug_id=>wwv_flow_imp.id(233673197352867936)
,p_source=>'TO_CHAR(SYSDATE,''DD/MM/YYYY HH24:MI:SS'')'
,p_source_type=>'EXPRESSION'
,p_source_language=>'PLSQL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(202378091708697404)
,p_name=>'P90_PRESTADOR_SUGERIDO'
,p_item_sequence=>160
,p_item_plug_id=>wwv_flow_imp.id(233673197352867936)
,p_prompt=>unistr('Indica\00E7\00E3o Cl\00EDnica')
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT PRESTADOR_SUGERIDO',
'  FROM CRM_PRESTADOR_REJEICAO ',
' WHERE ID_PRESTADOR_REJEICAO = :P91_ID_PRESTADOR_REJEICAO;'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(204220063390136430)
,p_validation_name=>'VLD_CAMPOS_REJEICAO'
,p_validation_sequence=>10
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'  IF :P90_MOTIVO_REJEICAO = 1 AND :P90_PRESTADOR_SUGERIDO IS NULL THEN',
unistr('    RETURN ''O campo Indica\00E7\00E3o Cl\00EDnica deve ter algum valor'';'),
'  ELSIF :P90_MOTIVO_REJEICAO = 2 AND :P90_ID_VALOR_SUGERIDO IS NULL THEN',
unistr('    RETURN ''O campo Valor Aceit\00E1vel deve ter algum valor'';'),
'  ELSIF :P90_MOTIVO_REJEICAO = 3 AND :P90_CEP_SUGERIDO IS NULL THEN',
'    RETURN ''O campo CEP deve ter algum valor'';',
'   ELSIF :P90_MOTIVO_REJEICAO = 7 AND :P90_DATA_SUGERIDA IS NULL THEN',
'    RETURN ''O campo Data deve ter algum valor'';',
'  END IF;',
'END;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_ERR_TEXT'
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(184936169344554348)
,p_name=>'AD_IMPRESSAO'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(184932998047554345)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(184937184849554350)
,p_event_id=>wwv_flow_imp.id(184936169344554348)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'window.open(''/ords/rmsown/rmsUtil/download?PID=''+&P90_ID_PROTOCOLO.+''&PTIPO=IMPRESSAOGUIA'', ''_blank'');'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(184936675874554349)
,p_event_id=>wwv_flow_imp.id(184936169344554348)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attribute_01=>'VOLTAR'
,p_attribute_02=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(246969028377925520)
,p_name=>'AD_IMPRESSAO_COPART'
,p_event_sequence=>20
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(246968879447925519)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(246969066858925521)
,p_event_id=>wwv_flow_imp.id(246969028377925520)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'window.open(''/ords/rmsown/copart/guia?ID_PROTOCOLO=&P90_ID_PROTOCOLO.'', ''_blank'');'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(246969164812925522)
,p_event_id=>wwv_flow_imp.id(246969028377925520)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attribute_01=>'VOLTAR'
,p_attribute_02=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(202379034412706856)
,p_name=>'AD_MOSTRA_SUB_VALOR'
,p_event_sequence=>40
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P90_MOTIVO_REJEICAO'
,p_condition_element=>'P90_MOTIVO_REJEICAO'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'2'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(202379446077706857)
,p_event_id=>wwv_flow_imp.id(202379034412706856)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P90_ID_VALOR_SUGERIDO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(202380524405706857)
,p_event_id=>wwv_flow_imp.id(202379034412706856)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_CLEAR'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P90_ID_VALOR_SUGERIDO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(202379969180706857)
,p_event_id=>wwv_flow_imp.id(202379034412706856)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P90_ID_VALOR_SUGERIDO'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(202380840017708741)
,p_name=>'AD_MOSTRA_SUB_CEP'
,p_event_sequence=>50
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P90_MOTIVO_REJEICAO'
,p_condition_element=>'P90_MOTIVO_REJEICAO'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'3'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(202381831303708744)
,p_event_id=>wwv_flow_imp.id(202380840017708741)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P90_CEP_SUGERIDO,P90_UF_SUGERIDO,P90_CIDADE_SUGERIDA,P90_BAIRRO_SUGERIDO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(202382240812708745)
,p_event_id=>wwv_flow_imp.id(202380840017708741)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_CLEAR'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P90_CEP_SUGERIDO,P90_UF_SUGERIDO,P90_CIDADE_SUGERIDA,P90_BAIRRO_SUGERIDO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(202381269142708744)
,p_event_id=>wwv_flow_imp.id(202380840017708741)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P90_CEP_SUGERIDO,P90_UF_SUGERIDO,P90_CIDADE_SUGERIDA,P90_BAIRRO_SUGERIDO'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(202382713344710253)
,p_name=>'AD_MOSTRA_SUB_DATA'
,p_event_sequence=>60
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P90_MOTIVO_REJEICAO'
,p_condition_element=>'P90_MOTIVO_REJEICAO'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'7'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(202384071643710254)
,p_event_id=>wwv_flow_imp.id(202382713344710253)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P90_DATA_SUGERIDA'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(202384533364710254)
,p_event_id=>wwv_flow_imp.id(202382713344710253)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_CLEAR'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P90_DATA_SUGERIDA'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(202385064360710255)
,p_event_id=>wwv_flow_imp.id(202382713344710253)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P90_DATA_SUGERIDA'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(202385476372711908)
,p_name=>'AD_MOSTRA_SUB_INDICACAO'
,p_event_sequence=>70
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P90_MOTIVO_REJEICAO'
,p_condition_element=>'P90_MOTIVO_REJEICAO'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'1'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(202385854463711908)
,p_event_id=>wwv_flow_imp.id(202385476372711908)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P90_PRESTADOR_SUGERIDO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(202386897628711909)
,p_event_id=>wwv_flow_imp.id(202385476372711908)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_CLEAR'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P90_PRESTADOR_SUGERIDO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(202386405155711909)
,p_event_id=>wwv_flow_imp.id(202385476372711908)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P90_PRESTADOR_SUGERIDO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(184935743213554348)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_REJEITAR'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE ',
' V_COUNT NUMBER;',
' V_QTD_REJEICOES NUMBER;',
' V_ID_PROTOCOLO_TRANSACAO NUMBER;',
'BEGIN',
'  --',
'    PKG_RMS_COMUNICACAO.PRC_REJEITA_AGENDAMENTO (P_ID_PRESTADOR_ESPECIALIDADE => :P90_ID_PRESTADOR,',
'                                                 P_ID_MOTIVO_REJEICAO         => :P90_MOTIVO_REJEICAO,',
'                                                 P_ID_PROTOCOLO               => :P90_ID_PROTOCOLO,',
'                                                 P_ID_BENEFICIARIO            => :GLOBAL_ID_CLIENTE_BENEFICIARIO,',
'                                                 P_DESCRICAO                  => :P90_DESCRICAO,',
'                                                 P_ID_TRANSACAO_PRESTADOR     => :P90_ID_TRANSACAO_PRESTADOR,',
'                                                 P_ID_VALOR_SUGERIDO          => :P90_ID_VALOR_SUGERIDO,',
'                                                 P_CEP_SUGERIDO               => :P90_CEP_SUGERIDO,',
'                                                 P_UF_SUGERIDO                => :P90_UF_SUGERIDO,',
'                                                 P_BAIRRO_SUGERIDO            => :P90_BAIRRO_SUGERIDO,',
'                                                 P_CIDADE_SUGERIDA            => :P90_CIDADE_SUGERIDA,',
'                                                 P_DATA_SUGERIDA              => :P90_DATA_SUGERIDA,',
'                                                 P_PRESTADOR_SUGERIDO         => :P90_PRESTADOR_SUGERIDO);',
'  --',
'   SELECT COUNT (*)',
'     INTO V_COUNT',
'     FROM VW_CRM_PRESTADOR          PRES,',
'          CRM_TRANSACAO_PRESTADORES TRPR,',
'          CRM_PROTOCOLO_TRANSACAO   PRTR',
'    WHERE PRTR.ID_PROTOCOLO_TRANSACAO = TRPR.ID_PROTOCOLO_TRANSACAO',
'      AND TRPR.ID_PRESTADOR_ESPECIALIDADE = PRES.ID_PRESTADOR_ESPECIALIDADE',
'      AND PRTR.ID_PROTOCOLO = :P90_ID_PROTOCOLO',
'      AND ELEITO IS NULL;',
'',
'  SELECT FNC_QTD_AGENDAMENTOS_REJEITADOS(:P90_ID_PROTOCOLO)',
'    INTO V_QTD_REJEICOES',
'    FROM DUAL;',
'  --',
'   IF V_COUNT = 0',
'    THEN',
'      IF V_QTD_REJEICOES <= 2 THEN ',
unistr('        APEX_APPLICATION.G_PRINT_SUCCESS_MESSAGE := ''Sua solicita\00E7\00E3o de nova busca foi registrada. Em at\00E9 dois dias \00FAteis, voc\00EA receber\00E1 as informa\00E7\00F5es do agendamento no seu WhatsApp para confirma\00E7\00E3o atrav\00E9s do Aplicativo ou Portal do Benefici\00E1rio.'';'),
'      ELSIF V_QTD_REJEICOES > 2 THEN',
unistr('        APEX_APPLICATION.G_PRINT_SUCCESS_MESSAGE := ''Devido a terceira rejei\00E7\00E3o, por gentileza abrir uma nova solicita\00E7\00E3o de agendamento.'';'),
'',
'        PKG_CRM_PROTOCOLO.PRC_CRIA_TRANSACAO_V2(P_ID_TIPO_SOLICITACAO           => 19,',
'                                                P_ID_PROTOCOLO                  => :P90_ID_PROTOCOLO,',
unistr('                                                P_COMENTARIO_INTERNO            => ''Devido a terceira rejei\00E7\00E3o, por gentileza abrir uma nova solicita\00E7\00E3o de agendamento.'', '),
'                                                P_ID_CRM_STATUS                 => 2,',
'                                                PO_ID_PROTOCOLO_TRANSACAO       => V_ID_PROTOCOLO_TRANSACAO);',
'        ',
'        PKG_CRM_PROTOCOLO.PRC_FINALIZA_PROTOCOLO ( :P90_ID_PROTOCOLO',
'                                                  ,:GLOBAL_NOME_USUARIO);',
'      END IF;  ',
'',
unistr('     -- APEX_APPLICATION.G_PRINT_SUCCESS_MESSAGE := ''Ser\00E1 solicitada uma nova busca de rede. Em at\00E9 48 horas voc\00EA receber\00E1 o nosso retorno.'';'),
'    ELSE',
'      APEX_APPLICATION.G_PRINT_SUCCESS_MESSAGE := ''Rejeitado com sucesso!'';',
'   END IF;    ',
'',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(184931509714554343)
,p_internal_uid=>65803310010512165
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(140674268584140595)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'set_tipo_solicitacao'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ID_TIPO_SOLICITACAO',
'INTO :P90_TIPO_SOLICITACAO',
'FROM CRM_PROTOCOLO',
'WHERE ID_PROTOCOLO = :P90_ID_PROTOCOLO;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>21541835381098412
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(184935412063554348)
,p_process_sequence=>20
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_APROVA_AGENDAMENTO'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'',
'VSTATUS  NUMBER;',
'VRETORNO VARCHAR2(4000);',
'',
'BEGIN',
' IF :P90_STATUS IS NULL THEN',
'    IF :P90_TIPO_SOLICITACAO IN (41, 42) THEN',
'        PKG_RMS_COMUNICACAO.PRC_CONCLUIR_ORCAMENTO_ACEITO(:P90_ID_PROTOCOLO',
'                                                        , :APP_USER',
'                                                        , :P90_ID_TRANSACAO_PRESTADOR);',
'        :P90_STATUS := ''OK'';      ',
'    ELSE',
'        PKG_RMS_COMUNICACAO.PRC_CONFIRMA_AGENDAMENTO(P_ID_BENEFICIARIO           => :GLOBAL_ID_CLIENTE_BENEFICIARIO,',
'                                                     P_ID_PROTOCOLO              => :P90_ID_PROTOCOLO,',
'                                                     P_ID_TRANSACAO_PRESTADORES  => :P90_ID_TRANSACAO_PRESTADOR,',
'                                                     P_APP_USER                  => :APP_USER,',
'                                                     PO_STATUS                   => VSTATUS,',
'                                                     PO_RETORNO                  => VRETORNO);',
'',
'        IF VSTATUS != 1 THEN',
'         :P90_STATUS := ''ERRO'';',
'        ELSE',
'         :P90_STATUS := ''OK'';',
'        END IF;',
'    END IF;',
' END IF;',
'',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_process_when=>'P90_MOVIMENTO'
,p_process_when_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_process_when2=>'A'
,p_internal_uid=>65802978860512165
);
wwv_flow_imp.component_end;
end;
/
