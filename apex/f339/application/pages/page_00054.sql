prompt --application/pages/page_00054
begin
--   Manifest
--     PAGE: 00054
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
 p_id=>54
,p_name=>'RMS-PORTAL-BENE-SELECIONE O BENEFICIARIO TELEMEDICINA'
,p_alias=>'PNB-PORTAL-BENE-SELECIONE-O-BENEFICIARIO-TELEMEDICINA'
,p_page_mode=>'MODAL'
,p_step_title=>unistr('Selecione o Usu\00E1rio')
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'',
'.t-Card-title{',
'    color: #850707;',
'}',
'.t-Card-subtitle{',
'    color: #9E9E9E;',
'}',
'.olMapViewport{',
'    border-radius: 8px;',
'}',
'.t-Card-wrap {',
'    border-radius: 8px;',
'}',
'.t-Region-buttons--bottom {',
'        background-color: #f6f8fa;',
'}'))
,p_step_template=>wwv_flow_imp.id(251255879017003865)
,p_page_template_options=>'#DEFAULT#'
,p_page_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.t-Card{',
'    max-width: 500px;',
'    width: auto;',
'    display: block;',
'}',
'.t-Cards--basic .t-Card-titleWrap {',
'    max-width: 500px;',
'    width: auto;',
'}',
'.t-Cards--basic.t-Card-title {',
'    max-width: 500px;',
'    width: auto;',
'}',
'.t-Cards--basic.t-Card-body {',
'    max-width: 500px;',
'    width: auto;',
'}',
'',
'.t-Cards--float .t-Cards-item{',
'    max-width: 500px;',
'    width: auto;',
'    display: block;',
'}',
'.t-Card, .t-Cards, .t-Cards-item {',
'     display: block;',
'',
'}'))
,p_page_component_map=>'03'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(219638882905972144)
,p_plug_name=>'Buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401049327609715723)
,p_plug_display_sequence=>10
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_point=>'REGION_POSITION_03'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(492267448191832454)
,p_plug_name=>'Para quem?'
,p_region_name=>'SolicitarAgendamento'
,p_region_template_options=>'#DEFAULT#:t-Region--stacked:t-Region--scrollBody:margin-left-lg:margin-right-lg'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>30
,p_include_in_reg_disp_sel_yn=>'Y'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(273147604280168680)
,p_name=>'Dependentes'
,p_region_name=>'SelecionePaciente'
,p_parent_plug_id=>wwv_flow_imp.id(492267448191832454)
,p_template=>wwv_flow_imp.id(401075721993715737)
,p_display_sequence=>30
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--stacked:t-Region--hiddenOverflow:t-Form--noPadding:margin-top-none'
,p_component_template_options=>'#DEFAULT#:t-Cards--basic:t-Cards--3cols:t-Cards--animRaiseCard:t-Report--hideNoPagination'
,p_display_point=>'SUB_REGIONS'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select NOME                                                            card_title',
',      NOME_INICIAIS                                                   card_initials',
',      ''<strong>CPF:   </strong> ''     || CPF_MASCARA||''<br>''||',
'       ''<strong>Nascimento: </strong>'' || DATA_NASCIMENTO              CARD_TEXT ',
',      apex_page.get_url (p_application => :APP_ID',
'                         ,p_page        => 20',
'                         ,p_items       => ''P20_ID_BENEFICIARIO,P20_TIPO_SERVICO'' -- 20096 - Ajuste APEX 10/07/2024',
'                          ,p_values      => ID||'',&P54_TIPO_SERVICO.'' -- 20096 - Ajuste APEX 10/07/2024',
'                         ,p_clear_cache => 20)                         card_link   ',
',      ''''                                                              card_subtext',
'  from VW_BENEFICIARIO_PORTAL',
' where ID_CLIENTE_BENEFICIARIO_TITULAR = :GLOBAL_ID_CLIENTE_BENEFICIARIO'))
,p_display_condition_type=>'NEVER'
,p_lazy_loading=>false
,p_query_row_template=>wwv_flow_imp.id(401091584415715749)
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select 1',
'  from VW_BENEFICIARIO_PORTAL',
' where ID_CLIENTE_BENEFICIARIO_TITULAR = :GLOBAL_ID_CLIENTE_BENEFICIARIO',
'',
'',
' --------------- demanda interna de para portal/app -------------',
' Linhas retornadas:',
' SELECT 1',
'  FROM RMS_CONTRATO_PLANO COPL',
' WHERE COPL.PERMITE_TELEMEDICINA_DEPENDENTE = 1',
'   AND PKG_TELECONSULTA.FNC_RETORNA_TELEMEDICINA(COPL.ID) = 1',
'   AND COPL.ID = :GLOBAL_ID_CONTRATO_PLANO'))
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(220386350583346083)
,p_query_column_id=>1
,p_column_alias=>'CARD_TITLE'
,p_column_display_sequence=>10
,p_column_heading=>'Card Title'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(220386732136346084)
,p_query_column_id=>2
,p_column_alias=>'CARD_INITIALS'
,p_column_display_sequence=>20
,p_column_heading=>'Card Initials'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(220387151364346084)
,p_query_column_id=>3
,p_column_alias=>'CARD_TEXT'
,p_column_display_sequence=>30
,p_column_heading=>'Card Text'
,p_column_format=>'PCT_GRAPH:::'
,p_disable_sort_column=>'N'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(220387615302346084)
,p_query_column_id=>4
,p_column_alias=>'CARD_LINK'
,p_column_display_sequence=>40
,p_column_heading=>'Card Link'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(220387955016346085)
,p_query_column_id=>5
,p_column_alias=>'CARD_SUBTEXT'
,p_column_display_sequence=>50
,p_column_heading=>'Card Subtext'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(467796778730153355)
,p_name=>unistr('Benefici\00E1rio')
,p_region_name=>'SelecionePaciente'
,p_parent_plug_id=>wwv_flow_imp.id(492267448191832454)
,p_template=>wwv_flow_imp.id(401075721993715737)
,p_display_sequence=>20
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--removeHeader:t-Region--noBorder:t-Region--hiddenOverflow:t-Form--noPadding:margin-top-none'
,p_component_template_options=>'#DEFAULT#:t-Cards--basic:t-Cards--3cols:t-Cards--animRaiseCard:t-Report--hideNoPagination'
,p_display_point=>'SUB_REGIONS'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select NOME                                                            card_title',
',      substr(upper(NOME_INICIAIS),1,2)                                card_initials',
',      ''<strong>CPF:   </strong> ''     || CPF_MASCARA||''<br>''||',
'       ''<strong>Nascimento: </strong>'' || DATA_NASCIMENTO              CARD_TEXT ',
',       apex_page.get_url (p_application => :APP_ID',
'                          ,p_page        => 20',
'                          ,p_items       => ''P20_ID_BENEFICIARIO,P20_TIPO_SERVICO'' -- 20096 - Ajuste APEX 10/07/2024',
'                          ,p_values      => ID||'',&P54_TIPO_SERVICO.'' -- 20096 - Ajuste APEX 10/07/2024',
'                          ,p_clear_cache => 20)                         card_link',
',      ''''                                                               card_subtext',
'  from VW_BENEFICIARIO_PORTAL',
' where CPF        = :GLOBAL_APP_USER',
'   and ID_CLIENTE = :GLOBAL_ID_CLIENTE',
'   and ID_CLIENTE_CONTRATO  = :GLOBAL_ID_CLIENTE_CONTRATO',
'   and ((ID_BENEFICIARIO_TIPO = 1',
'     AND CPF_TITULAR IS NULL)',
'      OR (ID_BENEFICIARIO_TIPO = 3))',
'union all',
'select NOME                                                            card_title',
',      NOME_INICIAIS                                                   card_initials',
',      ''<strong>CPF:   </strong> ''     || CPF_MASCARA||''<br>''||',
'       ''<strong>Nascimento: </strong>'' || DATA_NASCIMENTO              CARD_TEXT ',
',      apex_page.get_url (p_application => :APP_ID',
'                         ,p_page        => 20',
'                         ,p_items       => ''P20_ID_BENEFICIARIO,P20_TIPO_SERVICO'' -- 20096 - Ajuste APEX 10/07/2024',
'                          ,p_values      => ID||'',&P54_TIPO_SERVICO.'' -- 20096 - Ajuste APEX 10/07/2024',
'                         ,p_clear_cache => 20)                         card_link   ',
',      ''''                                                              card_subtext',
'  from VW_BENEFICIARIO_PORTAL',
' where ID_CLIENTE_BENEFICIARIO_TITULAR = :GLOBAL_ID_CLIENTE_BENEFICIARIO'))
,p_lazy_loading=>false
,p_query_row_template=>wwv_flow_imp.id(401091584415715749)
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(220384102418346079)
,p_query_column_id=>1
,p_column_alias=>'CARD_TITLE'
,p_column_display_sequence=>2
,p_column_heading=>'Card Title'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(220384498512346081)
,p_query_column_id=>2
,p_column_alias=>'CARD_INITIALS'
,p_column_display_sequence=>5
,p_column_heading=>'Card Initials'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(220384844245346081)
,p_query_column_id=>3
,p_column_alias=>'CARD_TEXT'
,p_column_display_sequence=>3
,p_column_heading=>'Card Text'
,p_column_format=>'PCT_GRAPH:::'
,p_disable_sort_column=>'N'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(220385665238346082)
,p_query_column_id=>4
,p_column_alias=>'CARD_LINK'
,p_column_display_sequence=>15
,p_column_heading=>'Card Link'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(220385273346346082)
,p_query_column_id=>5
,p_column_alias=>'CARD_SUBTEXT'
,p_column_display_sequence=>25
,p_column_heading=>'Card Subtext'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(220381771350346071)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(219638882905972144)
,p_button_name=>'CANCEL'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--mobileHideLabel:t-Button--danger:t-Button--simple:t-Button--iconLeft:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Voltar'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'LEFT'
,p_button_redirect_url=>'f?p=&APP_ID.:15:&SESSION.::&DEBUG.:15:P15_TIPO_SERVICO:&P54_TIPO_SERVICO.'
,p_icon_css_classes=>' fa-arrow-left'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(220395928729346095)
,p_branch_name=>'BTN_CHAMA_AGENDAMENTO'
,p_branch_action=>'f?p=&APP_ID.:24:&SESSION.::&DEBUG.:24:P24_ID_BENEFICIARIO,P24_ESCOLHER_CIDADE,P24_ID_PRESTADOR_ESPECIALIDADE,P24_ID_PRESTADOR,P24_RETORNO,P24_TIPO_SOLICITACAO:&P54_ID_BENEFICIARIO.,S,&P54_ID_PRESTADOR_ESPECIALIDADE.,&P54_ID_PRESTADOR.,&P54_DSP_ESPECIALIDADE.,&P54_TIPO_SOLICITACAO.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_branch_condition_type=>'REQUEST_EQUALS_CONDITION'
,p_branch_condition=>'CHAMAR_AGENDAMENTO'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(220396764302346095)
,p_branch_name=>'BTN_VOLTAR'
,p_branch_action=>'f?p=&APP_ID.:&P54_PAGE_RETORNO.:&SESSION.::&DEBUG.:RP::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>20
,p_branch_condition_type=>'REQUEST_EQUALS_CONDITION'
,p_branch_condition=>'Voltar'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(220397155521346095)
,p_branch_name=>'BTN_SUCESSO_AO_CRIAR'
,p_branch_action=>'f?p=&APP_ID.:3:&SESSION.::&DEBUG.:RP,3:P3_SITUACAO,P3_PAGE_RETORNO:5,6&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>30
,p_branch_condition_type=>'REQUEST_IN_CONDITION'
,p_branch_condition=>'CREATE'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(220396392927346095)
,p_branch_name=>'BTN_ERRO_AO_CRIAR'
,p_branch_action=>'f?p=&APP_ID.:54:&SESSION.::&DEBUG.:RP,:P54_TIPO_SERVICO:&P54_TIPO_SERVICO.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>40
,p_branch_condition_type=>'FUNCTION_BODY'
,p_branch_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
' IF :P54_RETORNO = 0 THEN',
'  RETURN TRUE;',
' END IF;',
'END;'))
,p_branch_condition_text=>'PLSQL'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220382185361346074)
,p_name=>'P54_ID_PRESTADOR'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(492267448191832454)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220382535690346076)
,p_name=>'P54_RETORNO'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(492267448191832454)
,p_item_default=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ESPE.NOME',
'  FROM RMS_PRESTADOR_ESPECIALIDADE PRES,',
'       RMS_ESPECIALIDADE           ESPE',
' WHERE ESPE.ID = PRES.ID_ESPECIALIDADE',
'   AND PRES.ID = :P54_ID_PRESTADOR_ESPECIALIDADE'))
,p_item_default_type=>'SQL_QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220382973582346076)
,p_name=>'P54_TIPO_SOLICITACAO'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(492267448191832454)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ESCA.TIPO_SOLICITACAO',
'  FROM RMS_PRESTADOR_ESPECIALIDADE PRES,',
'       RMS_ESPECIALIDADE           ESPE,',
'			 RMS_ESPECIALIDADE_CATEGORIA ESCA',
' WHERE ESPE.ID = PRES.ID_ESPECIALIDADE',
'   AND ESCA.ID = ESPE.ID_ESPECIALIDADE_CATEGORIA',
'	 AND PRES.ID =  :P54_ID_PRESTADOR_ESPECIALIDADE'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220383398813346077)
,p_name=>'P54_ID_PRESTADOR_ESPECIALIDADE'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(492267448191832454)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(231767619207476890)
,p_name=>'P54_TIPO_SERVICO'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(492267448191832454)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(220389145163346090)
,p_name=>'AD_ATENDIDO_MESMO_MUNICIPIO'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P54_ESCOLHER_CIDADE'
,p_condition_element=>'P54_ESCOLHER_CIDADE'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'S'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(220389655279346091)
,p_event_id=>wwv_flow_imp.id(220389145163346090)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P54_DSP_UF,P54_DSP_CIDADE'
,p_attribute_01=>'N'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(220390215633346091)
,p_event_id=>wwv_flow_imp.id(220389145163346090)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_CLEAR'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P54_UF,P54_CIDADE,P54_BAIRRO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(220390668042346092)
,p_event_id=>wwv_flow_imp.id(220389145163346090)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P54_UF,P54_CIDADE'
,p_attribute_01=>'N'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(220391210358346092)
,p_event_id=>wwv_flow_imp.id(220389145163346090)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P54_UF,P54_CIDADE'
,p_attribute_01=>'N'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(220391692491346092)
,p_event_id=>wwv_flow_imp.id(220389145163346090)
,p_event_result=>'FALSE'
,p_action_sequence=>30
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P54_DSP_CIDADE,P54_DSP_UF'
,p_attribute_01=>'N'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(220392172631346092)
,p_event_id=>wwv_flow_imp.id(220389145163346090)
,p_event_result=>'TRUE'
,p_action_sequence=>40
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_EXECUTE_PLSQL_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'',
'BEGIN',
'SELECT CLBE.UF,',
'       CLBE.CIDADE,',
'       CLBE.BAIRRO',
'  INTO :P54_DSP_UF,',
'       :P54_DSP_CIDADE,',
'       :P54_BAIRRO',
'  FROM RMS_CLIENTE_BENEFICIARIO CLBE',
' WHERE CLBE.ID = :P54_ID_BENEFICIARIO;',
'EXCEPTION WHEN OTHERS THEN',
' NULL;',
'END;',
'',
'END;'))
,p_attribute_03=>'P54_DSP_UF,P54_DSP_CIDADE,P54_BAIRRO'
,p_attribute_04=>'N'
,p_attribute_05=>'PLSQL'
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(220392617031346093)
,p_name=>'AD_DADOS_BENEFICIARIO'
,p_event_sequence=>50
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P54_ID_BENEFICIARIO'
,p_condition_element=>'P54_ID_BENEFICIARIO'
,p_triggering_condition_type=>'NOT_NULL'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_display_when_type=>'NEVER'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(220393113757346093)
,p_event_id=>wwv_flow_imp.id(220392617031346093)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P54_ESCOLHER_CIDADE'
,p_attribute_01=>'STATIC_ASSIGNMENT'
,p_attribute_02=>'S'
,p_attribute_09=>'N'
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(220393441131346093)
,p_name=>'AD_SELECIONA_BENEFICIARIO'
,p_event_sequence=>60
,p_triggering_element_type=>'JQUERY_SELECTOR'
,p_triggering_element=>'.selecionarBeneficiario'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(220393956913346093)
,p_event_id=>wwv_flow_imp.id(220393441131346093)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P54_ID_BENEFICIARIO'
,p_attribute_01=>'$("#P54_ID_BENEFICIARIO").val($(this.triggeringElement).attr(''alt''));'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(220394457357346094)
,p_event_id=>wwv_flow_imp.id(220393441131346093)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P54_ID_BENEFICIARIO'
,p_attribute_01=>'N'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(220394998437346094)
,p_event_id=>wwv_flow_imp.id(220393441131346093)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P54_ESCOLHER_CIDADE'
,p_attribute_01=>'STATIC_ASSIGNMENT'
,p_attribute_02=>'S'
,p_attribute_09=>'N'
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(220395509220346094)
,p_event_id=>wwv_flow_imp.id(220393441131346093)
,p_event_result=>'TRUE'
,p_action_sequence=>40
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attribute_01=>'CHAMAR_AGENDAMENTO'
,p_attribute_02=>'N'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(220388360082346088)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_BENE_BNF_PROTOCOLO_INCLUSAO'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'V_DEPENDENTE                 VARCHAR2(4000);',
'V_UF                         VARCHAR2(2);',
'V_CIDADE                     VARCHAR2(50);',
'V_BAIRRO                     VARCHAR2(50);',
'V_TIPO_SOLICITACAO           NUMBER;',
'--                           ',
'V_EMAIL                      VARCHAR2(55);',
'V_CELULAR                    VARCHAR2(25);',
'V_TEL_RESIDENCIAL            VARCHAR2(25);',
'V_CEP                        VARCHAR2(8);',
'V_DATA_NASCIMENTO            DATE;',
'V_NOME                       VARCHAR2(255);',
'V_CPF                        VARCHAR2(11);',
'V_TIPO_BENEFICIARIO          NUMBER;',
'V_ID_CLIENTE                 NUMBER;',
'V_ID_CLIENTE_CONTRATO        NUMBER;',
'V_ID_CONTRATO_PLANO          NUMBER;',
'--                           ',
'V_NOME_ESPECIALIDADE         VARCHAR2(255);',
'V_TUSS                       VARCHAR2(55);',
'V_ID_ESPECIALIDADE           NUMBER;',
'V_ID_ESPECIALIDADE_CATEGORIA NUMBER;',
'V_TIPO_SOLICITACAO_CATEGORIA NUMBER;',
'V_ID_PROTOCOLO_TRANSACAO     NUMBER;',
'--',
'V_ID_PRESTADOR               NUMBER;',
'V_VALOR_REDEMAIS             NUMBER(16,2);',
'V_VALOR_PARTICULAR           NUMBER(16,2);',
'',
'BEGIN',
' ',
' IF :P54_DSP_UF IS NULL OR :P54_DSP_CIDADE IS NULL OR :P54_BAIRRO IS NULL THEN',
'  BEGIN',
'   SELECT CLBE.UF,',
'          CLBE.CIDADE,',
'          CLBE.BAIRRO,',
'	  EMAIL,',
'	  CELULAR,',
'	  TELEFONE_FIXO,',
'	  CEP,',
'	  DATA_NASCIMENTO,',
'	  NOME,',
'	  CPF,',
'	  ID_BENEFICIARIO_TIPO,',
'	  ID_CLIENTE,',
'	  ID_CLIENTE_CONTRATO,',
'	  ID_CONTRATO_PLANO',
'     INTO :P54_DSP_UF,',
'          :P54_DSP_CIDADE,',
'          :P54_BAIRRO,',
'	  V_EMAIL,',
'	  V_CELULAR,',
'	  V_TEL_RESIDENCIAL,',
'	  V_CEP,',
'	  V_DATA_NASCIMENTO,',
'	  V_NOME,',
'	  V_CPF,',
'	  V_TIPO_BENEFICIARIO,',
'	  V_ID_CLIENTE,',
'	  V_ID_CLIENTE_CONTRATO,',
'	  V_ID_CONTRATO_PLANO',
'     FROM RMS_CLIENTE_BENEFICIARIO CLBE',
'    WHERE CLBE.ID = :P54_ID_BENEFICIARIO;',
'   EXCEPTION WHEN OTHERS THEN',
'    :P54_RETORNO := 0;',
'   END;',
'   ',
' ELSE',
'  ',
'  V_BAIRRO := :P54_BAIRRO;',
'  V_CIDADE := :P54_DSP_CIDADE;',
'  V_UF     := :P54_DSP_UF;',
'        ',
' END IF;',
' ',
' IF :P54_ESPECIALIDADE IS NOT NULL THEN',
'',
'   V_TUSS               := UPPER(TRIM(SUBSTR(:P54_ESPECIALIDADE,1, INSTR(:P54_ESPECIALIDADE,''-'')-2)));',
'   V_NOME_ESPECIALIDADE := UPPER(TRIM(SUBSTR(:P54_ESPECIALIDADE,   INSTR(:P54_ESPECIALIDADE,''-'')+2)));',
'',
'  BEGIN',
'   SELECT ESPE.ID,',
'          ESCA.ID               ID_ESPECIALIDADE_CATEGORIA,',
'	  ESCA.TIPO_SOLICITACAO',
'     INTO V_ID_ESPECIALIDADE,',
'	  V_ID_ESPECIALIDADE_CATEGORIA,',
'	  V_TIPO_SOLICITACAO_CATEGORIA',
'     FROM RMS_ESPECIALIDADE           ESPE,',
'	  RMS_ESPECIALIDADE_CATEGORIA ESCA',
'    WHERE ESCA.ID = ESPE.ID_ESPECIALIDADE_CATEGORIA',
'      AND UPPER(TRIM(REPLACE(ESPE.NOME,''-''))) = V_NOME_ESPECIALIDADE',
'      AND ESPE.TUSS                           = V_TUSS',
'      AND ESPE.STATUS                         = ''A'';',
'  EXCEPTION WHEN OTHERS THEN',
unistr('   RAISE_APPLICATION_ERROR(-20001,''Especialidade ''||V_TUSS||'' -> ''||V_NOME_ESPECIALIDADE||'' n\00E3o encontrada.'');'),
'  END;',
'',
'   IF V_ID_ESPECIALIDADE IS NULL THEN  ',
unistr('    RAISE_APPLICATION_ERROR(-20001,'' Especialidade e TUSS n\00E3o existe.'');'),
'   END IF;',
'   ',
' ELSIF :P54_ID_PRESTADOR_ESPECIALIDADE IS NOT NULL THEN',
'   SELECT ESPE.ID,',
'          ESCA.ID               ID_ESPECIALIDADE_CATEGORIA,',
'	  ESCA.TIPO_SOLICITACAO,',
'          PRES.ID_PRESTADOR,',
'          PRES.VLR_CLINICA,',
'          PRES.VLR_CLINICA_REDEMAIS          ',
'     INTO V_ID_ESPECIALIDADE,',
'	  V_ID_ESPECIALIDADE_CATEGORIA,',
'	  V_TIPO_SOLICITACAO_CATEGORIA,',
'          V_ID_PRESTADOR,',
'          V_VALOR_PARTICULAR,',
'          V_VALOR_REDEMAIS',
'     FROM RMS_ESPECIALIDADE           ESPE,',
'	  RMS_ESPECIALIDADE_CATEGORIA ESCA,',
'          RMS_PRESTADOR_ESPECIALIDADE PRES',
'    WHERE PRES.ID_ESPECIALIDADE = ESPE.ID',
'      AND ESCA.ID               = ESPE.ID_ESPECIALIDADE_CATEGORIA',
'      AND PRES.ID               = :P54_ID_PRESTADOR_ESPECIALIDADE',
'      AND ESPE.STATUS           = ''A'';',
' END IF;',
'',
' BEGIN',
'  PKG_CRM_PROTOCOLO.PRC_CRIA_PROTOCOLO(P_ID_CANAL_CONTATO             => 3, --Portal',
'                                       P_ID_TIPO_SOLICITACAO          => V_TIPO_SOLICITACAO_CATEGORIA,',
'                                       P_ID_EMPRESA                   => 1, --RMS SYS',
'                                       P_CPF_BENEFICIARIO             => V_CPF,',
'                                       P_ID_BENEFICIARIO              => :P54_ID_BENEFICIARIO,',
'                                       P_NOME_BENEFICIARIO            => V_NOME,',
'                                       P_DATA_NASCIMENTO_BENEFICIARIO => V_DATA_NASCIMENTO,',
'                                       P_CEP_BENEFICIARIO             => V_CEP,',
'                                       P_TIPO_BENEFICIARIO            => V_TIPO_BENEFICIARIO,',
'                                       P_CLIENTE_BENEFICIARIO         => V_ID_CLIENTE,',
'                                       P_CONTRATO_BENEFICIARIO        => V_ID_CLIENTE_CONTRATO,',
'                                       P_PLANO_BENEFICIARIO           => V_ID_CONTRATO_PLANO,',
'                                       P_COMENTARIO                   => :P54_OBSERVACAO|| CASE WHEN :P54_OUTRO_TELEFONE IS NOT NULL THEN ''. Outro telefone informado: ''||:P54_OUTRO_TELEFONE END,',
'                                       P_ID_CANAL_CONTATO_RETORNO     => :P54_ID_CANAL_CONTATO,',
'                                       P_PREFERENCIA_HORARIO_RETORNO  => :P54_PERIODO,',
'                                       P_PREFERENCIA_DIA_RETORNO      => :P54_DIA_SEMANA,',
'                                       P_TEL_RESIDENCIAL              => V_TEL_RESIDENCIAL,',
'                                       P_CELULAR                      => V_CELULAR,',
'                                       P_WHATSAPP                     => NULL,',
'                                       P_EMAIL                        => V_EMAIL,',
'                                       P_ID_CRM_STATUS                => 5,',
'                                       P_APP_USER                     => :GLOBAL_APP_USER,',
'                                       P_ID_PROTOCOLO                 => :P54_ID);',
'  EXCEPTION WHEN OTHERS THEN',
unistr('   RAISE_APPLICATION_ERROR(-20001, ''N\00E3o foi poss\00EDvel criar o Protocolo, por favor verifique o erro ''|| SQLERRM);'),
'  END;',
'    ',
'  BEGIN',
'   PKG_CRM_PROTOCOLO.PRC_CRIA_TRANSACAO(P_ID_TIPO_SOLICITACAO           => V_TIPO_SOLICITACAO_CATEGORIA,',
'                                        P_ID_PROTOCOLO                  => :P54_ID,',
'                                        P_ID_ESPECIALIDADE              => V_ID_ESPECIALIDADE,',
'                                        P_ID_CATEGORIA                  => V_ID_ESPECIALIDADE_CATEGORIA,',
'                                        P_DIA_SEMANA_SOLICITADO         => :P54_DIA_SEMANA,',
'                                        P_SINTOMAS                      => :P54_SINTOMAS,',
'                                        P_UF_SOLICITADO                 => NVL(:P54_DSP_UF,:P54_UF),',
'                                        P_CIDADE_SOLICITADO             => NVL(:P54_DSP_CIDADE,:P54_CIDADE),',
'                                        P_BAIRRO_SOLICITADO             => :P54_BAIRRO,',
'                                        P_PERIODO_SOLICITADO            => :P54_PERIODO,',
'                                        P_DATA_CONFIRMADA               => NULL,',
'                                        P_HORA_CONFIRMADA               => NULL,',
'                                        P_VALOR_PARTICULAR              => V_VALOR_PARTICULAR,',
'                                        P_VALOR_RMS                     => V_VALOR_PARTICULAR,	',
'                                        P_ID_FORMA_PAGAMENTO_CONFIRMADO => NULL,',
'                                        P_ID_PROFISSIONAL_CONFIRMADO    => NULL,',
'                                        P_ID_PRESTADOR_CONFIRMADO       => V_ID_PRESTADOR,',
'                                        P_AREA_AFETADA_RECLAMACAO       => NULL,',
'                                        P_COMENTARIO_PACIENTE           => :P54_OBSERVACAO,',
'                                        P_COMENTARIO_PRESTADOR          => NULL,',
'                                        P_COMENTARIO_INTERNO            => :P54_OUTROS_SINTOMAS,',
'                                        P_TEMPO_ATENDIMENTO             => NULL,',
'                                        P_ID_CANCELAMENTO_MOTIVO        => NULL,',
'                                        P_ID_CRM_STATUS                 => 1,',
'                                        P_DATA_CRIACAO                  => SYSDATE,',
'                                        P_USUARIO_CRIACAO               => :GLOBAL_APP_USER,',
'                                        P_DATA_FECHAMENTO               => NULL,',
'                                        P_USUARIO_FECHAMENTO            => NULL,',
'                                        P_PROFISSIONAL_SEXO_SOLICITADO  => :P54_PROFISSIONAL_SEXO_SOLICITADO,',
'                                        P_ID_PROTOCOLO_TRANSACAO        => V_ID_PROTOCOLO_TRANSACAO);',
'   EXCEPTION WHEN OTHERS THEN',
unistr('    RAISE_APPLICATION_ERROR(-20001, ''N\00E3o foi poss\00EDvel criar a movimenta\00E7\00E3o, por favor verifique o erro ''|| SQLERRM);'),
'   END;',
'   ',
'   IF :P54_ID IS NOT NULL THEN',
'    SELECT NUMERO_PROTOCOLO',
'      INTO :P54_OUT_NUM_PROTOCOLO',
'      FROM CRM_PROTOCOLO',
'     WHERE ID_PROTOCOLO = :P54_ID;',
'   END IF;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_process_success_message=>unistr('Seu Protocolo &P54_OUT_NUM_PROTOCOLO. foi gerado e entraremos em contato. Obrigado por utilizar nossos servi\00E7os.')
,p_internal_uid=>101255926879303905
,p_process_comment=>unistr('Seu Protocolo &P4_OUT_NUM_PROTOCOLO. foi gerado e entraremos em contato. Obrigado por utilizar nossos servi\00E7os.')
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(220388743791346090)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_BENE_BNF_PROTOCOLO_ALTERACAO'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
' V_ESTADO VARCHAR2(2);',
' V_CIDADE VARCHAR2(55);',
' V_BAIRRO VARCHAR2(255);',
' ',
'BEGIN',
'',
' IF :P54_ESCOLHER_CIDADE = ''S'' THEN',
'  V_CIDADE := :P54_DSP_CIDADE;',
'  V_ESTADO := :P54_DSP_UF;',
' ELSIF :P54_ESCOLHER_CIDADE = ''N'' THEN',
'  V_CIDADE := :P54_CIDADE;',
'  V_ESTADO := :P54_UF;',
' END IF;',
' ',
' V_BAIRRO := :P54_BAIRRO;',
'',
'/*RAISE_APPLICATION_ERROR(-20001,NVL(:P54_DSP_UF,:P54_UF));*/',
'',
'PRC_BENE_BNF_PROTOCOLO_ALTERACAO(P_ID                        => :P54_ID,',
'                                 P_ID_BENEFICIARIO           => :P54_ID_BENEFICIARIO,',
'						         P_TIPO_RETORNO_BENEFICIARIO => :P54_TIPO_RETORNO,',
'								 P_EMAIL                     => :P54_EMAIL,',
'								 P_NUM_TELEFONE              => :P54_TELEFONE,',
'								 P_DIA_SEMANA                => :P54_DIA_SEMANA,',
'								 P_PERIODO                   => :P54_PERIODO,',
'								 P_SINTOMA                   => :P54_SINTOMAS,',
'								 P_OUTROS_SINTOMAS           => :P54_OUTROS_SINTOMAS,',
'								 P_ID_ESPECIALIDADE          => :P54_ESPECIALIDADE,',
'								 P_ESTADO                    => V_ESTADO,',
'								 P_CIDADE                    => V_CIDADE,',
'                                 P_BAIRRO                    => V_BAIRRO,',
'								 P_OBSERVACAO                => :P54_OBSERVACAO,',
'								 P_STATUS                    => :P54_STATUS,',
'                                 P_ATENDIDO_MESMA_CIDADE     => :P54_ESCOLHER_CIDADE,',
'						         P_USUARIO_ALTERACAO         => :APP_USER,',
'								 P_DATA_ALTERACAO            => SYSDATE,',
'								 PO_MENSAGEM                 => :P54_MENSAGEM);',
'                                 ',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_type=>'NEVER'
,p_process_success_message=>'&P54_MENSAGEM.'
,p_internal_uid=>101256310588303907
);
wwv_flow_imp.component_end;
end;
/
