prompt --application/pages/page_00033
begin
--   Manifest
--     PAGE: 00033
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
 p_id=>33
,p_name=>'RMS-FORMULARIO ARQUIVOS'
,p_alias=>'PNB-FORMULARIO-ARQUIVOS'
,p_page_mode=>'MODAL'
,p_step_title=>'PNB-FORMULARIO ARQUIVOS'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>'var htmldb_delete_message=''"DELETE_CONFIRM_MSG"'';'
,p_step_template=>wwv_flow_imp.id(401043125721715713)
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'02'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(422183632564584342)
,p_plug_name=>'CRM-FORMULARIO ARQUIVOS'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>10
,p_query_type=>'TABLE'
,p_query_table=>'CRM_ARQUIVO'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(422193181462584364)
,p_plug_name=>'Buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401049327609715723)
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_03'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'TEXT',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(368326488197650937)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(422193181462584364)
,p_button_name=>'CANCEL'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Voltar'
,p_button_position=>'CLOSE'
,p_button_alignment=>'RIGHT'
,p_button_redirect_url=>'f?p=&APP_ID.:28:&SESSION.::&DEBUG.:33::'
,p_icon_css_classes=>'fa-long-arrow-left'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(368326093125650937)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(422193181462584364)
,p_button_name=>'SAVE'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Alterar Dados do Arquivo'
,p_button_position=>'NEXT'
,p_button_alignment=>'RIGHT'
,p_button_condition=>'P33_ID_ARQUIVO'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_icon_css_classes=>'fa fa-save'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(368325728512650936)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(422193181462584364)
,p_button_name=>'CREATE'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Gravar Arquivo'
,p_button_position=>'NEXT'
,p_button_alignment=>'RIGHT'
,p_button_condition=>'P33_ID_ARQUIVO'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_icon_css_classes=>'fa fa-save'
,p_database_action=>'INSERT'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(368319346931650927)
,p_name=>'P33_ID_PROTOCOLO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(422183632564584342)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(368319761886650929)
,p_name=>'P33_ID_ARQUIVO'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(422183632564584342)
,p_item_source_plug_id=>wwv_flow_imp.id(422183632564584342)
,p_source=>'ID_ARQUIVO'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(368320205691650929)
,p_name=>'P33_ID_PROTOCOLO_TRANSACAO'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(422183632564584342)
,p_item_source_plug_id=>wwv_flow_imp.id(422183632564584342)
,p_source=>'ID_PROTOCOLO_TRANSACAO'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(368320543792650930)
,p_name=>'P33_NOME_ARQUIVO'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(422183632564584342)
,p_item_source_plug_id=>wwv_flow_imp.id(422183632564584342)
,p_source=>'NOME_ARQUIVO'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(368320941380650930)
,p_name=>'P33_MIMETYPE'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(422183632564584342)
,p_item_source_plug_id=>wwv_flow_imp.id(422183632564584342)
,p_source=>'MIMETYPE'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(368321425449650930)
,p_name=>'P33_ARQUIVO'
,p_source_data_type=>'BLOB'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(422183632564584342)
,p_item_source_plug_id=>wwv_flow_imp.id(422183632564584342)
,p_prompt=>'Arquivo'
,p_source=>'ARQUIVO'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_FILE'
,p_cSize=>60
,p_cMaxlength=>255
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'content_disposition', 'attachment',
  'display_as', 'INLINE',
  'display_download_link', 'Y',
  'filename_column', 'NOME_ARQUIVO',
  'mime_type_column', 'MIMETYPE',
  'storage_type', 'DB_COLUMN')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(368321774978650930)
,p_name=>'P33_ID_ARQUIVO_TIPO'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(422183632564584342)
,p_item_source_plug_id=>wwv_flow_imp.id(422183632564584342)
,p_prompt=>'Tipo'
,p_source=>'ID_ARQUIVO_TIPO'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select nome_arquivo_tipo, id_arquivo_tipo ',
'  from crm_tipo_arquivo',
'order by 1'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Selecione - '
,p_cHeight=>1
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(368322145190650931)
,p_name=>'P33_STATUS'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(422183632564584342)
,p_item_source_plug_id=>wwv_flow_imp.id(422183632564584342)
,p_item_default=>'1'
,p_prompt=>'Status'
,p_source=>'STATUS'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cHeight=>1
,p_begin_on_new_line=>'N'
,p_display_when=>'P33_ID_ARQUIVO'
,p_display_when_type=>'ITEM_IS_NOT_NULL'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'NONE',
  'subtype', 'TEXT',
  'trim_spaces', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(368322553669650932)
,p_name=>'P33_DESCRICAO_ARQUIVO'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(422183632564584342)
,p_item_source_plug_id=>wwv_flow_imp.id(422183632564584342)
,p_prompt=>'Descricao Arquivo'
,p_source=>'DESCRICAO_ARQUIVO'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>60
,p_cMaxlength=>400
,p_cHeight=>4
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(368322945723650932)
,p_name=>'P33_DATA_CRIACAO'
,p_source_data_type=>'TIMESTAMP'
,p_item_sequence=>130
,p_item_plug_id=>wwv_flow_imp.id(422183632564584342)
,p_item_source_plug_id=>wwv_flow_imp.id(422183632564584342)
,p_source=>'DATA_CRIACAO'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(368323413863650932)
,p_name=>'P33_USUARIO_CRIACAO'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>140
,p_item_plug_id=>wwv_flow_imp.id(422183632564584342)
,p_item_source_plug_id=>wwv_flow_imp.id(422183632564584342)
,p_source=>'USUARIO_CRIACAO'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(368323768018650933)
,p_name=>'P33_DATA_ALTERACAO'
,p_source_data_type=>'TIMESTAMP'
,p_item_sequence=>150
,p_item_plug_id=>wwv_flow_imp.id(422183632564584342)
,p_item_source_plug_id=>wwv_flow_imp.id(422183632564584342)
,p_item_default=>'SYSDATE'
,p_item_default_type=>'EXPRESSION'
,p_item_default_language=>'PLSQL'
,p_source=>'DATA_ALTERACAO'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(368324181993650933)
,p_name=>'P33_USUARIO_ALTERACAO'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>160
,p_item_plug_id=>wwv_flow_imp.id(422183632564584342)
,p_item_source_plug_id=>wwv_flow_imp.id(422183632564584342)
,p_item_default=>':GLOBAL_APP_USER'
,p_item_default_type=>'EXPRESSION'
,p_item_default_language=>'PLSQL'
,p_source=>'USUARIO_ALTERACAO'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_computation(
 p_id=>wwv_flow_imp.id(368330558466650950)
,p_computation_sequence=>10
,p_computation_item=>'P33_ID_PROTOCOLO_TRANSACAO'
,p_computation_type=>'QUERY'
,p_computation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'  select prtr.id_protocolo_transacao',
'    from crm_protocolo_transacao prtr, crm_protocolo prot ',
'   where prtr.id_protocolo = prot.id_protocolo',
'     and prot.id_protocolo = :P33_ID_PROTOCOLO',
'     and prtr.data_fechamento is null'))
,p_compute_when=>'P33_ID_PROTOCOLO_TRANSACAO'
,p_compute_when_type=>'ITEM_IS_NULL'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(368330951778650951)
,p_validation_name=>'P33_DATA_CRIACAO must be timestamp'
,p_validation_sequence=>80
,p_validation=>'P33_DATA_CRIACAO'
,p_validation_type=>'ITEM_IS_TIMESTAMP'
,p_error_message=>'#LABEL# must be a valid timestamp.'
,p_associated_item=>wwv_flow_imp.id(368322945723650932)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(368331339963650952)
,p_validation_name=>'P33_DATA_ALTERACAO must be timestamp'
,p_validation_sequence=>100
,p_validation=>'P33_DATA_ALTERACAO'
,p_validation_type=>'ITEM_IS_TIMESTAMP'
,p_error_message=>'#LABEL# must be a valid timestamp.'
,p_associated_item=>wwv_flow_imp.id(368323768018650933)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(368331780378650952)
,p_validation_name=>'VLD_P33_ARQUIVO '
,p_validation_sequence=>110
,p_validation=>'P33_ARQUIVO'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Campo Obrigat\00F3rio')
,p_when_button_pressed=>wwv_flow_imp.id(368325728512650936)
,p_associated_item=>wwv_flow_imp.id(368321425449650930)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(368332140010650952)
,p_validation_name=>'VLD_P33_ID_ARQUIVO_TIPO'
,p_validation_sequence=>120
,p_validation=>'P33_ID_ARQUIVO_TIPO'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Campo Obrigat\00F3rio')
,p_associated_item=>wwv_flow_imp.id(368321774978650930)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(368332532260650952)
,p_process_sequence=>1
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC-GET-PK'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'',
'IF :P33_ID_ARQUIVO IS NULL THEN',
'',
'SELECT CRM_ARQUIVO_SEQ.nextval',
'  into :P33_ID_ARQUIVO ',
'  from dual;',
'    ',
'    ',
':P33_DATA_CRIACAO    := SYSDATE;',
':P33_USUARIO_CRIACAO := :GLOBAL_APP_USER;',
'',
'END IF;',
'',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(368325728512650936)
,p_internal_uid=>249200099057608769
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(368324978218650935)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(422183632564584342)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'PRC-Process form-ARQUIVOS'
,p_attribute_01=>'REGION_SOURCE'
,p_attribute_05=>'Y'
,p_attribute_06=>'Y'
,p_attribute_08=>'Y'
,p_process_error_message=>'Erro. #SQLERRM#'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE, SAVE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_process_success_message=>'Arquivo gravado com Sucesso'
,p_internal_uid=>249192545015608752
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(368332899716650952)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'PRC-CLOSE-DIALOG'
,p_attribute_02=>'N'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>249200466513608769
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(368324612345650934)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(422183632564584342)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form CRM-FORMULARIO ARQUIVOS'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>249192179142608751
);
wwv_flow_imp.component_end;
end;
/
