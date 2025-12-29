prompt --application/pages/page_00056
begin
--   Manifest
--     PAGE: 00056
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
 p_id=>56
,p_name=>unistr('RMS-PORTAL-BENE-Revis\00E3o dos dados Preenchidos')
,p_alias=>'SOLICITAR-AGENDAMENTO-PASSO-6'
,p_page_mode=>'MODAL'
,p_step_title=>'&P24_TITULO_PAGINA.'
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
 p_id=>wwv_flow_imp.id(273289597056799674)
,p_plug_name=>unistr('Revis\00E3o dos dados preenchidos')
,p_region_template_options=>'#DEFAULT#:t-Region--stacked:t-Region--scrollBody:margin-left-lg:margin-right-lg'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>40
,p_include_in_reg_disp_sel_yn=>'Y'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(418332936716307640)
,p_name=>'Arquivos Vinculados'
,p_parent_plug_id=>wwv_flow_imp.id(273289597056799674)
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
 p_id=>wwv_flow_imp.id(220522201663977037)
,p_query_column_id=>1
,p_column_alias=>'ID_ARQUIVO'
,p_column_display_sequence=>1
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(220522545430977038)
,p_query_column_id=>2
,p_column_alias=>'ARQUIVO'
,p_column_display_sequence=>4
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(220523003489977038)
,p_query_column_id=>3
,p_column_alias=>'NOME_ARQUIVO'
,p_column_display_sequence=>3
,p_column_heading=>'Nome Arquivo'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(220523340841977039)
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
 p_id=>wwv_flow_imp.id(220523780981977040)
,p_query_column_id=>5
,p_column_alias=>'MIMETYPE'
,p_column_display_sequence=>5
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(220524117118977040)
,p_query_column_id=>6
,p_column_alias=>'USUARIO'
,p_column_display_sequence=>6
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(220524523785977040)
,p_query_column_id=>7
,p_column_alias=>'DATA_CRIACAO'
,p_column_display_sequence=>7
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(220524909850977041)
,p_query_column_id=>8
,p_column_alias=>'SESSAO'
,p_column_display_sequence=>8
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(220525272192977041)
,p_query_column_id=>9
,p_column_alias=>'EXCLUIRSERVICO'
,p_column_display_sequence=>9
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(449091216059219413)
,p_plug_name=>'resumo'
,p_parent_plug_id=>wwv_flow_imp.id(273289597056799674)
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
 p_id=>wwv_flow_imp.id(442719819140216543)
,p_plug_name=>'Wizard Progress'
,p_region_template_options=>'#DEFAULT#:margin-bottom-md'
,p_component_template_options=>'t-WizardSteps--displayLabels'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>50
,p_plug_display_point=>'REGION_POSITION_01'
,p_list_id=>wwv_flow_imp.id(389635027779492893)
,p_plug_source_type=>'NATIVE_LIST'
,p_list_template_id=>wwv_flow_imp.id(401135012686715776)
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(442719882829216543)
,p_plug_name=>'Solicitar agendamento- Passo 5'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>30
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'TEXT',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(442720030306216543)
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
 p_id=>wwv_flow_imp.id(220535693848977051)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(442720030306216543)
,p_button_name=>'FINISH'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--iconLeft:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Solicitar agendamento'
,p_button_position=>'NEXT'
,p_button_alignment=>'RIGHT'
,p_button_redirect_url=>unistr('javascript:saveButtonMessage(''FINISH'',''Deseja realmente enviar a solicita\00E7\00E3o de agendamento?'');')
,p_icon_css_classes=>'fa-send-o'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(220536117849977052)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(442720030306216543)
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
 p_id=>wwv_flow_imp.id(220542139264977063)
,p_branch_name=>'BTN_ERRO_AO_CRIAR'
,p_branch_action=>'f?p=&APP_ID.:56:&SESSION.::&DEBUG.:RP,::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(220535693848977051)
,p_branch_sequence=>10
,p_branch_condition_type=>'FUNCTION_BODY'
,p_branch_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
' IF :P56_RETORNO = 0 THEN',
'  RETURN TRUE;',
' END IF;',
'END;'))
,p_branch_condition_text=>'PLSQL'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(220541741279977062)
,p_branch_name=>'BTN_SUCESSO_AO_CRIAR'
,p_branch_action=>'f?p=&APP_ID.:3:&SESSION.::&DEBUG.:RP,3::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(220535693848977051)
,p_branch_sequence=>20
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(220541396480977062)
,p_branch_name=>'Go To Page 28'
,p_branch_action=>'f?p=&APP_ID.:28:&SESSION.::&DEBUG.::P26_ID_BENEFICIARIO:&P56_ID_BENEFICIARIO.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'BEFORE_VALIDATION'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(220536117849977052)
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(135715997028407425)
,p_name=>'P56_LABEL_VALOR'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(449091216059219413)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(135716106023407426)
,p_name=>'P56_VALOR_SUJEITO_ALTERACAO'
,p_item_sequence=>130
,p_item_plug_id=>wwv_flow_imp.id(449091216059219413)
,p_prompt=>unistr('<h3>*Sujeito a altera\00E7\00E3o</h3>')
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_colspan=>3
,p_grid_column=>6
,p_display_when=>'P50_TIPO'
,p_display_when2=>'1'
,p_display_when_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_field_template=>wwv_flow_imp.id(401136623207715780)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220226622206076069)
,p_name=>'P56_NOME'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(449091216059219413)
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
 p_id=>wwv_flow_imp.id(220226708334076070)
,p_name=>'P56_ESPECIALIDADE'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(449091216059219413)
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
 p_id=>wwv_flow_imp.id(220226763429076071)
,p_name=>'P56_PERIODO'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(449091216059219413)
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
 p_id=>wwv_flow_imp.id(220226833323076072)
,p_name=>'P56_MELHORDIA'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(449091216059219413)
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
 p_id=>wwv_flow_imp.id(220227016727076073)
,p_name=>'P56_CLINICA'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(449091216059219413)
,p_prompt=>unistr('Cl\00EDnica:')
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
 p_id=>wwv_flow_imp.id(220227123468076074)
,p_name=>'P56_ENDERECO'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(449091216059219413)
,p_prompt=>unistr('Endere\00E7o:')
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
 p_id=>wwv_flow_imp.id(220526764947977043)
,p_name=>'P56_ID'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(449091216059219413)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220527184717977044)
,p_name=>'P56_NUM_PROTOCOLO'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(449091216059219413)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220527613168977044)
,p_name=>'P56_OUT_NUM_PROTOCOLO'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(449091216059219413)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220534627532977051)
,p_name=>'P56_ID_BENEFICIARIO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(442719882829216543)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220545566979035925)
,p_name=>'P56_FORMACONTATO'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(449091216059219413)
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
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220545632579035926)
,p_name=>'P56_VALORRMS'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(449091216059219413)
,p_prompt=>'&P56_LABEL_VALOR.'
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
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(220538045592977054)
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
'   SELECT ESPE.ID,',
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
'      AND ESPE.STATUS           = ''A'';',
' ',
' BEGIN',
'  PKG_CRM_PROTOCOLO.PRC_CRIA_PROTOCOLO_V2(P_ID_CANAL_CONTATO             => 3,',
'                                          P_ID_TIPO_SOLICITACAO          => V_TIPO_SOLICITACAO_CATEGORIA,',
'                                          P_ID_EMPRESA                   => 1,',
'                                          P_ID_CLIENTE_BENEFICIARIO      => :P24_ID_BENEFICIARIO,',
'                                          P_COMENTARIO                   => :P28_OBSERVACAO|| CASE WHEN :P26_OUTRO_TELEFONE IS NOT NULL THEN ''. Outro telefone informado: ''||:P26_OUTRO_TELEFONE END,',
'                                          P_ID_CANAL_CONTATO_RETORNO     => :P26_ID_CANAL_CONTATO,',
'                                          P_PREFERENCIA_HORARIO_RETORNO  => :P26_PERIODO,',
'                                          P_PREFERENCIA_DIA_RETORNO      => :P26_DIA_SEMANA,',
'                                          P_ID_CRM_STATUS                => 5,',
'                                          P_USUARIO_CRIACAO              => :GLOBAL_APP_USER,',
'                                          P_ID_ESPECIALIDADE             => V_ID_ESPECIALIDADE,',
'                                          P_ID_ESPECIALIDADE_CATEGORIA   => V_ID_ESPECIALIDADE_CATEGORIA,',
'                                          P_PROFISSIONAL_SEXO_SOLICITADO => :P26_PROFISSIONAL_SEXO_SOLICITADO,',
'                                          P_SINTOMAS                     => :P25_SINTOMAS,',
'                                          P_DIA_SEMANA_SOLICITADO        => :P26_DIA_SEMANA,',
'                                          P_PERIODO_SOLICITADO           => :P26_PERIODO,',
'                                          PO_ID_PROTOCOLO                => :P56_ID);',
'  EXCEPTION WHEN OTHERS THEN',
'   apex_error.add_error(p_message => SQLERRM, p_display_location => apex_error.c_inline_in_notification);',
'  END;',
'    ',
'  BEGIN',
'   PKG_CRM_PROTOCOLO.PRC_CRIA_TRANSACAO_V2(P_ID_TIPO_SOLICITACAO           => V_TIPO_SOLICITACAO_CATEGORIA,',
'                                           P_ID_PROTOCOLO                  => :P56_ID,',
'                                           P_SINTOMAS                      => :P25_SINTOMAS,',
'                                           P_UF_SOLICITADO                 => NVL(:P24_UF,:P24_DSP_UF),',
'                                           P_CIDADE_SOLICITADO             => NVL(:P24_CIDADE,:P24_DSP_CIDADE),',
'                                           P_BAIRRO_SOLICITADO             => :P24_BAIRRO,',
'                                           P_COMENTARIO_PACIENTE           => :P28_OBSERVACAO,',
'                                           P_COMENTARIO_INTERNO            => :P25_OUTROS_SINTOMAS,',
'                                           P_ID_CRM_STATUS                 => 1,',
'                                           PO_ID_PROTOCOLO_TRANSACAO       => V_ID_PROTOCOLO_TRANSACAO);',
'   EXCEPTION WHEN OTHERS THEN',
unistr('    apex_error.add_error(p_message => ''N\00E3o foi poss\00EDvel criar a movimenta\00E7\00E3o, por favor verifique o erro ''|| SQLERRM, p_display_location => apex_error.c_inline_in_notification);'),
'   END;',
'   ',
'   --PROCESSO PARA GRAVAR O PRESTADOR SELECIONADO',
'   IF :P24_ID_PRESTADOR_ESPECIALIDADE IS NOT NULL THEN',
'    BEGIN',
'     INSERT INTO CRM_TRANSACAO_PRESTADORES(ID_TRANSACAO_PRESTADORES,',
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
'    EXCEPTION WHEN OTHERS THEN',
unistr('     apex_error.add_error(p_message => ''N\00E3o foi poss\00EDvel vincular o Prestador, por favor verifique o erro ''|| SQLERRM, p_display_location => apex_error.c_inline_in_notification);'),
'    END;',
'   END IF;',
'   ',
'	--PROCESSO PARA GRAVAR ARQUIVO NO PROTOCOLO ',
'	DECLARE',
'	 V_EXISTE NUMBER;',
'	BEGIN',
'	',
'     BEGIN',
'	  SELECT COUNT(1)',
'		INTO V_EXISTE',
'		FROM RMS_PORTA_ARQUIVO_TEMP ',
'	   WHERE USUARIO = :GLOBAL_APP_USER ',
'		 AND SESSAO = :APP_SESSION;',
'     EXCEPTION WHEN OTHERS THEN',
unistr('	  apex_error.add_error(p_message => ''N\00E3o foi poss\00EDvel carregar os arquivos, por favor verifique o erro ''|| SQLERRM, p_display_location => apex_error.c_inline_in_notification);'),
'	 END;',
'',
'	 IF V_EXISTE > 0 THEN',
'	  ',
'      FOR x IN (SELECT * ',
'                  FROM RMS_PORTA_ARQUIVO_TEMP ',
'                 WHERE USUARIO = :GLOBAL_APP_USER ',
'                   AND SESSAO = :APP_SESSION) LOOP',
'',
'        V_CONTADOR := V_CONTADOR + 1;',
'		',
'        INSERT INTO CRM_ARQUIVO(ID_ARQUIVO,',
'								NOME_ARQUIVO,',
'								ARQUIVO,',
'								ID_ARQUIVO_TIPO,',
'								MIMETYPE,',
'								ID_PROTOCOLO_TRANSACAO,',
'								STATUS,',
'								DATA_CRIACAO,',
'								USUARIO_CRIACAO,',
'                                DESCRICAO_ARQUIVO)',
'                         VALUES(CRM_ARQUIVO_SEQ.NEXTVAL,',
'								x.NOME_ARQUIVO,',
'								x.ARQUIVO,',
'								x.ID_ARQUIVO_TIPO,',
'								x.MIMETYPE,',
'								V_ID_PROTOCOLO_TRANSACAO,',
'								''1'',',
'								SYSDATE,',
'								x.USUARIO,',
'                                ''Pedido_Anexo_''||V_CONTADOR);',
'      END LOOP;',
'      ',
'      /*APAGA TABELA TEMPORARIA*/',
'      BEGIN',
'       DELETE RMS_PORTA_ARQUIVO_TEMP ',
'        WHERE USUARIO = :GLOBAL_APP_USER ',
'          AND SESSAO = :APP_SESSION;',
'      EXCEPTION WHEN OTHERS THEN',
'       apex_error.add_error(p_message => ''Ocorreu um erro ao enviar os arquivos, por favor verifique o erro ''|| SQLERRM, p_display_location => apex_error.c_inline_in_notification);',
'      END;             ',
'	 END IF;       ',
'	END;',
'   ',
'   IF :P56_ID IS NOT NULL THEN',
'    SELECT NUMERO_PROTOCOLO',
'      INTO :P56_OUT_NUM_PROTOCOLO',
'      FROM CRM_PROTOCOLO',
'     WHERE ID_PROTOCOLO = :P56_ID;',
'   END IF;',
'',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(220535693848977051)
,p_process_success_message=>unistr('Solicita\00E7\00E3o enviada com sucesso! Em at\00E9 02 dias \00FAteis voc\00EA ir\00E1 receber uma notifica\00E7\00E3o via WhatsApp para confirma\00E7\00E3o do agendamento!<br>Protocolo: &P56_OUT_NUM_PROTOCOLO.')
,p_internal_uid=>101405612389934871
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(220545957381035929)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC-CARREGA-DADOS'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select initcap(b.nome) nome',
',      :P24_ESPECIALIDADE',
',      replace(:P26_PERIODO, '':'', '', '') Periodo',
',      (select listagg (d.nome, '', '') within group (order by d.id)',
'          from VW_DIAS_SEMANA d',
'         where (instr('':''||:P26_DIA_SEMANA||'':'','':''||d.id||'':'')>0)) diaSemana',
',      :P52_PRESTADOR',
',      :P52_ENDERECO',
',      (SELECT INITCAP(CC.NOME_CANAL_CONTATO) || '': '' || ',
'                       DECODE(:P26_ID_CANAL_CONTATO, ''11'',  :P26_OUTRO_TELEFONE, ',
unistr('                                                      ''9'',  TELEFONE_FIXO, --:P26_DSP_TELEFONE_BENEFICIARIO, DEMANDA 29725 F\00C1BIO ROSARIO 26/04/2024'),
'                                                      ''10'', :P26_DSP_EMAIL_BENEFICIARIO, ',
'                                                      ''8'',  WHATSAPP,',
'                                                      ''15'', CELULAR)',
'          FROM CRM_CANAL_CONTATO CC',
'         WHERE CC.STATUS = 1',
'           AND CC.tIPO_CANAL_CONTATO = ''RETORNO''',
'           AND CC.ID_CANAL_CONTATO = :P26_ID_CANAL_CONTATO) formacontato',
',      :P52_VALOR_RMS',
'--',
' into  :P56_NOME',
'      ,:P56_ESPECIALIDADE',
'      ,:P56_PERIODO',
'      ,:P56_MELHORDIA',
'      ,:P56_CLINICA',
'      ,:P56_ENDERECO',
'      ,:P56_FORMACONTATO',
'      ,:P56_VALORRMS           ',
'  from rms_cliente_beneficiario b',
' where b.id = :P24_ID_BENEFICIARIO;',
'',
'',
' BEGIN',
'    IF :P50_TIPO = 1 THEN',
'        IF :P50_TIPO_CATEGORIA = 25 THEN',
'            :P56_LABEL_VALOR := ''Valor RMS a partir de'';',
'        ELSE ',
'            :P56_LABEL_VALOR := ''Valor RMS'';',
'        END IF;',
'    ELSE',
'        :P56_LABEL_VALOR := ''Valor RMS a partir de'';',
'    END IF;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>101413524177993746
);
wwv_flow_imp.component_end;
end;
/
