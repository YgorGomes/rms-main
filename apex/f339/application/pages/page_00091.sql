prompt --application/pages/page_00091
begin
--   Manifest
--     PAGE: 00091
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
 p_id=>91
,p_name=>'CRM-FORMULARIO REJEICAO PRESTADOR'
,p_alias=>'CRM-FORMULARIO-REJEICAO-PRESTADOR'
,p_page_mode=>'MODAL'
,p_step_title=>'CRM-FORMULARIO REJEICAO PRESTADOR'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function buscarcep(){',
'    ',
'    var cep  = document.getElementById(''P33_CEP_SUGERIDOCEP'').value;',
'	var urlrecebida =  ''https://viacep.com.br/ws/''+cep+''/json/'';',
'	var xhttp       = new XMLHttpRequest();',
'    var lSpinner$ = apex.util.showSpinner();  ',
'			 ',
'    if (cep.length < 1) {',
'',
'        document.getElementById(''P33_UF_SUGERIDO_UF'').focus();',
'        lSpinner$.remove();',
'    }',
'	else {',
'',
'		if 	((cep.length < 9)) {',
'            ',
'            msgCep();',
'					  ',
'			document.getElementById(''P33_CEP_SUGERIDO'').value = '''';',
'						   ',
'			document.getElementById(''P33_BAIRRO_SUGERIDO'').value = '''';',
'					  ',
'			document.getElementById(''P33_CIDADE_SUGERIDAE'').value = '''';',
'					  ',
'			document.getElementById(''P33_UF_SUGERIDOUF'').value = '''';',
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
'                            document.getElementById(''P33_BAIRRO_SUGERIDOIRRO'').value = resposta.bairro.toUpperCase();',
'							document.getElementById(''P33_BAIRRO_CONTAINER'').className += '' is-active'';',
'',
'                            document.getElementById(''P33_CIDADE_SUGERIDAADE'').value = resposta.localidade.toUpperCase();',
'                            document.getElementById(''P33_UF_SUGERIDOF'').value = resposta.uf;',
'							document.getElementById(''P33_UF_SOLICITADO_CONTAINER'').className += '' is-active'';',
'',
'                            lSpinner$.remove(); ',
'						}',
'',
'                        else {',
'',
'                            msgCep();',
'',
'                            document.getElementById(''P33_BAIRRO_SUGERIDOIRRO'').value = null;',
'                            document.getElementById(''P33_CIDADE_SUGERIDACIDADE'').value = null;',
'                            document.getElementById(''P33_UF_SUGERIDOUF'').value = null;',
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
,p_step_template=>wwv_flow_imp.id(401043125721715713)
,p_page_template_options=>'#DEFAULT#'
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(261486571287537268)
,p_plug_name=>unistr('Motivo Rejei\00E7\00E3o')
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--removeHeader:t-Region--noBorder:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(202351419759679674)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(261486571287537268)
,p_button_name=>'CANCEL'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(401137767114715783)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Voltar'
,p_button_position=>'CLOSE'
,p_button_alignment=>'RIGHT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(202351779863679679)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(261486571287537268)
,p_button_name=>'CREATE'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_is_hot=>'Y'
,p_button_image_alt=>unistr('Gravar Motivo da Rejei\00E7\00E3o')
,p_button_position=>'CREATE'
,p_button_alignment=>'RIGHT'
,p_button_redirect_url=>'javascript:saveButtonMessage(''CREATE'',''Deseja, realmente, rejeitar esse Prestador?'')'
,p_button_condition=>':P91_ID_PRESTADOR_REJEICAO is null and  :P91_ID_TIPO_PROTOCOLO_ABERTO = 1'
,p_button_condition2=>'PLSQL'
,p_button_condition_type=>'EXPRESSION'
,p_icon_css_classes=>'fa-save'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(202352213749679684)
,p_name=>'P91_ID_PRESTADOR_REJEICAO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(261486571287537268)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(202352627336679686)
,p_name=>'P91_ID_TIPO_PROTOCOLO_ABERTO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(261486571287537268)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(202352949619679686)
,p_name=>'P91_ID_PRESTADOR_ESPECIALIDADE'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(261486571287537268)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(202353349223679687)
,p_name=>'P91_ID_BENEFICIARIO'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(261486571287537268)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(202353800042679687)
,p_name=>'P91_ID_TRANSACAO_PRESTADOR'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(261486571287537268)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(202354195532679687)
,p_name=>'P91_ID_PROTOCOLO'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(261486571287537268)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(202354571827679688)
,p_name=>'P91_DSP_NOME_PRESTADOR'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(261486571287537268)
,p_use_cache_before_default=>'NO'
,p_prompt=>'Prestador'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select  PRES.RAZAO_SOCIAL',
' FROM VW_CRM_PRESTADOR          PRES,',
'       CRM_TRANSACAO_PRESTADORES TRPR',
'where TRPR.ID_PRESTADOR_ESPECIALIDADE =  PRES.ID_PRESTADOR_ESPECIALIDADE',
'and trpr.ID_TRANSACAO_PRESTADORES = :P91_ID_TRANSACAO_PRESTADOR'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_read_only_when_type=>'ALWAYS'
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
 p_id=>wwv_flow_imp.id(202355004043679688)
,p_name=>'P91_ID_MOTIVO_REJEICAO'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(261486571287537268)
,p_use_cache_before_default=>'NO'
,p_prompt=>'Motivo'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ID_MOTIVO_REJEICAO ',
'                               FROM CRM_PRESTADOR_REJEICAO ',
'                    WHERE ID_PRESTADOR_REJEICAO = :P91_ID_PRESTADOR_REJEICAO;'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select NOME_REJEICAO_MOTIVO, ID_REJEICAO_MOTIVO',
'  from crm_rejeicao_motivo',
' where tipo_rejeicao = ''PRESTADOR''',
' --  and ID_REJEICAO_MOTIVO != 1',
'ORDER BY 2'))
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(202355369610679690)
,p_name=>'P91_ID_VALOR_SUGERIDO'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(261486571287537268)
,p_prompt=>unistr('Valor Aceit\00E1vel')
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ID_VALOR_SUGERIDO',
'  FROM CRM_PRESTADOR_REJEICAO ',
' WHERE ID_PRESTADOR_REJEICAO = :P91_ID_PRESTADOR_REJEICAO;'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_CHECKBOX'
,p_lov=>'STATIC(,):R$120,00 - R$3001R$300,00 - R$500,002'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '2')).to_clob
,p_multi_value_type=>'SEPARATED'
,p_multi_value_separator=>':'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(202355757083679690)
,p_name=>'P91_CEP_SUGERIDO'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(261486571287537268)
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
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'attribute_01', '99999-999',
  'attribute_02', 'N',
  'attribute_03', 'N',
  'attribute_04', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(202356210721679690)
,p_name=>'P91_UF_SUGERIDO'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(261486571287537268)
,p_prompt=>'UF'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT UF_SUGERIDO',
'  FROM CRM_PRESTADOR_REJEICAO ',
' WHERE ID_PRESTADOR_REJEICAO = :P91_ID_PRESTADOR_REJEICAO;'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select DISTINCT(SIGLA_UF) DISPLAY, SIGLA_UF R',
'  from RMS_IBGE_UF',
'  ORDER BY 1'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Selecione -'
,p_cHeight=>1
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(202356590860679690)
,p_name=>'P91_CIDADE_SUGERIDA'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(261486571287537268)
,p_prompt=>'Cidade Sugerida'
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
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'case_sensitive', 'N',
  'display_as', 'POPUP',
  'fetch_on_search', 'N',
  'initial_fetch', 'FIRST_ROWSET',
  'manual_entry', 'N',
  'match_type', 'CONTAINS',
  'min_chars', '0')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(202357019059679691)
,p_name=>'P91_BAIRRO_SUGERIDO'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(261486571287537268)
,p_prompt=>'Bairro'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT BAIRRO_SUGERIDO',
'  FROM CRM_PRESTADOR_REJEICAO ',
' WHERE ID_PRESTADOR_REJEICAO = :P91_ID_PRESTADOR_REJEICAO;'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>100
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(202357374246679691)
,p_name=>'P91_DATA_SUGERIDA'
,p_item_sequence=>140
,p_item_plug_id=>wwv_flow_imp.id(261486571287537268)
,p_prompt=>'Data'
,p_format_mask=>'DD/MM/YYYY HH24:MI:SS'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT to_char(DATA_SUGERIDA,''DD/MM/YYYY HH24:MI:SS'')',
'  FROM CRM_PRESTADOR_REJEICAO ',
' WHERE ID_PRESTADOR_REJEICAO = :P91_ID_PRESTADOR_REJEICAO;'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DATE_PICKER'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'min_date', '&P91_MIN_DATE.',
  'navigation_list_for', 'NONE',
  'show', 'button',
  'show_other_months', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(202357795589679691)
,p_name=>'P91_MIN_DATE'
,p_item_sequence=>150
,p_item_plug_id=>wwv_flow_imp.id(261486571287537268)
,p_source=>'TO_CHAR(SYSDATE,''DD/MM/YYYY HH24:MI:SS'')'
,p_source_type=>'EXPRESSION'
,p_source_language=>'PLSQL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(202358220796679692)
,p_name=>'P91_PRESTADOR_SUGERIDO'
,p_item_sequence=>160
,p_item_plug_id=>wwv_flow_imp.id(261486571287537268)
,p_prompt=>unistr('Indica\00E7\00E3o Cl\00EDnica')
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT PRESTADOR_SUGERIDO',
'  FROM CRM_PRESTADOR_REJEICAO ',
' WHERE ID_PRESTADOR_REJEICAO = :P91_ID_PRESTADOR_REJEICAO;'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(202358626570679692)
,p_name=>'P91_DESCRICAO'
,p_item_sequence=>170
,p_item_plug_id=>wwv_flow_imp.id(261486571287537268)
,p_prompt=>unistr('Descri\00E7\00E3o')
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'                                    DESCRICAO_REJEICAO',
'                    FROM CRM_PRESTADOR_REJEICAO ',
'                    WHERE ID_PRESTADOR_REJEICAO = :P91_ID_PRESTADOR_REJEICAO;'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cHeight=>5
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(202358953115679692)
,p_name=>'P91_ELEITO'
,p_item_sequence=>180
,p_item_plug_id=>wwv_flow_imp.id(261486571287537268)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(202359484264679730)
,p_validation_name=>'VLD_P91_ID_MOTIVO_REJEICAO'
,p_validation_sequence=>10
,p_validation=>'P91_ID_MOTIVO_REJEICAO'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Campo Obrigat\00F3rio')
,p_validation_condition=>'CREATE'
,p_validation_condition_type=>'REQUEST_EQUALS_CONDITION'
,p_associated_item=>wwv_flow_imp.id(202355004043679688)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(202362800990679738)
,p_name=>'AD_MOSTRA_SUB_VALOR'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P91_ID_MOTIVO_REJEICAO'
,p_condition_element=>'P91_ID_MOTIVO_REJEICAO'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'2'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(202363321975679738)
,p_event_id=>wwv_flow_imp.id(202362800990679738)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P91_ID_VALOR_SUGERIDO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(202364326041679739)
,p_event_id=>wwv_flow_imp.id(202362800990679738)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_CLEAR'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P91_ID_VALOR_SUGERIDO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(202363785358679739)
,p_event_id=>wwv_flow_imp.id(202362800990679738)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P91_ID_VALOR_SUGERIDO'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(202360897797679734)
,p_name=>'AD_MOSTRA_SUB_CEP'
,p_event_sequence=>20
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P91_ID_MOTIVO_REJEICAO'
,p_condition_element=>'P91_ID_MOTIVO_REJEICAO'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'3'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(202361924136679737)
,p_event_id=>wwv_flow_imp.id(202360897797679734)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P91_CEP_SUGERIDO,P91_UF_SUGERIDO,P91_CIDADE_SUGERIDA,P91_BAIRRO_SUGERIDO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(202362369256679738)
,p_event_id=>wwv_flow_imp.id(202360897797679734)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_CLEAR'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P91_CEP_SUGERIDO,P91_UF_SUGERIDO,P91_CIDADE_SUGERIDA,P91_BAIRRO_SUGERIDO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(202361342475679736)
,p_event_id=>wwv_flow_imp.id(202360897797679734)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P91_CEP_SUGERIDO,P91_UF_SUGERIDO,P91_CIDADE_SUGERIDA,P91_BAIRRO_SUGERIDO'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(202366538875679740)
,p_name=>'AD_MOSTRA_SUB_DATA'
,p_event_sequence=>30
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P91_ID_MOTIVO_REJEICAO'
,p_condition_element=>'P91_ID_MOTIVO_REJEICAO'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'7'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(202367062212679741)
,p_event_id=>wwv_flow_imp.id(202366538875679740)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P91_NOVA_DATA'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(202367544432679741)
,p_event_id=>wwv_flow_imp.id(202366538875679740)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P91_NOVA_DATA'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(202368042526679741)
,p_event_id=>wwv_flow_imp.id(202366538875679740)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P91_DATA_SUGERIDA'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(202368548759679741)
,p_event_id=>wwv_flow_imp.id(202366538875679740)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_CLEAR'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P91_DATA_SUGERIDA'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(202369056752679742)
,p_event_id=>wwv_flow_imp.id(202366538875679740)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P91_DATA_SUGERIDA'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(202364722524679739)
,p_name=>'AD_MOSTRA_SUB_INDICACAO'
,p_event_sequence=>40
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P91_ID_MOTIVO_REJEICAO'
,p_condition_element=>'P91_ID_MOTIVO_REJEICAO'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'1'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(202365193317679739)
,p_event_id=>wwv_flow_imp.id(202364722524679739)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P91_PRESTADOR_SUGERIDO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(202366151592679740)
,p_event_id=>wwv_flow_imp.id(202364722524679739)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_CLEAR'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P91_PRESTADOR_SUGERIDO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(202365725688679740)
,p_event_id=>wwv_flow_imp.id(202364722524679739)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P91_PRESTADOR_SUGERIDO'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(202369464736679742)
,p_name=>'AD_MOSTRA_SUB_DESCRICAO'
,p_event_sequence=>50
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P91_ID_MOTIVO_REJEICAO'
,p_condition_element=>'P91_ID_MOTIVO_REJEICAO'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'6'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_display_when_type=>'NEVER'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(202370023630679742)
,p_event_id=>wwv_flow_imp.id(202369464736679742)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P91_DESCRICAO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(202370505601679743)
,p_event_id=>wwv_flow_imp.id(202369464736679742)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P91_DESCRICAO'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(202370865240679743)
,p_name=>'AD_HIDE_ITENS'
,p_event_sequence=>60
,p_condition_element=>'P91_ID_PRESTADOR_REJEICAO'
,p_triggering_condition_type=>'NULL'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(202371411535679744)
,p_event_id=>wwv_flow_imp.id(202370865240679743)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P91_ID_VALOR_SUGERIDO,P91_CEP_SUGERIDO,P91_UF_SUGERIDO,P91_CIDADE_SUGERIDA,P91_BAIRRO_SUGERIDO,P91_PRESTADOR_SUGERIDO,P91_DATA_SUGERIDA'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(202359719726679731)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_GET_PK_PRESTADOR_REJEICAO'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'',
'IF :P91_ID_PRESTADOR_REJEICAO IS NULL THEN',
'',
'     SELECT CRM_PRESTADOR_REJEICAO_SEQ.nextval',
'       into :P91_ID_PRESTADOR_REJEICAO ',
'       from dual;',
'       ',
'end if;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_process_error_message=>'Erro. #SQLERRM#'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE'
,p_process_when_type=>'REQUEST_EQUALS_CONDITION'
,p_internal_uid=>83227286523637548
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(202360118803679732)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_GRAVA_REJEICAO'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'INSERT INTO CRM_PRESTADOR_REJEICAO (ID_PRESTADOR_REJEICAO ,',
'                                    ID_PRESTADOR_ESPECIALIDADE ,',
'                                    ID_MOTIVO_REJEICAO ,',
'                                    ID_BENEFICIARIO ,',
'                                    ID_PROTOCOLO ,',
'                                    DESCRICAO_REJEICAO ,',
'                                    DATA_CRIACAO ,',
'                                    USUARIO_CRIACAO ,',
'                                    DATA_ALTERACAO ,',
'                                    USUARIO_ALTERACAO ,',
'                                    ID_TRANSACAO_PRESTADOR,',
'                                    ID_VALOR_SUGERIDO,',
'                                    CEP_SUGERIDO,',
'                                    UF_SUGERIDO,',
'                                    BAIRRO_SUGERIDO,',
'                                    CIDADE_SUGERIDA,',
'                                    DATA_SUGERIDA,',
'                                    PRESTADOR_SUGERIDO)',
'                            VALUES (:P91_ID_PRESTADOR_REJEICAO,',
'                                    :P91_ID_PRESTADOR_ESPECIALIDADE,',
'                                    :P91_ID_MOTIVO_REJEICAO,',
'                                    :P91_ID_BENEFICIARIO,',
'                                    :P91_ID_PROTOCOLO,',
'                                    :P91_DESCRICAO,',
'                                    SYSDATE,',
'                                    :APP_USER,',
'                                    NULL,',
'                                    NULL,',
'                                   :P91_ID_TRANSACAO_PRESTADOR,',
'                                   :P91_ID_VALOR_SUGERIDO,',
'                                   :P91_CEP_SUGERIDO,',
'                                   :P91_UF_SUGERIDO,',
'                                   :P91_BAIRRO_SUGERIDO,',
'                                   :P91_CIDADE_SUGERIDA,',
'                                   :P91_DATA_SUGERIDA,',
'                                   :P91_PRESTADOR_SUGERIDO);'))
,p_process_clob_language=>'PLSQL'
,p_process_error_message=>'Erro. #SQLERRM#'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE'
,p_process_when_type=>'REQUEST_EQUALS_CONDITION'
,p_process_success_message=>'Salvo com Sucesso'
,p_internal_uid=>83227685600637549
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(202360460590679733)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'PRC_CLOSE_DIALOG'
,p_attribute_02=>'N'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>83228027387637550
);
wwv_flow_imp.component_end;
end;
/
