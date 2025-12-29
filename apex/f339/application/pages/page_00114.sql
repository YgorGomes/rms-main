prompt --application/pages/page_00114
begin
--   Manifest
--     PAGE: 00114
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
 p_id=>114
,p_name=>'Realizar Agendamento'
,p_alias=>'REALIZAR-AGENDAMENTO'
,p_page_mode=>'MODAL'
,p_step_title=>'Realizar Agendamento'
,p_autocomplete_on_off=>'OFF'
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(468811952945230126)
,p_plug_name=>'ITEMS'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader js-removeLandmark:t-Region--noBorder:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_include_in_reg_disp_sel_yn=>'Y'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(468812669235230133)
,p_plug_name=>'GRID'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader js-removeLandmark:t-Region--noBorder:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(261821236962357186)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(468812669235230133)
,p_button_name=>'cancelar'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--danger:t-Button--iconRight:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Cancelar'
,p_button_position=>'TOP'
,p_button_alignment=>'RIGHT'
,p_icon_css_classes=>'fa-times-square-o'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(261821663725357189)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(468812669235230133)
,p_button_name=>'Confirmar'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--success:t-Button--iconRight:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Confirmar'
,p_button_position=>'TOP'
,p_button_alignment=>'RIGHT'
,p_icon_css_classes=>'fa-check-square-o'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(261825460041357248)
,p_branch_name=>'Go To Page 113'
,p_branch_action=>'f?p=&APP_ID.:113:&SESSION.::&DEBUG.::P113_ALERT:1&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(261821663725357189)
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(425807204446108134)
,p_name=>'P114_ALERT'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(468811952945230126)
,p_item_default=>'1'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(468819889946230250)
,p_name=>'P114_NOME_PROFISSIONAL'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(468812669235230133)
,p_prompt=>'Profissional'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_read_only_when_type=>'ALWAYS'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'text_case', 'UPPER',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(468820457616230255)
,p_name=>'P114_DATA_AGENDAMENTO'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(468812669235230133)
,p_prompt=>'Data'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(468820532140230256)
,p_name=>'P114_HORARIO_AGENDAMENTO'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(468812669235230133)
,p_prompt=>'Hora'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(468820650926230257)
,p_name=>'P114_BENEFICIARIO'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(468812669235230133)
,p_prompt=>'Paciente'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_read_only_when_type=>'ALWAYS'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'text_case', 'UPPER',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(468821316142230264)
,p_name=>'P114_ESPECIALIDADE'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(468812669235230133)
,p_prompt=>'Especialidade'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_read_only_when_type=>'ALWAYS'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'text_case', 'UPPER',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(468822649962230252)
,p_name=>'P114_ID_BENEFICIARIO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(468811952945230126)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(468822766260230253)
,p_name=>'P114_ID_PROFISSIONAL'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(468811952945230126)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(468822969164230255)
,p_name=>'P114_DATA_CONSULTA'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(468811952945230126)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(468823047635230256)
,p_name=>'P114_HORA_CONSULTA'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(468811952945230126)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(468823193562230257)
,p_name=>'P114_ID_ESPECIALIDADE'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(468811952945230126)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(261823886209357239)
,p_validation_name=>'VLD_ESPECIALIDADES'
,p_validation_sequence=>10
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  V_IDADE NUMBER;',
'  V_SEXO  RMS_CLIENTE_BENEFICIARIO.SEXO%TYPE;',
'  V_IDADE_EXATA VARCHAR2(100);',
'',
'BEGIN',
'  SELECT TRUNC((MONTHS_BETWEEN(Sysdate, DATA_NASCIMENTO))/12) IDADE,',
'         SEXO,',
'         PKG_TELE_ATENDIMENTO.FNC_RETORNA_IDADE(DATA_NASCIMENTO) IDADE_EXATA',
'   INTO V_IDADE,',
'        V_SEXO,',
'        V_IDADE_EXATA',
'   FROM RMS_CLIENTE_BENEFICIARIO CLBE',
'  WHERE ID = :GLOBAL_ID_CLIENTE_BENEFICIARIO;',
'',
'  IF :P114_ID_ESPECIALIDADE = 19 AND V_SEXO != ''F'' THEN',
unistr('    RETURN ''Esta especialidade n\00E3o atende ao genero do usu\00E1rio logado.'),
unistr('            Se voc\00EA esta tentando agendar para um usu\00E1rio do genero feminino, favor realizar o login com este usu\00E1rio para realizar o agendamento.'),
''';',
'  ELSIF :P114_ID_ESPECIALIDADE = 18 AND V_IDADE < 60 THEN',
unistr('    RETURN ''Esta especialidade n\00E3o atende a faixa de idade do usu\00E1rio logado.'),
unistr('            Se voc\00EA esta tentando agendar para um usu\00E1rio com mais de 60 anos, favor realizar o login com este usu\00E1rio para realizar o agendamento.'),
''';',
'  END IF;  ',
'END;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_ERR_TEXT'
,p_validation_condition_type=>'NEVER'
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(261824592907357244)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_AGENDAMENTO'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'V_SUCESSO  NUMBER;',
'V_MENSAGEM VARCHAR2(4000);',
'V_ID_MOTIVO NUMBER;',
'R_ERRO     EXCEPTION;',
'--',
'BEGIN',
'  --',
'  BEGIN ',
'   -- ',
'    SELECT ID_MOTIVO',
'      INTO V_ID_MOTIVO',
'      FROM TABLE(PKG_INTEGRACOES_DOC24.FNC_MOTIVO_CONSULTA(P_ID_ESPECIALIDADE => :P114_ID_ESPECIALIDADE, P_ID_PROJETO => 40)) -- REDE MAIS',
'     WHERE ROWNUM = 1;',
'   --',
'  EXCEPTION',
'   WHEN NO_DATA_FOUND THEN',
'    NULL;',
'  END;',
'  --',
'   PKG_INTEGRACOES_DOC24.PRC_AGENDAMENTO_TELECONSULTA (P_ID_BENEFICIARIO   => :P114_ID_BENEFICIARIO',
'                                                      ,P_ID_PROFISSIONAL   => :P114_ID_PROFISSIONAL',
'                                                      ,P_NOME_PROFISSIONAL => :P114_NOME_PROFISSIONAL',
'                                                      ,P_DATA_CONSULTA     => TO_DATE(:P114_DATA_AGENDAMENTO, ''DD/MM/YYYY'')',
'                                                      ,P_HORA_CONSULTA     => :P114_HORARIO_AGENDAMENTO',
'                                                      ,P_ID_MOTIVO         => V_ID_MOTIVO',
'                                                      ,P_ID_ESPECIALIDADE  => :P114_ID_ESPECIALIDADE',
'                                                      ,P_ID_PROJETO        => 40 -- REDE MAIS',
'                                                      ,PO_SUCESSO          => V_SUCESSO',
'                                                      ,PO_MENSAGEM         => V_MENSAGEM); ',
'  --',
'   IF V_SUCESSO = 1',
'    THEN',
'      --',
'       APEX_APPLICATION.G_PRINT_SUCCESS_MESSAGE := V_MENSAGEM;',
'      --',
'    ELSE',
'      --',
'       RAISE R_ERRO;',
'      --',
'   END IF;',
'  --',
'   EXCEPTION',
'     WHEN R_ERRO',
'       THEN',
'         APEX_ERROR.ADD_ERROR (P_MESSAGE          => V_MENSAGEM',
'                              ,P_DISPLAY_LOCATION => APEX_ERROR.C_INLINE_IN_NOTIFICATION );',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(261821663725357189)
,p_internal_uid=>142692159704315061
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(261824967762357245)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'PRC_CLOSE_MODAL'
,p_attribute_02=>'N'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(261821236962357186)
,p_internal_uid=>142692534559315062
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(261824150538357241)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_CARREGA_DADOS'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    SELECT CLBE.NOME',
'        ,  TO_CHAR(TO_DATE(:P114_DATA_CONSULTA, ''DDMMYYYY''), ''DD/MM/YYYY'') DATA_CONSULTA',
'        ,  SUBSTR(:P114_HORA_CONSULTA, 0, 2) || '':'' || SUBSTR(:P114_HORA_CONSULTA, 3, 2) ',
'      INTO :P114_BENEFICIARIO',
'        ,  :P114_DATA_AGENDAMENTO',
'        ,  :P114_HORARIO_AGENDAMENTO ',
'      FROM RMS_CLIENTE_BENEFICIARIO CLBE',
'     WHERE CLBE.ID = :P114_ID_BENEFICIARIO;',
'',
'     SELECT ESPECIALIDADE',
'       INTO :P114_ESPECIALIDADE',
'       FROM TABLE(PKG_INTEGRACOES_DOC24.FNC_ESPECIALIDADES(P_ID_PROJETO => 40) ) -- REDE MAIS',
'      WHERE ID_ESPECIALIDADE = :P114_ID_ESPECIALIDADE;',
'EXCEPTION',
'WHEN NO_DATA_FOUND THEN',
'    :P114_BENEFICIARIO := NULL;',
'    :P114_DATA_AGENDAMENTO := NULL;',
'    :P114_HORARIO_AGENDAMENTO := NULL;',
'    :P114_ESPECIALIDADE := NULL;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>142691717335315058
);
wwv_flow_imp.component_end;
end;
/
