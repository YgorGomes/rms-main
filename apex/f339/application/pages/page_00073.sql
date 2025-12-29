prompt --application/pages/page_00073
begin
--   Manifest
--     PAGE: 00073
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
 p_id=>73
,p_name=>'BENE-SALA-TELECONSULTA-ASQ'
,p_alias=>'BENE-SALA-TELECONSULTA-ASQ'
,p_step_title=>'BENE-SALA-TELECONSULTA-ASQ'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function fncStatusSala(pTempo) {',
'   let atualizar = apex.item("P73_ATUALIZAR").getValue();',
'    if (atualizar === ''S'' || !atualizar) {',
'    setInterval(function () {',
'        apex.server.process("PRC_STATUS_SALA", {/*Sem parametros para enviar*/},',
'            {',
'            success: function (pData) {',
'                if (pData.success === true) {',
'                    let status = pData.status_sala;',
'                    console.log(status);',
'                    //ADICIONAR O CODIGO DE SUBMIT DA PAGINA QUANDO STATUS FOR A',
'                     if (status === ''A'') {',
'                          apex.submit(''INICIAR_SALA'');   ',
'                     }',
'                } else {',
'                    console.log(pData.message);',
'                }',
'            },',
'            error: function (request, status, error) {',
'                console.log(error);',
'            }',
'        })',
'    }',
'    , pTempo * 1000);',
'    }',
'};'))
,p_javascript_code_onload=>wwv_flow_string.join(wwv_flow_t_varchar2(
'//FAZ A CONSULTA DO STATUS NA ASQ PELA QUANTIDADE DE SEGUNDOS COLOCADA COMO PARAMETRO.',
'fncStatusSala(30);'))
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
'.bottomright {',
'    position: absolute;',
'    bottom: 80px;',
'    right:  10px;',
'    border-radius: 8px;',
'}',
'',
'',
'#encerrarChamada{',
'    width: 185px;',
'}',
'',
'.bottomright {',
'    position: absolute;',
'    bottom: 50px;',
'    right:  190px;',
'}',
'',
'.content1 {',
'  text-align: left;',
'}',
'',
'.cont1{',
'     display: flex;',
'    justify-content: center;',
'}'))
,p_step_template=>wwv_flow_imp.id(403879592100264662)
,p_page_template_options=>'#DEFAULT#'
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(495268759700840090)
,p_plug_name=>'RegionImagem'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--removeHeader:t-Region--noUI:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_include_in_reg_disp_sel_yn=>'Y'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div align="center">',
'    <script src="https://cdn.lordicon.com/pzdvqjsp.js"></script>',
'    <lord-icon',
'    src="https://cdn.lordicon.com/zvffqrdd.json"',
'    trigger="loop"',
'    colors="primary:#CE1D1D,secondary:#000000"',
'    style="width:250px;height:250px">',
'</lord-icon>',
'</div>',
unistr('<h2 align="center"> Por favor aguarde um momento, voc\00EA logo ser\00E1 atendido. </h2>')))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(161253023927174811)
,p_plug_name=>'Aviso'
,p_parent_plug_id=>wwv_flow_imp.id(495268759700840090)
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--noBorder:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="cont1">',
'   <div class="content1">',
'    <h3><img src="#WORKSPACE_FILES#721-hand-with-phone.svg" width="50px" height="50px" alt="tett"> Feche outros Aplicativos</h3>',
'    <h3> <lord-icon',
'    src="https://cdn.lordicon.com/unttrjwk.json"',
'    trigger="loop"',
'    delay="2000"',
'    colors="primary:#ebe6ef,secondary:#ffc738,tertiary:#b26836"',
'    style="width:50px;height:50px">',
'</lord-icon> Procure um local com boa luminosidade</h3>',
'    <h3> <script src="https://cdn.lordicon.com/bhenfmcm.js"></script>',
'<lord-icon',
'    src="https://cdn.lordicon.com/yovumtbq.json"',
'    trigger="loop"',
'    delay="2000"',
'    colors="primary:#121331,secondary:#2ca58d,tertiary:#ebe6ef"',
'    style="width:50px;height:50px">',
unistr('</lord-icon> Certifique-se que sua conex\00E3o esteja est\00E1vel</h3>'),
'    <h3> <script src="https://cdn.lordicon.com/bhenfmcm.js"></script>',
'<lord-icon',
'    src="https://cdn.lordicon.com/cjyxqyly.json"',
'    trigger="loop"',
'    delay="2000"',
'    colors="primary:#b26836,secondary:#4bb3fd,tertiary:#f9c9c0"',
'    style="width:50px;height:50px">',
unistr('</lord-icon> Mantenha a c\00E2mera na altura dos olhos</h3>'),
'   </div> ',
'</div>'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(561271470358001603)
,p_plug_name=>'iFrameWhereby'
,p_region_template_options=>'t-Region--noPadding:t-Region--removeHeader:t-Region--noUI:t-Region--scrollBody:t-Form--noPadding:margin-top-none:margin-bottom-none:margin-left-none:margin-right-none'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>30
,p_include_in_reg_disp_sel_yn=>'Y'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div id="framerms">',
'  <iframe ',
'    src="&P_URL_SALA."',
'    allow="camera; microphone; fullscreen; display-capture;"',
'    width="auto"',
'    height="auto"',
'    frameborder="0">',
'  </iframe>',
'</div>',
''))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(201135214597825443)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(561271470358001603)
,p_button_name=>'ENCERRAR_CHAMADA'
,p_button_static_id=>'encerrarChamada'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--danger:t-Button--gapLeft:t-Button--gapTop'
,p_button_template_id=>wwv_flow_imp.id(401137767114715783)
,p_button_image_alt=>'Encerrar Chamada'
,p_button_position=>'BOTTOM'
,p_button_alignment=>'RIGHT'
,p_button_css_classes=>'bottomright'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(201140095468825459)
,p_branch_name=>'BTN_ENCERRAR'
,p_branch_action=>'f?p=&APP_ID.:16:&SESSION.::&DEBUG.:16:P16_ID_AGENDAMENTO_TELECONSULTA:&P73_ID_VIDEO.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(201135214597825443)
,p_branch_sequence=>40
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(201135551098825449)
,p_name=>'P73_URL_SALA'
,p_item_sequence=>130
,p_item_plug_id=>wwv_flow_imp.id(448419884746949256)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(201136010671825452)
,p_name=>'P73_ATUALIZAR'
,p_item_sequence=>140
,p_item_plug_id=>wwv_flow_imp.id(448419884746949256)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(201136367115825452)
,p_name=>'P73_ID_VIDEO'
,p_item_sequence=>150
,p_item_plug_id=>wwv_flow_imp.id(448419884746949256)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(201137557749825454)
,p_name=>'AD_SALA'
,p_event_sequence=>10
,p_condition_element=>'P73_URL_SALA'
,p_triggering_condition_type=>'NOT_NULL'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(201138095307825457)
,p_event_id=>wwv_flow_imp.id(201137557749825454)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(561271470358001603)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(201138610254825457)
,p_event_id=>wwv_flow_imp.id(201137557749825454)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(495268759700840090)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(201139116650825457)
,p_event_id=>wwv_flow_imp.id(201137557749825454)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(561271470358001603)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(201139577596825458)
,p_event_id=>wwv_flow_imp.id(201137557749825454)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(495268759700840090)
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(201136787807825453)
,p_process_sequence=>10
,p_process_point=>'ON_DEMAND'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_STATUS_SALA'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  V_STATUS VARCHAR2(1);',
'  --',
'BEGIN',
'  --',
'  SELECT STATUS',
'    INTO V_STATUS',
'    FROM TABLE(PKG_INTEGRACOES_ASQ.FNC_FILA_TELETRIAGEM(P_SEQUENCIA        => PKG_RMS_UTIL.FNC_RETORNA_PARAMETRO_CUSTOMIZACAO_CLIENTE(P_ID_CLIENTE_CONTRATO => :GLOBAL_ID_CLIENTE_CONTRATO,',
'                                                                                                                                      P_TIPO                => ''CODIGO_OPERADORA_ASQ''),',
'                                                        P_FILA             => 1,',
'                                                        P_BENEFICIARIO_ASQ => :GLOBAL_ID_BENEFICIARIO_ASQ))',
'   WHERE TRUNC(DATA_INICIO) = TRUNC(SYSDATE)',
'     AND ID = (SELECT MAX(T.ID)',
'                 FROM TABLE(PKG_INTEGRACOES_ASQ.FNC_FILA_TELETRIAGEM(P_SEQUENCIA => PKG_RMS_UTIL.FNC_RETORNA_PARAMETRO_CUSTOMIZACAO_CLIENTE(P_ID_CLIENTE_CONTRATO => :GLOBAL_ID_CLIENTE_CONTRATO,',
'                                                                                                                                            P_TIPO                => ''CODIGO_OPERADORA_ASQ''),',
'                                                                     P_FILA      => 1,',
'                                                                     P_BENEFICIARIO_ASQ => :GLOBAL_ID_BENEFICIARIO_ASQ )) T',
'                WHERE TRUNC(T.DATA_INICIO) = TRUNC(SYSDATE));',
'  --',
'   IF V_STATUS = ''F''',
'    THEN',
'      V_STATUS := ''A'';',
'   END IF;',
'  --',
'  APEX_JSON.OPEN_OBJECT;',
'  APEX_JSON.WRITE(''success'', true);',
'  APEX_JSON.WRITE(''status_sala'', V_STATUS);',
'  APEX_JSON.CLOSE_OBJECT;',
'  --',
'EXCEPTION',
'  WHEN OTHERS THEN',
'    APEX_JSON.OPEN_OBJECT;',
'    APEX_JSON.WRITE(''success'', false);',
'    APEX_JSON.WRITE(''message'', SQLERRM);',
'    APEX_JSON.CLOSE_OBJECT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>82004354604783270
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(201137181822825453)
,p_process_sequence=>10
,p_process_point=>'ON_SUBMIT_BEFORE_COMPUTATION'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_INICIAR_SALA'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'V_ID NUMBER;',
'V_SEQ NUMBER;',
'V_NOME VARCHAR2(100);',
'',
'BEGIN',
'   --',
'    :P73_URL_SALA := :P_URL_SALA;',
'    :P73_ATUALIZAR := ''N'';',
'   --',
'   SELECT NOME_ATENDENTE',
'     ,    ID',
'     ,    SEQUENCIA',
'     INTO V_NOME, V_ID, V_SEQ',
'      FROM TABLE (PKG_INTEGRACOES_ASQ.FNC_FILA_TELETRIAGEM(P_SEQUENCIA => PKG_RMS_UTIL.FNC_RETORNA_PARAMETRO_CUSTOMIZACAO_CLIENTE (P_ID_CLIENTE_CONTRATO => :GLOBAL_ID_CLIENTE_CONTRATO',
'                                                                                                                                              ,P_TIPO      => ''CODIGO_OPERADORA_ASQ'')',
'                                                          ,P_FILA => 1',
'                                                          ,P_BENEFICIARIO_ASQ => :GLOBAL_ID_BENEFICIARIO_ASQ))',
'     WHERE TRUNC(DATA_INICIO)  = TRUNC(SYSDATE)',
'       AND ID = (SELECT MAX(T.ID)',
'                  FROM TABLE (PKG_INTEGRACOES_ASQ.FNC_FILA_TELETRIAGEM(P_SEQUENCIA => PKG_RMS_UTIL.FNC_RETORNA_PARAMETRO_CUSTOMIZACAO_CLIENTE (P_ID_CLIENTE_CONTRATO => :GLOBAL_ID_CLIENTE_CONTRATO',
'                                                                                                                                              ,P_TIPO      => ''CODIGO_OPERADORA_ASQ'')',
'                                                                      ,P_FILA => 1',
'                                                                      ,P_BENEFICIARIO_ASQ => :GLOBAL_ID_BENEFICIARIO_ASQ)) T',
'                 WHERE TRUNC(T.DATA_INICIO)  = TRUNC(SYSDATE));',
'',
'',
'',
'',
'    UPDATE CRM_AGENDAMENTO_TELECONSULTA BAV',
'       SET BAV.ID_FILA_ASQ   = V_ID',
'       ,   BAV.SEQUENCIA_ASQ = V_SEQ',
'       ,   BAV.URL_SALA      = :P_URL_SALA',
'     WHERE BAV.ID = :P23_ID_AGENDAMENTO_VIDEO;',
'   --',
'END;  '))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'INICIAR_SALA'
,p_process_when_type=>'REQUEST_EQUALS_CONDITION'
,p_internal_uid=>82004748619783270
);
wwv_flow_imp.component_end;
end;
/
