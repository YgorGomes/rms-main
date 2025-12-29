prompt --application/pages/page_00080
begin
--   Manifest
--     PAGE: 00080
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
 p_id=>80
,p_name=>'Fazer upload de arquivo'
,p_alias=>'FAZER-UPLOAD-DE-ARQUIVO'
,p_page_mode=>'MODAL'
,p_step_title=>'Fazer upload de arquivo'
,p_autocomplete_on_off=>'OFF'
,p_page_template_options=>'#DEFAULT#'
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(264983965353603540)
,p_plug_name=>'GRID'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader js-removeLandmark:t-Region--noBorder:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_include_in_reg_disp_sel_yn=>'Y'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(163536920294134652)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(264983965353603540)
,p_button_name=>'SALVAR'
,p_button_static_id=>'btnsalvararquivo'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--success:t-Button--iconLeft:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Salvar'
,p_button_position=>'TOP'
,p_button_alignment=>'RIGHT'
,p_icon_css_classes=>'fa-save'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(163537598753134662)
,p_name=>'P80_ARQUIVO'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(264983965353603540)
,p_prompt=>'Arquivo'
,p_display_as=>'NATIVE_FILE'
,p_cSize=>30
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'allow_multiple_files', 'N',
  'display_as', 'DROPZONE_BLOCK',
  'dropzone_description', 'Clique aqui ou arraste o arquivo',
  'purge_file_at', 'SESSION',
  'storage_type', 'APEX_APPLICATION_TEMP_FILES')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(163538008342134668)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_SALVAR_ARQUIVOS'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
' V_SALA NUMBER;',
'--',
'BEGIN',
'   --',
'    SELECT ID INTO V_SALA',
'      FROM RMS_TELETRIAGEM',
'     WHERE NOME_SALA = :P_URL_SALA;',
'   --',
'    FOR X IN (SELECT F.NAME',
'                , F.MIME_TYPE',
'                , F.BLOB_CONTENT',
'                FROM APEX_APPLICATION_TEMP_FILES F) LOOP',
'    --',
'    INSERT INTO RMS_TELETRIAGEM_ARQUIVO',
'            VALUES (RMS_TELETRIAGEM_ARQUIVO_SEQ.NEXTVAL',
'                    ,''PACIENTE''',
'                    ,V_SALA',
'                    ,X.NAME',
'                    ,X.MIME_TYPE',
'                    ,X.BLOB_CONTENT);',
'    --',
'    DELETE FROM APEX_APPLICATION_TEMP_FILES;',
'    END LOOP;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(163536920294134652)
,p_internal_uid=>44405575139092485
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(163538335011134669)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'PRC_VOLTAR'
,p_attribute_02=>'N'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(163536920294134652)
,p_internal_uid=>44405901808092486
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(163538752679134669)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_EXCLUIR_TEMP'
,p_process_sql_clob=>'DELETE FROM APEX_APPLICATION_TEMP_FILES;'
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>44406319476092486
);
wwv_flow_imp.component_end;
end;
/
