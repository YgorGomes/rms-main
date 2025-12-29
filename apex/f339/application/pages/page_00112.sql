prompt --application/pages/page_00112
begin
--   Manifest
--     PAGE: 00112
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
 p_id=>112
,p_name=>'Realizar Agendamento - BRTELE'
,p_alias=>'REALIZAR-AGENDAMENTO-BRTELE'
,p_page_mode=>'MODAL'
,p_step_title=>'Realizar Agendamento'
,p_autocomplete_on_off=>'OFF'
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(509660737061630988)
,p_plug_name=>'ITEMS'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader js-removeLandmark:t-Region--noBorder:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_include_in_reg_disp_sel_yn=>'Y'
,p_location=>null
,p_ai_enabled=>false
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(509661453351630995)
,p_plug_name=>'GRID'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader js-removeLandmark:t-Region--noBorder:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_location=>null
,p_ai_enabled=>false
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(159983962552442976)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(509661453351630995)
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
 p_id=>wwv_flow_imp.id(159984409065442972)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(509661453351630995)
,p_button_name=>'Confirmar'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--success:t-Button--iconRight:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Confirmar'
,p_button_position=>'TOP'
,p_button_alignment=>'RIGHT'
,p_show_processing=>'Y'
,p_icon_css_classes=>'fa-check-square-o'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(159988144718442940)
,p_branch_name=>'Go To Page 111'
,p_branch_action=>'f?p=&APP_ID.:111:&SESSION.::&DEBUG.::P111_ALERT:1&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(159984409065442972)
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(158514999614174513)
,p_name=>'P112_ID_AGENDAMENTO'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(509660737061630988)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(158515090994174514)
,p_name=>'P112_ID_PACIENTE_RMS'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(509660737061630988)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(158515237408174516)
,p_name=>'P112_ID_PROFISSIONAL'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(509660737061630988)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(466656507185508941)
,p_name=>'P112_ALERT'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(509660737061630988)
,p_item_default=>'1'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(509671952701631059)
,p_name=>'P112_ID_BENEFICIARIO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(509660737061630988)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(509672068999631060)
,p_name=>'P112_UID_PROFISSIONAL'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(509660737061630988)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(509672257241631039)
,p_name=>'P112_NOME_PROFISSIONAL'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(509661453351630995)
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
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(509672271903631062)
,p_name=>'P112_DATA_CONSULTA'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(509660737061630988)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(509672350374631063)
,p_name=>'P112_HORA_CONSULTA'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(509660737061630988)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(509672824911631044)
,p_name=>'P112_DATA_AGENDAMENTO'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(509661453351630995)
,p_prompt=>'Data'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(509672899435631045)
,p_name=>'P112_HORARIO_AGENDAMENTO'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(509661453351630995)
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
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(509673018221631046)
,p_name=>'P112_BENEFICIARIO'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(509661453351630995)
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
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(509673683437631053)
,p_name=>'P112_ESPECIALIDADE'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(509661453351630995)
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
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(159986583207442945)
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
'  IF :P112_ID_ESPECIALIDADE = 19 AND V_SEXO != ''F'' THEN',
unistr('    RETURN ''Esta especialidade n\00E3o atende ao genero do usu\00E1rio logado.'),
unistr('            Se voc\00EA esta tentando agendar para um usu\00E1rio do genero feminino, favor realizar o login com este usu\00E1rio para realizar o agendamento.'),
''';',
'  ELSIF :P112_ID_ESPECIALIDADE = 18 AND V_IDADE < 60 THEN',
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
 p_id=>wwv_flow_imp.id(159987328701442943)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_AGENDAMENTO'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'V_SUCESSO   NUMBER;',
'V_MENSAGEM  VARCHAR2(4000);',
'V_ID_MOTIVO NUMBER;',
'R_ERRO      EXCEPTION;',
'--',
'BEGIN',
'  --',
'   PKG_INTEGRACOES_BRTELE.PRC_AGENDAMENTO_TELECONSULTA (P_ID_AGENDA         => :P112_ID_AGENDAMENTO',
'                                                       ,P_ID_BENEFICIARIO   => :P112_ID_BENEFICIARIO',
'                                                       ,P_UID_PACIENTE      => :P112_ID_PACIENTE_RMS',
'                                                       ,P_ID_PROFISSIONAL   => :P112_ID_PROFISSIONAL',
'                                                       ,P_UID_PROFISSIONAL  => :P112_UID_PROFISSIONAL',
'                                                       ,P_NOME_PROFISSIONAL => :P112_NOME_PROFISSIONAL',
'                                                       ,P_DATA_CONSULTA     => :P112_DATA_AGENDAMENTO',
'                                                       ,P_HORA_CONSULTA     => :P112_HORARIO_AGENDAMENTO',
'                                                       ,P_ID_PROJETO        => :GLOBAL_ID_PROJETO --20 ABCard / 10 RMS',
'                                                       ,PO_SUCESSO          => V_SUCESSO',
'                                                       ,PO_MENSAGEM         => V_MENSAGEM);',
'',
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
,p_process_when_button_id=>wwv_flow_imp.id(159984409065442972)
,p_internal_uid=>40854895498400760
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(159987658916442943)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'PRC_CLOSE_MODAL'
,p_attribute_02=>'N'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(159983962552442976)
,p_internal_uid=>40855225713400760
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(159986846321442944)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_CARREGA_DADOS'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    SELECT CLBE.NOME',
'        ,  TO_CHAR(TO_DATE(:P112_DATA_CONSULTA, ''DDMMYYYY''), ''DD/MM/YYYY'') DATA_CONSULTA',
'        ,  SUBSTR(:P112_HORA_CONSULTA, 0, 2) || '':'' || SUBSTR(:P112_HORA_CONSULTA, 3, 2)',
'      INTO :P112_BENEFICIARIO',
'        ,  :P112_DATA_AGENDAMENTO',
'        ,  :P112_HORARIO_AGENDAMENTO ',
'      FROM RMS_CLIENTE_BENEFICIARIO CLBE',
'     WHERE CLBE.ID = :P112_ID_BENEFICIARIO;',
'',
'EXCEPTION',
'WHEN NO_DATA_FOUND THEN',
'    :P112_BENEFICIARIO := NULL;',
'    :P112_DATA_AGENDAMENTO := NULL;',
'    :P112_HORARIO_AGENDAMENTO := NULL;',
'    :P112_ESPECIALIDADE := NULL;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>40854413118400761
);
wwv_flow_imp.component_end;
end;
/
