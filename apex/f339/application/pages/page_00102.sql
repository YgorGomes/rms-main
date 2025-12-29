prompt --application/pages/page_00102
begin
--   Manifest
--     PAGE: 00102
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
 p_id=>102
,p_name=>unistr('RMS-PORTAL-BENE-Solicitar or\00E7amento - Passo 4')
,p_alias=>unistr('RMS-PORTAL-BENE-SOLICITAR-OR\00C7AMENTO-PASSO-4')
,p_page_mode=>'MODAL'
,p_step_title=>unistr('Solicitar Or\00E7amento ')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(401043125721715713)
,p_page_template_options=>'#DEFAULT#'
,p_dialog_height=>'400'
,p_page_component_map=>'02'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(262108298936393259)
,p_plug_name=>unistr('Or\00E7amento')
,p_region_template_options=>'#DEFAULT#:t-Region--stacked:t-Region--scrollBody:margin-left-lg:margin-right-lg'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>40
,p_include_in_reg_disp_sel_yn=>'Y'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(262108376718393260)
,p_plug_name=>unistr('observa\00E7\00E3o')
,p_parent_plug_id=>wwv_flow_imp.id(262108298936393259)
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--noBorder:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>70
,p_plug_display_point=>'SUB_REGIONS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(407151638595901225)
,p_name=>'Arquivos Vinculados'
,p_parent_plug_id=>wwv_flow_imp.id(262108298936393259)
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
 p_id=>wwv_flow_imp.id(161018532930359381)
,p_query_column_id=>1
,p_column_alias=>'ID_ARQUIVO'
,p_column_display_sequence=>1
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(161018912728359382)
,p_query_column_id=>2
,p_column_alias=>'ARQUIVO'
,p_column_display_sequence=>4
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(161019283445359383)
,p_query_column_id=>3
,p_column_alias=>'NOME_ARQUIVO'
,p_column_display_sequence=>3
,p_column_heading=>'Nome Arquivo'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(161019692755359383)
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
 p_id=>wwv_flow_imp.id(161020104514359384)
,p_query_column_id=>5
,p_column_alias=>'MIMETYPE'
,p_column_display_sequence=>5
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(161020450352359386)
,p_query_column_id=>6
,p_column_alias=>'USUARIO'
,p_column_display_sequence=>6
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(161020867986359386)
,p_query_column_id=>7
,p_column_alias=>'DATA_CRIACAO'
,p_column_display_sequence=>7
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(161021332069359387)
,p_query_column_id=>8
,p_column_alias=>'SESSAO'
,p_column_display_sequence=>8
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(161021691405359387)
,p_query_column_id=>9
,p_column_alias=>'EXCLUIRSERVICO'
,p_column_display_sequence=>9
,p_column_heading=>'Excluir'
,p_column_format=>'PCT_GRAPH:::'
,p_column_alignment=>'CENTER'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(437909917938812998)
,p_plug_name=>unistr('Em caso de solicita\00E7\00E3o de exames necess\00E1rio anexar pedido m\00E9dico')
,p_region_name=>'subTitle'
,p_parent_plug_id=>wwv_flow_imp.id(262108298936393259)
,p_region_template_options=>'#DEFAULT#:t-Region--noUI:t-Region--scrollBody:margin-left-sm:margin-right-sm'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>50
,p_plug_display_point=>'SUB_REGIONS'
,p_query_type=>'TABLE'
,p_query_table=>'RMS_PORTA_ARQUIVO_TEMP'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_edit_row_operations_column=>'ID_ARQUIVO'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_plug_display_condition_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_plug_display_when_condition=>'P50_TIPO'
,p_plug_display_when_cond2=>'2'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(431538521019810128)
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
 p_id=>wwv_flow_imp.id(431538584708810128)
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
 p_id=>wwv_flow_imp.id(431538732185810128)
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
 p_id=>wwv_flow_imp.id(161016589713359379)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(431538732185810128)
,p_button_name=>'proximo'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--iconRight:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Proximo'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'RIGHT'
,p_icon_css_classes=>'fa-arrow-right'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(161022755726359390)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(437909917938812998)
,p_button_name=>'CREATE'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--iconLeft:t-Button--hoverIconPush:t-Button--gapTop'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Salvar anexo'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'RIGHT'
,p_icon_css_classes=>'fa-save'
,p_database_action=>'INSERT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(161016205164359378)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(431538732185810128)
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
 p_id=>wwv_flow_imp.id(161033481295359403)
,p_branch_name=>'BTN_SUCESSO_AO_CRIAR'
,p_branch_action=>'f?p=&APP_ID.:102:&SESSION.::&DEBUG.:RP,3::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(161022755726359390)
,p_branch_sequence=>20
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(161032650427359403)
,p_branch_name=>'BTN_PROXIMO_104'
,p_branch_action=>'f?p=&APP_ID.:104:&SESSION.::&DEBUG.::P104_ID_BENEFICIARIO:&P102_ID_BENEFICIARIO.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(161016589713359379)
,p_branch_sequence=>30
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(161033091096359403)
,p_branch_name=>'Go To Page 101'
,p_branch_action=>'f?p=&APP_ID.:101:&SESSION.::&DEBUG.::P101_ID_BENEFICIARIO:&P102_ID_BENEFICIARIO.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'BEFORE_VALIDATION'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(161016205164359378)
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(262111808245393265)
,p_name=>'P102_OBSERVACAO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(262108376718393260)
,p_prompt=>unistr('Possui alguma informa\00E7\00E3o adicional referente a sua solicita\00E7\00E3o? Caso tenha, preencha abaixo:')
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cHeight=>3
,p_field_template=>wwv_flow_imp.id(401136623207715780)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--stretchInputs'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(373287738490674440)
,p_name=>'P102_ID_ARQUIVO_EXCLUSAO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(407151638595901225)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(383852641864656102)
,p_name=>'P102_ID_ARQUIVO'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_item_sequence=>130
,p_item_plug_id=>wwv_flow_imp.id(437909917938812998)
,p_item_source_plug_id=>wwv_flow_imp.id(437909917938812998)
,p_source=>'ID_ARQUIVO'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(407162181472901259)
,p_name=>'P102_OUT_NUM_PROTOCOLO'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(437909917938812998)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(407162216171901260)
,p_name=>'P102_ID'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(437909917938812998)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(407162382535901261)
,p_name=>'P102_NUM_PROTOCOLO'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(437909917938812998)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(410441378491255383)
,p_name=>'P102_ID_ARQUIVO_TIPO'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(437909917938812998)
,p_item_source_plug_id=>wwv_flow_imp.id(437909917938812998)
,p_prompt=>'Tipo de arquivo'
,p_source=>'ID_ARQUIVO_TIPO'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select nome_arquivo_tipo, id_arquivo_tipo ',
'  from crm_tipo_arquivo',
' where id_arquivo_tipo != 5',
'order by 1'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Selecione -'
,p_cHeight=>1
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#:margin-top-sm'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(410441779129255384)
,p_name=>'P102_ARQUIVO'
,p_source_data_type=>'BLOB'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(437909917938812998)
,p_item_source_plug_id=>wwv_flow_imp.id(437909917938812998)
,p_source=>'ARQUIVO'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_FILE'
,p_cSize=>60
,p_cMaxlength=>255
,p_tag_attributes=>'style="padding:27px;"'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--large'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'content_disposition', 'attachment',
  'display_as', 'DROPZONE_BLOCK',
  'display_download_link', 'Y',
  'dropzone_description', 'Selecione um arquivo ou solte um aqui',
  'dropzone_title', 'Arrastar e Soltar',
  'filename_column', 'NOME_ARQUIVO',
  'mime_type_column', 'MIMETYPE',
  'storage_type', 'DB_COLUMN')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(410442099618255384)
,p_name=>'P102_NOME_ARQUIVO'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(437909917938812998)
,p_item_source_plug_id=>wwv_flow_imp.id(437909917938812998)
,p_source=>'NOME_ARQUIVO'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(410442486988255385)
,p_name=>'P102_MIMETYPE'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(437909917938812998)
,p_item_source_plug_id=>wwv_flow_imp.id(437909917938812998)
,p_source=>'MIMETYPE'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(410442927971255385)
,p_name=>'P102_USUARIO'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(437909917938812998)
,p_item_source_plug_id=>wwv_flow_imp.id(437909917938812998)
,p_source=>'USUARIO'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(410443324105255385)
,p_name=>'P102_DATA_CRIACAO'
,p_source_data_type=>'TIMESTAMP'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(437909917938812998)
,p_item_source_plug_id=>wwv_flow_imp.id(437909917938812998)
,p_source=>'DATA_CRIACAO'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(410443690597255385)
,p_name=>'P102_SESSAO'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(437909917938812998)
,p_item_source_plug_id=>wwv_flow_imp.id(437909917938812998)
,p_source=>'SESSAO'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(431541313064810142)
,p_name=>'P102_ID_BENEFICIARIO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(431538584708810128)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(161029630002359399)
,p_validation_name=>'VAL_ARQUIVO'
,p_validation_sequence=>10
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'VCOUNT NUMBER;',
'BEGIN',
'SELECT COUNT(1) INTO VCOUNT',
'  FROM RMS_PORTA_ARQUIVO_TEMP',
' WHERE to_char(SESSAO) = to_char(:APP_SESSION);',
'IF :P50_TIPO  = 2 AND VCOUNT = 0',
' THEN',
'  RETURN FALSE;',
' ELSE',
'  RETURN TRUE;',
'END IF;',
'END;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>unistr('Para prosseguir, favor salvar o documento/foto pertinente a sua solicita\00E7\00E3o de Exame.')
,p_when_button_pressed=>wwv_flow_imp.id(161016589713359379)
,p_associated_item=>wwv_flow_imp.id(383852641864656102)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(161029966434359400)
,p_validation_name=>'VAL_CAMPO_ARQUIVO'
,p_validation_sequence=>20
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF (:P102_ARQUIVO IS NOT NULL AND :P102_ID_ARQUIVO_TIPO IS NULL) OR (:P102_ARQUIVO IS NULL AND :P102_ID_ARQUIVO_TIPO IS NOT NULL)',
' THEN',
'   RETURN FALSE;',
' ELSE',
'   RETURN TRUE;',
'END IF;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>unistr('VOC\00CA PRECISA INFORMAR O TIPO DE ARQUIVO E FAZER O UPLOAD DO ARQUIVO!')
,p_when_button_pressed=>wwv_flow_imp.id(161022755726359390)
,p_associated_item=>wwv_flow_imp.id(410441378491255383)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(161030637072359400)
,p_name=>'AD_EXCLUIR_TEMP'
,p_event_sequence=>20
,p_triggering_element_type=>'JQUERY_SELECTOR'
,p_triggering_element=>'.excluirArquivo'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(161032198303359402)
,p_event_id=>wwv_flow_imp.id(161030637072359400)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'$("#P102_ID_ARQUIVO_EXCLUSAO").val($(this.triggeringElement).attr(''alt''));'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(161031214515359400)
,p_event_id=>wwv_flow_imp.id(161030637072359400)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_EXECUTE_PLSQL_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'',
' DELETE RMS_PORTA_ARQUIVO_TEMP',
'  WHERE ID_ARQUIVO = :P102_ID_ARQUIVO_EXCLUSAO;',
'',
'END;'))
,p_attribute_02=>'P102_ID_ARQUIVO_EXCLUSAO'
,p_attribute_03=>'P102_ID_ARQUIVO_EXCLUSAO'
,p_attribute_04=>'N'
,p_attribute_05=>'PLSQL'
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(161031709678359402)
,p_event_id=>wwv_flow_imp.id(161030637072359400)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(407151638595901225)
,p_attribute_01=>'N'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(161030252177359400)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_GET_ARQUIVO'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'  :P102_USUARIO      := :GLOBAL_APP_USER;',
'  :P102_DATA_CRIACAO := SYSDATE;',
'  :P102_SESSAO       := :APP_SESSION;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(161022755726359390)
,p_internal_uid=>41897818974317217
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(161028937387359398)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(437909917938812998)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'PRC_GRAVA_ARQUIVOS_TEMP'
,p_attribute_01=>'REGION_SOURCE'
,p_attribute_05=>'Y'
,p_attribute_06=>'Y'
,p_attribute_08=>'Y'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(161022755726359390)
,p_process_when=>'P102_ID_ARQUIVO_TIPO'
,p_process_when_type=>'ITEM_IS_NOT_NULL'
,p_process_success_message=>'Anexo adicionado!'
,p_internal_uid=>41896504184317215
);
wwv_flow_imp.component_end;
end;
/
