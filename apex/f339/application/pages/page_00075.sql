prompt --application/pages/page_00075
begin
--   Manifest
--     PAGE: 00075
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
 p_id=>75
,p_name=>'BENE-SALA-TELECONSULTA-RMS'
,p_alias=>'BENE-SALA-TELECONSULTA-RMS'
,p_step_title=>'BENE-SALA-TELECONSULTA-RMS'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'// Monitora o status da sala',
'    setInterval(function () {',
'        apex.server.process("PRC_STATUS_SALA", {/*Sem parametros para enviar*/},',
'            {',
'            success: function (pData) {',
'                if (pData.success === true) {',
'                    let status = pData.status_sala;',
'                    //ADICIONAR O CODIGO DE SUBMIT',
'                    console.log (status);',
'                     if (status === ''E'') {',
'                          apex.submit(''ENCERRAR_SALA'');   ',
'                     } ',
'                } else {',
'                    console.log(pData.message);',
'                }',
'            },',
'            error: function (request, status, error) {',
'                console.log(error);',
'            }',
'        })',
'    }',
'    , 5 * 1000); '))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#framerms {',
'    position: relative;',
'    height: 100vh;',
'}',
'',
'iframe {',
'    width: 100%;',
'    height: 100%;',
'    border: none;',
'    margin: 0;',
'    padding: 0;',
'}',
'',
'#encerrarChamada{',
'    width: 185px;',
'}',
'',
'.bottomright {',
'    position: absolute;',
'    bottom: 150px;',
'    right:  50px;',
'}',
'',
'.bottomleft {',
'    position: absolute;',
'    bottom: 150px;',
'    right:  250px;',
'}',
'',
''))
,p_step_template=>wwv_flow_imp.id(403879592100264662)
,p_page_template_options=>'#DEFAULT#'
,p_page_component_map=>'17'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(582748526549860323)
,p_plug_name=>'iFrameWhereby'
,p_region_template_options=>'t-Region--noPadding:t-Region--removeHeader:t-Region--noUI:t-Region--scrollBody:t-Form--noPadding:margin-top-none:margin-bottom-none:margin-left-none:margin-right-none'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>30
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div id="framerms">',
'  <iframe ',
'    src="&P75_URL_SALA."',
'    allow="camera; microphone; fullscreen;"',
'    width="auto"',
'    height="auto"',
'    frameborder="0">',
'  </iframe>',
'</div>'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(162756376112698232)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(582748526549860323)
,p_button_name=>'UPLOAD'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--success:t-Button--iconLeft:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Upload de Arquivo'
,p_button_position=>'BOTTOM'
,p_button_alignment=>'RIGHT'
,p_button_redirect_url=>'f?p=&APP_ID.:80:&SESSION.::&DEBUG.:::'
,p_button_css_classes=>'bottomleft'
,p_icon_css_classes=>'fa-upload'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(201144786808832308)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(582748526549860323)
,p_button_name=>'ENCERRAR_CHAMADA'
,p_button_static_id=>'encerrarChamada'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--danger:t-Button--gapLeft:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137767114715783)
,p_button_image_alt=>'Encerrar Chamada'
,p_button_position=>'BOTTOM'
,p_button_alignment=>'RIGHT'
,p_warn_on_unsaved_changes=>null
,p_button_css_classes=>'bottomright'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(201148181923832311)
,p_branch_name=>'BTN_ENCERRAR'
,p_branch_action=>'f?p=&APP_ID.:16:&SESSION.::&DEBUG.:16:P16_ID_AGENDAMENTO_TELECONSULTA:&P75_ID_VIDEO.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>40
,p_branch_condition_type=>'REQUEST_EQUALS_CONDITION'
,p_branch_condition=>'ENCERRAR_SALA'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(201145198278832308)
,p_name=>'P75_URL_SALA'
,p_item_sequence=>130
,p_item_plug_id=>wwv_flow_imp.id(448419884746949256)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(201145554285832309)
,p_name=>'P75_ATUALIZAR'
,p_item_sequence=>140
,p_item_plug_id=>wwv_flow_imp.id(448419884746949256)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(201145998989832309)
,p_name=>'P75_ID_VIDEO'
,p_item_sequence=>150
,p_item_plug_id=>wwv_flow_imp.id(448419884746949256)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(201147192040832310)
,p_name=>'AD_ENCERRAR'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(201144786808832308)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(201147721343832310)
,p_event_id=>wwv_flow_imp.id(201147192040832310)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attribute_01=>'ENCERRAR_SALA'
,p_attribute_02=>'Y'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(201146412432832309)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_INICIA_SALA'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'    :P75_URL_SALA := PKG_TELECONSULTA.FNC_GERA_URL_SALA(P_SALA => :P_URL_SALA, P_NOME => ''Paciente: '' || :GLOBAL_NOME_USUARIO);',
'    :P75_ATUALIZAR := ''N'';',
'  ',
'',
'    UPDATE CRM_AGENDAMENTO_TELECONSULTA BAV',
'       SET BAV.URL_SALA = :P_URL_SALA',
'     WHERE BAV.ID       = :P23_ID_AGENDAMENTO_VIDEO;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>82013979229790126
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(201146825397832309)
,p_process_sequence=>10
,p_process_point=>'ON_DEMAND'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_STATUS_SALA'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'V_STATUS VARCHAR2(1);',
'--',
'BEGIN',
'   --',
'    SELECT TELE.STATUS INTO V_STATUS',
'      FROM RMS_TELETRIAGEM TELE',
'     WHERE TELE.NOME_SALA = :P_URL_SALA;',
'   --',
'    APEX_JSON.OPEN_OBJECT;',
'        APEX_JSON.WRITE(''success'', true);',
'        APEX_JSON.WRITE(''status_sala'', V_STATUS);',
'    APEX_JSON.CLOSE_OBJECT;    ',
'   --',
'    EXCEPTION',
'        WHEN OTHERS THEN',
'          APEX_JSON.OPEN_OBJECT;',
'            APEX_JSON.WRITE(''success'', false);',
'            APEX_JSON.WRITE(''message'', SQLERRM);',
'          APEX_JSON.CLOSE_OBJECT;      ',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>82014392194790126
);
wwv_flow_imp.component_end;
end;
/
