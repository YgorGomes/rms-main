prompt --application/pages/page_00104
begin
--   Manifest
--     PAGE: 00104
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
 p_id=>104
,p_name=>unistr('RMS-PORTAL-BENE-Revis\00E3o dos dados Preenchidos - Passo 5')
,p_alias=>unistr('RMS-PORTAL-BENE-REVIS\00C3O-DOS-DADOS-PREENCHIDOS-PASSO-5')
,p_page_mode=>'MODAL'
,p_step_title=>unistr('Revis\00E3o dos Dados Preenchidos ')
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#P56_VALORRMS_DISPLAY {',
'    font-weight: 600;',
'    color: #CE1D1D;',
'    font-size: 35px;',
'',
'}',
'/*',
'#R105832368452546250_heading {',
'    font-size: 24px;',
'    color: #242424;',
'}*/'))
,p_step_template=>wwv_flow_imp.id(401043125721715713)
,p_page_template_options=>'#DEFAULT#'
,p_dialog_height=>'400'
,p_page_component_map=>'03'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(315191334165131057)
,p_plug_name=>unistr('Revis\00E3o dos dados preenchidos')
,p_region_template_options=>'#DEFAULT#:t-Region--stacked:t-Region--scrollBody:margin-left-lg:margin-right-lg'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>40
,p_include_in_reg_disp_sel_yn=>'Y'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(460234673824639023)
,p_name=>'Arquivos Vinculados'
,p_parent_plug_id=>wwv_flow_imp.id(315191334165131057)
,p_template=>wwv_flow_imp.id(401075721993715737)
,p_display_sequence=>60
,p_include_in_reg_disp_sel_yn=>'Y'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--noBorder:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_display_point=>'SUB_REGIONS'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select ID_ARQUIVO,',
'       ARQUIVO,',
'       NOME_ARQUIVO,',
'       ID_ARQUIVO_TIPO,',
'       MIMETYPE,',
'       USUARIO,',
'       DATA_CRIACAO,',
'       SESSAO,',
'       ''<a href="#" alt="''||ID_ARQUIVO||''" class="excluirArquivo"> <span class="fa fa-window-close" style="color:red;"></span> </a>''  excluirServico',
'  from RMS_PORTA_ARQUIVO_TEMP',
' where sessao  = :APP_SESSION',
'   and usuario = :GLOBAL_APP_USER',
'order by id_arquivo desc'))
,p_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select 1 ',
'  from RMS_PORTA_ARQUIVO_TEMP'))
,p_display_condition_type=>'EXISTS'
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'GLOBAL_APP_USER,APP_SESSION'
,p_lazy_loading=>false
,p_query_row_template=>wwv_flow_imp.id(401104597576715756)
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(161037504550373572)
,p_query_column_id=>1
,p_column_alias=>'ID_ARQUIVO'
,p_column_display_sequence=>1
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(161037890658373573)
,p_query_column_id=>2
,p_column_alias=>'ARQUIVO'
,p_column_display_sequence=>4
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(161038245994373573)
,p_query_column_id=>3
,p_column_alias=>'NOME_ARQUIVO'
,p_column_display_sequence=>3
,p_column_heading=>'Nome Arquivo'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(161038636719373574)
,p_query_column_id=>4
,p_column_alias=>'ID_ARQUIVO_TIPO'
,p_column_display_sequence=>2
,p_column_heading=>'Tipo Arquivo'
,p_heading_alignment=>'LEFT'
,p_display_as=>'TEXT_FROM_LOV_ESC'
,p_inline_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select nome_arquivo_tipo, id_arquivo_tipo ',
'  from crm_tipo_arquivo'))
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(161039044749373574)
,p_query_column_id=>5
,p_column_alias=>'MIMETYPE'
,p_column_display_sequence=>5
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(161039472760373574)
,p_query_column_id=>6
,p_column_alias=>'USUARIO'
,p_column_display_sequence=>6
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(161039855584373575)
,p_query_column_id=>7
,p_column_alias=>'DATA_CRIACAO'
,p_column_display_sequence=>7
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(161040236347373575)
,p_query_column_id=>8
,p_column_alias=>'SESSAO'
,p_column_display_sequence=>8
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(161040706029373576)
,p_query_column_id=>9
,p_column_alias=>'EXCLUIRSERVICO'
,p_column_display_sequence=>9
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(490992953167550796)
,p_plug_name=>'resumo'
,p_parent_plug_id=>wwv_flow_imp.id(315191334165131057)
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--noBorder:t-Region--scrollBody:margin-top-md:margin-left-sm:margin-right-lg'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>50
,p_plug_display_column=>1
,p_plug_display_point=>'SUB_REGIONS'
,p_query_type=>'TABLE'
,p_query_table=>'RMS_PORTA_ARQUIVO_TEMP'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_edit_row_operations_column=>'ID_ARQUIVO'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(484621556248547926)
,p_plug_name=>'Wizard Progress'
,p_region_template_options=>'#DEFAULT#:margin-bottom-md'
,p_component_template_options=>'t-WizardSteps--displayLabels'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>50
,p_plug_display_point=>'REGION_POSITION_01'
,p_location=>null
,p_list_id=>wwv_flow_imp.id(161049718751454017)
,p_plug_source_type=>'NATIVE_LIST'
,p_list_template_id=>wwv_flow_imp.id(401135012686715776)
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(484621619937547926)
,p_plug_name=>unistr('Solicitar Or\00E7amento - Passo 5')
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>30
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'TEXT',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(484621767414547926)
,p_plug_name=>'Buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401049327609715723)
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_03'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'TEXT',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(161035615977373570)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(484621767414547926)
,p_button_name=>'FINISH'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--iconLeft:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>unistr('Solicitar Or\00E7amento')
,p_button_position=>'NEXT'
,p_button_redirect_url=>unistr('javascript:saveButtonMessage(''FINISH'',''Deseja realmente enviar a solicita\00E7\00E3o de or\00E7amento?'');')
,p_icon_css_classes=>'fa-send-o'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(161035145938373569)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(484621767414547926)
,p_button_name=>'PREVIOUS'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple:t-Button--iconLeft:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Voltar'
,p_button_position=>'PREVIOUS'
,p_button_alignment=>'RIGHT'
,p_button_execute_validations=>'N'
,p_icon_css_classes=>'fa-arrow-left'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(161046729361373586)
,p_branch_name=>'BTN_ERRO_AO_CRIAR'
,p_branch_action=>'f?p=&APP_ID.:104:&SESSION.::&DEBUG.:RP,::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(161035615977373570)
,p_branch_sequence=>10
,p_branch_condition_type=>'FUNCTION_BODY'
,p_branch_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
' IF :P104_RETORNO = 0 THEN',
'  RETURN TRUE;',
' END IF;',
'END;'))
,p_branch_condition_text=>'PLSQL'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(161046254841373585)
,p_branch_name=>'BTN_SUCESSO_AO_CRIAR'
,p_branch_action=>'f?p=&APP_ID.:3:&SESSION.::&DEBUG.:RP,3::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(161035615977373570)
,p_branch_sequence=>20
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(161045927858373585)
,p_branch_name=>'Go To Page 102'
,p_branch_action=>'f?p=&APP_ID.:102:&SESSION.::&DEBUG.::P102_ID_BENEFICIARIO:&P104_ID_BENEFICIARIO.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'BEFORE_VALIDATION'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(161035145938373569)
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(218183456503490024)
,p_name=>'P104_SINTOMA'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(490992953167550796)
,p_prompt=>'Sintoma:'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(401136623207715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(218183619137490025)
,p_name=>'P104_INFO_ADICIONAL'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(490992953167550796)
,p_prompt=>'Info adicional:'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(401136623207715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(262135624328407465)
,p_name=>'P104_NOME'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(490992953167550796)
,p_prompt=>'Consulta para:'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(401136623207715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(262135710456407466)
,p_name=>'P104_ESPECIALIDADE'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(490992953167550796)
,p_prompt=>'Especialidade:'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136623207715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(262135765551407467)
,p_name=>'P104_PERIODO'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(490992953167550796)
,p_prompt=>'Periodo:'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136623207715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(262135835445407468)
,p_name=>'P104_MELHORDIA'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(490992953167550796)
,p_prompt=>'Melhor dia:'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136623207715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(262435767070308439)
,p_name=>'P104_ID'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(490992953167550796)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(262436186840308440)
,p_name=>'P104_NUM_PROTOCOLO'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(490992953167550796)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(262436615291308440)
,p_name=>'P104_OUT_NUM_PROTOCOLO'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(490992953167550796)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(262438623389308438)
,p_name=>'P104_ID_BENEFICIARIO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(484621619937547926)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(262454569101367321)
,p_name=>'P104_FORMACONTATO'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(490992953167550796)
,p_prompt=>'Forma de contato:'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(401136623207715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(161045032999373583)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_BENE_BNF_PROTOCOLO_INCLUSAO'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'',
' V_ID_ESPECIALIDADE           NUMBER;',
' V_ID_ESPECIALIDADE_CATEGORIA NUMBER;',
' V_TIPO_SOLICITACAO_CATEGORIA NUMBER;',
' V_ID_PROTOCOLO_TRANSACAO     NUMBER;',
' --',
' V_CONTADOR                   NUMBER := 0;',
'',
'BEGIN',
' ',
'   /*SELECT ESPE.ID,',
'          ESCA.ID ID_ESPECIALIDADE_CATEGORIA,',
'	      ESCA.TIPO_SOLICITACAO       ',
'     INTO V_ID_ESPECIALIDADE,',
'	      V_ID_ESPECIALIDADE_CATEGORIA,',
'	      V_TIPO_SOLICITACAO_CATEGORIA',
'     FROM RMS_ESPECIALIDADE           ESPE,',
'	      RMS_ESPECIALIDADE_CATEGORIA ESCA,',
'          RMS_PRESTADOR_ESPECIALIDADE PRES',
'    WHERE PRES.ID_ESPECIALIDADE = ESPE.ID',
'      AND ESCA.ID               = ESPE.ID_ESPECIALIDADE_CATEGORIA',
'      AND PRES.ID               = :P24_ID_PRESTADOR_ESPECIALIDADE',
'      AND ESPE.STATUS           = ''A'';*/',
'    ',
' ',
'    BEGIN',
'    PKG_CRM_PROTOCOLO.PRC_CRIA_PROTOCOLO_V2(P_ID_CANAL_CONTATO             => :P101_ID_CANAL_CONTATO,',
'                                            P_ID_TIPO_SOLICITACAO          => :P99_TIPO_SOLICITACAO,',
'                                            P_ID_EMPRESA                   => 1,',
'                                             P_ID_CLIENTE_BENEFICIARIO      =>:P99_ID_BENEFICIARIO,',
'                                            P_COMENTARIO                   => :P102_OBSERVACAO|| CASE WHEN :P101_OUTRO_TELEFONE IS NOT NULL THEN ''. Outro telefone informado: ''||:P101_OUTRO_TELEFONE END,',
'                                            P_ID_CANAL_CONTATO_RETORNO     => :P101_ID_CANAL_CONTATO,',
'                                            P_PREFERENCIA_HORARIO_RETORNO  => :P101_PERIODO,',
'                                            P_PREFERENCIA_DIA_RETORNO      => :P101_DIA_SEMANA,',
'                                            P_ID_CRM_STATUS                => 18,',
'                                            P_USUARIO_CRIACAO              => :GLOBAL_APP_USER,',
'                                            P_ID_ESPECIALIDADE             => :P99_ESPECIALIDADE,',
'                                            P_ID_ESPECIALIDADE_CATEGORIA   => :P99_CATEGORIA,',
'                                            P_PROFISSIONAL_SEXO_SOLICITADO => :P101_PROFISSIONAL_SEXO_SOLICITADO,',
'                                            PO_ID_PROTOCOLO                => :P104_ID);',
'    EXCEPTION WHEN OTHERS THEN',
'        apex_error.add_error(p_message => SQLERRM, p_display_location => apex_error.c_inline_in_notification);',
'    END;',
'    --',
'    --07/12/2023',
'    BEGIN',
'        PKG_CRM_PROTOCOLO.PRC_CRIA_TRANSACAO_V2(P_ID_TIPO_SOLICITACAO           => :P99_TIPO_SOLICITACAO,',
'                                                P_ID_PROTOCOLO                  => :P104_ID,',
'                                               P_SINTOMAS                      => :P100_SINTOMAS,',
'                                                P_UF_SOLICITADO                 => NVL(:P99_UF,:P99_DSP_UF),',
'                                                P_CIDADE_SOLICITADO             => NVL(:P99_CIDADE,:P99_DSP_CIDADE),',
'                                                P_BAIRRO_SOLICITADO             => :P99_BAIRRO,',
'                                                P_COMENTARIO_PACIENTE           => :P102_OBSERVACAO,',
'                                                P_COMENTARIO_INTERNO            => :P100_OUTROS_SINTOMAS,',
'                                                P_ID_CRM_STATUS                 => 1,',
'                                                PO_ID_PROTOCOLO_TRANSACAO       => V_ID_PROTOCOLO_TRANSACAO);',
'    EXCEPTION WHEN OTHERS THEN',
unistr('        apex_error.add_error(p_message => ''N\00E3o foi poss\00EDvel criar a movimenta\00E7\00E3o, por favor verifique o erro ''|| SQLERRM, p_display_location => apex_error.c_inline_in_notification);'),
'    END;',
'    ',
'   ',
'    --PROCESSO PARA GRAVAR O PRESTADOR SELECIONADO',
'    /*IF :P24_ID_PRESTADOR_ESPECIALIDADE IS NOT NULL THEN',
'        BEGIN',
'            INSERT INTO CRM_TRANSACAO_PRESTADORES(ID_TRANSACAO_PRESTADORES,',
'                                           ID_PROTOCOLO_TRANSACAO,',
'                                           ID_PRESTADOR_ESPECIALIDADE,',
'                                           INFORMACOES_ADICIONAIS,',
'                                           DATA_CRIACAO,',
'                                           USUARIO_CRIACAO)',
'                                    VALUES(CRM_TRANSACAO_PRESTADORES_SEQ.NEXTVAL,',
'                                           V_ID_PROTOCOLO_TRANSACAO,',
'                                           :P24_ID_PRESTADOR_ESPECIALIDADE,',
unistr('                                           ''Prestador selecionado pelo benefici\00E1rio, atrav\00E9s do portal ''|| :GLOBAL_NOME_CLIENTE,'),
'                                           SYSDATE,',
'                                           :GLOBAL_APP_USER);',
'        EXCEPTION WHEN OTHERS THEN',
unistr('            apex_error.add_error(p_message => ''N\00E3o foi poss\00EDvel vincular o Prestador, por favor verifique o erro ''|| SQLERRM, p_display_location => apex_error.c_inline_in_notification);'),
'        END;',
'    END IF;*/',
'   ',
'	--PROCESSO PARA GRAVAR ARQUIVO NO PROTOCOLO ',
'	DECLARE',
'	V_EXISTE NUMBER;',
'',
'	BEGIN',
'	',
'        BEGIN',
'	        SELECT COUNT(1)',
'		    INTO V_EXISTE',
'		    FROM RMS_PORTA_ARQUIVO_TEMP ',
'	        WHERE USUARIO = :GLOBAL_APP_USER ',
'		    AND SESSAO = :APP_SESSION;',
'        EXCEPTION WHEN OTHERS THEN',
unistr('	        apex_error.add_error(p_message => ''N\00E3o foi poss\00EDvel carregar os arquivos, por favor verifique o erro ''|| SQLERRM, p_display_location => apex_error.c_inline_in_notification);'),
'	    END;',
'',
'	    IF V_EXISTE > 0 THEN',
'	  ',
'            FOR x IN (SELECT * ',
'                      FROM RMS_PORTA_ARQUIVO_TEMP ',
'                      WHERE USUARIO = :GLOBAL_APP_USER ',
'                      AND SESSAO = :APP_SESSION) LOOP',
'',
'                V_CONTADOR := V_CONTADOR + 1;',
'		',
'                INSERT INTO CRM_ARQUIVO(ID_ARQUIVO,',
'								        NOME_ARQUIVO,',
'								        ARQUIVO,',
'								        ID_ARQUIVO_TIPO,',
'								        MIMETYPE,',
'								        ID_PROTOCOLO_TRANSACAO,',
'								        STATUS,',
'								        DATA_CRIACAO,',
'								        USUARIO_CRIACAO,',
'                                        DESCRICAO_ARQUIVO)',
'                                 VALUES(CRM_ARQUIVO_SEQ.NEXTVAL,',
'								        x.NOME_ARQUIVO,',
'								        x.ARQUIVO,',
'								        x.ID_ARQUIVO_TIPO,',
'								        x.MIMETYPE,',
'								        V_ID_PROTOCOLO_TRANSACAO,',
'								        ''1'',',
'								        SYSDATE,',
'								        x.USUARIO,',
'                                        ''Pedido_Anexo_''||V_CONTADOR);',
'            END LOOP;',
'      ',
'            /*APAGA TABELA TEMPORARIA*/',
'            BEGIN',
'                DELETE RMS_PORTA_ARQUIVO_TEMP ',
'                WHERE USUARIO = :GLOBAL_APP_USER ',
'                AND SESSAO = :APP_SESSION;',
'            EXCEPTION WHEN OTHERS THEN',
'                apex_error.add_error(p_message => ''Ocorreu um erro ao enviar os arquivos, por favor verifique o erro ''|| SQLERRM, p_display_location => apex_error.c_inline_in_notification);',
'             END;             ',
'	    END IF;       ',
'	END;',
'   ',
'    IF :P104_ID IS NOT NULL THEN',
'        SELECT NUMERO_PROTOCOLO',
'        INTO :P104_OUT_NUM_PROTOCOLO',
'        FROM CRM_PROTOCOLO',
'        WHERE ID_PROTOCOLO = :P104_ID;',
'    END IF;',
'',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(161035615977373570)
,p_process_success_message=>unistr('Seu or\00E7amento de protocolo &P104_OUT_NUM_PROTOCOLO. foi solicitado e em at\00E9 02 dias \00FAteis voc\00EA receber\00E1 as informa\00E7\00F5es para verifica\00E7\00E3o atrav\00E9s do WhatsApp cadastrado. Obrigado por utilizar nossos servi\00E7os.')
,p_internal_uid=>41912599796331400
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(161045429780373584)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC-CARREGA-DADOS'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select initcap(b.nome) nome',
',    (select NOME from RMS_ESPECIALIDADE where id = :P99_ESPECIALIDADE)',
',      replace(:P101_PERIODO, '':'', '', '') Periodo',
',      (select listagg (d.nome, '', '') within group (order by d.id)',
'          from VW_DIAS_SEMANA d',
'         where (instr('':''||:P101_DIA_SEMANA||'':'','':''||d.id||'':'')>0)) diaSemana',
',      (SELECT INITCAP(CC.NOME_CANAL_CONTATO) || '': '' || ',
'                       DECODE(:P101_ID_CANAL_CONTATO, ''11'',  :P101_OUTRO_TELEFONE, ',
'                                                      ''9'',  TELEFONE_FIXO, --:P101_DSP_TELEFONE_BENEFICIARIO, CHAMADO 29725 FABIO ROSARIO 26042024 ',
'                                                      ''10'', :P101_DSP_EMAIL_BENEFICIARIO, ',
'                                                      ''8'',  WHATSAPP,',
'                                                      ''15'', CELULAR)',
'          FROM CRM_CANAL_CONTATO CC',
'         WHERE CC.STATUS = 1',
'           AND CC.tIPO_CANAL_CONTATO = ''RETORNO''',
'           AND CC.ID_CANAL_CONTATO = :P101_ID_CANAL_CONTATO) formacontato',
',(SELECT LISTAGG(b.NOME, '', '') WITHIN GROUP (ORDER BY b.NOME) AS NOMES_SINTOMAS',
'  FROM CRM_AGENDAMENTO_TELECONSULTA c',
'  JOIN BNF_SINTOMA b ON '':'' || c.ID_SINTOMA || '':'' LIKE ''%:'' || b.ID || '':%''',
'    WHERE c.ID_CLIENTE_BENEFICIARIO = :P99_ID_BENEFICIARIO',
'    AND c.ID = (SELECT MAX(ID) FROM CRM_AGENDAMENTO_TELECONSULTA WHERE ID_CLIENTE_BENEFICIARIO = :P99_ID_BENEFICIARIO)) SINTOMA',
',(SELECT OUTROS_SINTOMAS',
'  FROM CRM_AGENDAMENTO_TELECONSULTA c',
'    WHERE c.ID_CLIENTE_BENEFICIARIO = :P99_ID_BENEFICIARIO',
'    AND c.ID = (SELECT MAX(ID) FROM CRM_AGENDAMENTO_TELECONSULTA WHERE ID_CLIENTE_BENEFICIARIO = :P99_ID_BENEFICIARIO)) INFO_ADICIONAL',
' into  :P104_NOME',
'      ,:P104_ESPECIALIDADE',
'      ,:P104_PERIODO',
'      ,:P104_MELHORDIA',
'      ,:P104_FORMACONTATO           ',
'      ,:P104_SINTOMA',
'      ,:P104_INFO_ADICIONAL',
'  from rms_cliente_beneficiario b',
' where b.id = :P99_ID_BENEFICIARIO;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>41912996577331401
);
wwv_flow_imp.component_end;
end;
/
