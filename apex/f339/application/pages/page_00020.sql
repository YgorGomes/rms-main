prompt --application/pages/page_00020
begin
--   Manifest
--     PAGE: 00020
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
 p_id=>20
,p_name=>'RMS-PORTAL-BENE-Telemedicina- Passo 1'
,p_alias=>'PASSO-1'
,p_page_mode=>'MODAL'
,p_step_title=>unistr('Consult\00F3rio Digital')
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function fncLimiteAtingido(){',
'    Swal.fire({',
'        icon: ''warning'',',
unistr('        title: ''Aten\00E7\00E3o! O Limite mensal de teleatendimentos foi atingido. Entre em contato com o 0800 para mais informa\00E7\00F5es'','),
'        html: ''<strong><h3>Central de Atendimento!</h3></strong>'' +',
'            ''<h2>&P0_TELEFONE_CENTRAL.</h2> </strong>'',',
'        showCloseButton: true,',
'        confirmButtonText: ''Ciente.'',',
'    });',
'};'))
,p_step_template=>wwv_flow_imp.id(251255879017003865)
,p_page_template_options=>'#DEFAULT#'
,p_dialog_height=>'800'
,p_dialog_width=>'1200'
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(395690197226268934)
,p_plug_name=>'Limite Atingido'
,p_region_template_options=>'#DEFAULT#:t-Region--stacked:t-Region--scrollBody:margin-left-lg:margin-right-lg'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_location=>null
,p_plug_source=>unistr('Aten\00E7\00E3o! O Limite mensal de teleatendimentos foi atingido. Entre em contato com o 0800 para mais informa\00E7\00F5es')
,p_plug_display_condition_type=>'FUNCTION_BODY'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'  if TO_NUMBER(:GLOBAL_LIMITE_CHAMADAS_TELE) <= TO_NUMBER(:P20_QTD_CHAMADAS_MES) then',
'    return true;',
'  end if;',
'end;'))
,p_plug_display_when_cond2=>'PLSQL'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(606520394634607995)
,p_plug_name=>'Wizard Progress'
,p_region_template_options=>'#DEFAULT#:t-Form--labelsAbove:margin-bottom-md'
,p_component_template_options=>'t-WizardSteps--displayLabels'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_list_id=>wwv_flow_imp.id(200050429000822828)
,p_plug_source_type=>'NATIVE_LIST'
,p_list_template_id=>wwv_flow_imp.id(401135012686715776)
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(606520465218607995)
,p_plug_name=>'Passo 1'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>10
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'TEXT',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(606520575851607995)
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
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(644551559189726011)
,p_plug_name=>unistr('Informa\00E7\00F5es pessoais')
,p_region_template_options=>'#DEFAULT#:t-Region--stacked:t-Region--scrollBody:margin-left-lg:margin-right-lg'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>30
,p_location=>null
,p_plug_display_condition_type=>'NOT_EXISTS'
,p_plug_display_when_condition=>'SELECT 1 FROM DUAL WHERE TO_NUMBER(:GLOBAL_LIMITE_CHAMADAS_TELE) <= TO_NUMBER(:P20_QTD_CHAMADAS_MES)'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(697841846143684898)
,p_plug_name=>unistr('Informa\00E7\00F5es complementares')
,p_region_name=>'RegionCanalPreferencia'
,p_region_template_options=>'#DEFAULT#:t-Region--stacked:t-Region--scrollBody:margin-top-lg:margin-left-lg:margin-right-lg'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>40
,p_location=>null
,p_plug_display_condition_type=>'NOT_EXISTS'
,p_plug_display_when_condition=>'SELECT 1 FROM DUAL WHERE TO_NUMBER(:GLOBAL_LIMITE_CHAMADAS_TELE) <= TO_NUMBER(:P20_QTD_CHAMADAS_MES)'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_plug_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'  if TO_NUMBER(:GLOBAL_LIMITE_CHAMADAS_TELE) <= TO_NUMBER(:P20_QTD_CHAMADAS_MES) then',
'    return true;',
'  end if;',
'end;'))
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(200036654816822802)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(606520575851607995)
,p_button_name=>'CANCEL'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple:t-Button--iconLeft:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Voltar'
,p_button_position=>'BOTTOM'
,p_button_alignment=>'LEFT'
,p_button_redirect_url=>'f?p=&APP_ID.:54:&SESSION.::&DEBUG.:54:P54_TIPO_SERVICO:&P20_TIPO_SERVICO.'
,p_icon_css_classes=>'fa-arrow-left'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(200037060561822803)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(606520575851607995)
,p_button_name=>'NEXT'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--iconRight:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>unistr('Pr\00F3ximo')
,p_button_position=>'BOTTOM'
,p_button_alignment=>'RIGHT'
,p_icon_css_classes=>'fa-arrow-right'
,p_button_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'  if :GLOBAL_LIMITE_CHAMADAS_TELE > :P20_QTD_CHAMADAS_MES then',
'    return true;',
'  end if;',
'end;'))
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(200046557170822814)
,p_branch_name=>'Go To Page 22'
,p_branch_action=>'f?p=&APP_ID.:22:&SESSION.::&DEBUG.:22:P22_ID_BENEFICIARIO,P22_TIPO_SERVICO:&P20_ID_BENEFICIARIO.,&P20_TIPO_SERVICO.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(200037060561822803)
,p_branch_sequence=>20
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(231767681005476891)
,p_name=>'P20_TIPO_SERVICO'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(606520465218607995)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(395696651406268950)
,p_name=>'P20_QTD_CHAMADAS_MES'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(606520465218607995)
,p_use_cache_before_default=>'NO'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT FNC_QTD_CHAMADAS_TELE_MES(:P20_ID_BENEFICIARIO,EXTRACT(MONTH FROM SYSDATE),EXTRACT(YEAR FROM SYSDATE))  ',
'  FROM DUAL;'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(395696833272268952)
,p_name=>'P20_LIMITE_CHAMADAS'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(606520465218607995)
,p_source=>'GLOBAL_LIMITE_CHAMADAS_TELE'
,p_source_type=>'ITEM'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(437728131966217753)
,p_name=>'P20_PRESSAO_ALTA'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(697841846143684898)
,p_prompt=>unistr('Tem press\00E3o alta?')
,p_display_as=>'NATIVE_RADIOGROUP'
,p_named_lov=>'LOV_SIM_NAO1'
,p_lov=>'.'||wwv_flow_imp.id(200046909137822815)||'.'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--xlarge'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '2',
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(437728508380217753)
,p_name=>'P20_ASMA_BRONQUITE'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(697841846143684898)
,p_prompt=>'Tem asma ou bronquite?'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_named_lov=>'LOV_SIM_NAO1'
,p_lov=>'.'||wwv_flow_imp.id(200046909137822815)||'.'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--xlarge'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '2',
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(437728969017217754)
,p_name=>'P20_GRAVIDA'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(697841846143684898)
,p_prompt=>unistr('Voc\00EA est\00E1 gr\00E1vida?')
,p_display_as=>'NATIVE_RADIOGROUP'
,p_named_lov=>'LOV_SIM_NAO1'
,p_lov=>'.'||wwv_flow_imp.id(200046909137822815)||'.'
,p_colspan=>4
,p_display_when=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
' V_VALIDA NUMBER;',
'BEGIN',
' SELECT COUNT(1)',
'   INTO V_VALIDA',
'   FROM RMS_CLIENTE_BENEFICIARIO',
'  WHERE ID   = :P20_ID_BENEFICIARIO',
'    AND SEXO = ''F'';',
'',
' IF V_VALIDA > 0 THEN',
'  RETURN TRUE;',
' END IF;',
'END;'))
,p_display_when2=>'PLSQL'
,p_display_when_type=>'FUNCTION_BODY'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--xlarge'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '2',
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(437729361983217754)
,p_name=>'P20_AMAMENTANDO'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(697841846143684898)
,p_prompt=>unistr('Voc\00EA est\00E1 amamentando?')
,p_display_as=>'NATIVE_RADIOGROUP'
,p_named_lov=>'LOV_SIM_NAO1'
,p_lov=>'.'||wwv_flow_imp.id(200046909137822815)||'.'
,p_begin_on_new_line=>'N'
,p_display_when=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
' V_VALIDA NUMBER;',
'BEGIN',
' SELECT COUNT(1)',
'   INTO V_VALIDA',
'   FROM RMS_CLIENTE_BENEFICIARIO',
'  WHERE ID   = :P20_ID_BENEFICIARIO',
'    AND SEXO = ''F'';',
'',
' IF V_VALIDA > 0 THEN',
'  RETURN TRUE;',
' END IF;',
'END;'))
,p_display_when2=>'PLSQL'
,p_display_when_type=>'FUNCTION_BODY'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--xlarge'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '2',
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(437740111148275503)
,p_name=>'P20_ALGUM_MEDICAMENTO'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(697841846143684898)
,p_prompt=>'Tomando algum medicamento?'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_named_lov=>'LOV_SIM_NAO1'
,p_lov=>'.'||wwv_flow_imp.id(200046909137822815)||'.'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--xlarge'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '2',
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(437858627172264145)
,p_name=>'P20_QUAL_MEDICAMENTO'
,p_item_sequence=>130
,p_item_plug_id=>wwv_flow_imp.id(697841846143684898)
,p_prompt=>'Qual medicamento?'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>115
,p_cMaxlength=>4000
,p_cHeight=>4
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(582269048775782067)
,p_name=>'P20_NOME_BENEFICIARIO'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(644551559189726011)
,p_use_cache_before_default=>'NO'
,p_item_default=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT NOME',
'  FROM RMS_CLIENTE_BENEFICIARIO',
' WHERE ID = :P20_ID_BENEFICIARIO'))
,p_item_default_type=>'SQL_QUERY'
,p_prompt=>'Paciente selecionado'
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
 p_id=>wwv_flow_imp.id(606528646759608015)
,p_name=>'P20_ID_BENEFICIARIO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(606520465218607995)
,p_use_cache_before_default=>'NO'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT *',
'  FROM RMS_CLIENTE_BENEFICIARIO',
' WHERE ID = :P20_ID_BENEFICIARIO'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(606549122922689896)
,p_name=>'P20_TIPO_AGENDAMENTO'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(644551559189726011)
,p_use_cache_before_default=>'NO'
,p_item_default=>'EN'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(606549509809689900)
,p_name=>'P20_IDADE'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(644551559189726011)
,p_prompt=>'Idade'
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
 p_id=>wwv_flow_imp.id(606549931367689901)
,p_name=>'P20_ALTURA'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(644551559189726011)
,p_prompt=>'Qual sua altura?'
,p_display_as=>'PLUGIN_APEX MASK PLUGIN'
,p_cSize=>20
,p_cHeight=>1
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'attribute_01', '0,00',
  'attribute_02', 'N',
  'attribute_03', 'N',
  'attribute_04', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(606550307097689901)
,p_name=>'P20_PESO'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(644551559189726011)
,p_prompt=>'Qual seu peso?'
,p_display_as=>'PLUGIN_APEX MASK PLUGIN'
,p_cSize=>5
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'attribute_01', '000,0',
  'attribute_02', 'N',
  'attribute_03', 'N',
  'attribute_04', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(606557484121689917)
,p_name=>'P20_CARDIACO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(697841846143684898)
,p_prompt=>unistr('Tem problema card\00EDaco?')
,p_display_as=>'NATIVE_RADIOGROUP'
,p_named_lov=>'LOV_SIM_NAO1'
,p_lov=>'.'||wwv_flow_imp.id(200046909137822815)||'.'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--xlarge'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '2',
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(606557941147689917)
,p_name=>'P20_FUMANTE'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(697841846143684898)
,p_prompt=>unistr('Voc\00EA \00E9 fumante?')
,p_display_as=>'NATIVE_RADIOGROUP'
,p_named_lov=>'LOV_SIM_NAO1'
,p_lov=>'.'||wwv_flow_imp.id(200046909137822815)||'.'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--xlarge'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '2',
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(606558324348689917)
,p_name=>'P20_DIABETICO'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(697841846143684898)
,p_prompt=>unistr('Voc\00EA \00E9 diab\00E9tico?')
,p_display_as=>'NATIVE_RADIOGROUP'
,p_named_lov=>'LOV_SIM_NAO1'
,p_lov=>'.'||wwv_flow_imp.id(200046909137822815)||'.'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--xlarge'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '2',
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(200040141203822807)
,p_validation_name=>'VLD-P20_IDADE'
,p_validation_sequence=>10
,p_validation=>'P20_IDADE'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Obrigat\00F3rio selecionar sua faixa et\00E1ria')
,p_always_execute=>'Y'
,p_when_button_pressed=>wwv_flow_imp.id(200037060561822803)
,p_associated_item=>wwv_flow_imp.id(606549509809689900)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(200040603466822807)
,p_validation_name=>'VLD-P20_ALTURA'
,p_validation_sequence=>20
,p_validation=>'P20_ALTURA'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Obrigat\00F3rio preencher sua Altura')
,p_always_execute=>'Y'
,p_when_button_pressed=>wwv_flow_imp.id(200037060561822803)
,p_associated_item=>wwv_flow_imp.id(606549931367689901)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(200040994712822807)
,p_validation_name=>'VLD-P20_PESO'
,p_validation_sequence=>30
,p_validation=>'P20_PESO'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Obrigat\00F3rio preencher seu Peso')
,p_always_execute=>'Y'
,p_when_button_pressed=>wwv_flow_imp.id(200037060561822803)
,p_associated_item=>wwv_flow_imp.id(606550307097689901)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(200041374274822808)
,p_validation_name=>'VLD-P20_CARDIACO'
,p_validation_sequence=>40
,p_validation=>'P20_CARDIACO'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Campo obrigat\00F3rio')
,p_always_execute=>'Y'
,p_when_button_pressed=>wwv_flow_imp.id(200037060561822803)
,p_associated_item=>wwv_flow_imp.id(606557484121689917)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(200041798266822808)
,p_validation_name=>'VLD-P20_FUMANTE'
,p_validation_sequence=>50
,p_validation=>'P20_FUMANTE'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Campo obrigat\00F3rio')
,p_always_execute=>'Y'
,p_when_button_pressed=>wwv_flow_imp.id(200037060561822803)
,p_associated_item=>wwv_flow_imp.id(606557941147689917)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(200042170971822808)
,p_validation_name=>'VLD-P20_DIABETICO'
,p_validation_sequence=>60
,p_validation=>'P20_DIABETICO'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Campo obrigat\00F3rio')
,p_always_execute=>'Y'
,p_when_button_pressed=>wwv_flow_imp.id(200037060561822803)
,p_associated_item=>wwv_flow_imp.id(606558324348689917)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(200038574696822805)
,p_validation_name=>'VLD-P20_PRESSAO_ALTA'
,p_validation_sequence=>70
,p_validation=>'P20_PRESSAO_ALTA'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Campo Obrigat\00F3rio')
,p_always_execute=>'Y'
,p_when_button_pressed=>wwv_flow_imp.id(200037060561822803)
,p_associated_item=>wwv_flow_imp.id(437728131966217753)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(200038965507822806)
,p_validation_name=>'VLD-P20_ASMA_BRONQUITE'
,p_validation_sequence=>80
,p_validation=>'P20_ASMA_BRONQUITE'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Campo Obrigat\00F3rio')
,p_always_execute=>'Y'
,p_when_button_pressed=>wwv_flow_imp.id(200037060561822803)
,p_associated_item=>wwv_flow_imp.id(437728508380217753)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(200039365192822806)
,p_validation_name=>'VLD-P20_GRAVIDA'
,p_validation_sequence=>90
,p_validation=>'P20_GRAVIDA'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Campo Obrigat\00F3rio')
,p_always_execute=>'Y'
,p_validation_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
' V_VALIDA NUMBER;',
'BEGIN',
' SELECT COUNT(1)',
'   INTO V_VALIDA',
'   FROM RMS_CLIENTE_BENEFICIARIO',
'  WHERE ID   = :P20_ID_BENEFICIARIO',
'    AND SEXO = ''F'';',
'',
' IF V_VALIDA > 0 THEN',
'  RETURN TRUE;',
' END IF;',
'END;'))
,p_validation_condition2=>'PLSQL'
,p_validation_condition_type=>'FUNCTION_BODY'
,p_when_button_pressed=>wwv_flow_imp.id(200037060561822803)
,p_associated_item=>wwv_flow_imp.id(437728969017217754)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(200039825990822806)
,p_validation_name=>'VLD-P20_AMAMENTANDO'
,p_validation_sequence=>100
,p_validation=>'P20_AMAMENTANDO'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Campo Obrigat\00F3rio')
,p_always_execute=>'Y'
,p_validation_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
' V_VALIDA NUMBER;',
'BEGIN',
' SELECT COUNT(1)',
'   INTO V_VALIDA',
'   FROM RMS_CLIENTE_BENEFICIARIO',
'  WHERE ID   = :P20_ID_BENEFICIARIO',
'    AND SEXO = ''F'';',
'',
' IF V_VALIDA > 0 THEN',
'  RETURN TRUE;',
' END IF;',
'END;'))
,p_validation_condition2=>'PLSQL'
,p_validation_condition_type=>'FUNCTION_BODY'
,p_when_button_pressed=>wwv_flow_imp.id(200037060561822803)
,p_associated_item=>wwv_flow_imp.id(437729361983217754)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(200038149769822805)
,p_validation_name=>'VLD-P20_ALGUM_MEDICAMENTO'
,p_validation_sequence=>120
,p_validation=>'P20_ALGUM_MEDICAMENTO'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Campo Obrigat\00F3rio')
,p_always_execute=>'Y'
,p_when_button_pressed=>wwv_flow_imp.id(200037060561822803)
,p_associated_item=>wwv_flow_imp.id(437740111148275503)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(200043291780822809)
,p_name=>'AD_ALGUM_MEDICAMENTO'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P20_ALGUM_MEDICAMENTO'
,p_condition_element=>'P20_ALGUM_MEDICAMENTO'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'1'
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(200043769861822811)
,p_event_id=>wwv_flow_imp.id(200043291780822809)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P20_QUAL_MEDICAMENTO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(200044330945822812)
,p_event_id=>wwv_flow_imp.id(200043291780822809)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P20_QUAL_MEDICAMENTO'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(200044646285822812)
,p_name=>'AD_ALERT_LIMITE_ATENGIDO'
,p_event_sequence=>20
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
,p_display_when_type=>'FUNCTION_BODY'
,p_display_when_cond=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'  if TO_NUMBER(:GLOBAL_LIMITE_CHAMADAS_TELE) <= TO_NUMBER(:P20_QTD_CHAMADAS_MES) then',
'    return true;',
'  end if;',
'end;'))
,p_display_when_cond2=>'PLSQL'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(200045188111822813)
,p_event_id=>wwv_flow_imp.id(200044646285822812)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'JAVASCRIPT_EXPRESSION'
,p_affected_elements=>'fncLimiteAtingido();'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(200045599024822813)
,p_name=>'AD_FOCUS'
,p_event_sequence=>30
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(200046062081822813)
,p_event_id=>wwv_flow_imp.id(200045599024822813)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SET_FOCUS'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P20_ALTURA'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(200042927098822809)
,p_process_sequence=>40
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_ADESAO_TELEMEDICINA'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'CURSOR C_DADOS IS',
'SELECT CLBE.ID',
' ,     CLI.ID ID_CLIENTE',
' ,     COTE.NOME_FORNECEDOR FORNECEDOR',
' ,     COTE.PAGINA_FLUXO',
' ,     NVL(CLBE.STATUS_PESSOA_TOPMED, 0) STATUS_TOPMED',
' ,     CLBE.DATA_STATUS_PESSOA_TOPMED',
' ,     NVL(CLBE.STATUS_PESSOA_ASQ, 0) STATUS_ASQ',
' ,     CLBE.DATA_STATUS_PESSOA_ASQ',
' ,     CLBE.ID_BENEFICIARIO_ASQ',
' ,     CLBE.ID_DSMPI_ASQ',
' ,     COTE.ATRIBUTO_CONTRATO',
' FROM RMS_CLIENTE_BENEFICIARIO CLBE',
' ,    VW_CONTRATO_TELEMEDICINA COTE',
' ,    RMS_CLIENTE CLI',
'WHERE CLBE.ID_CONTRATO_PLANO = COTE.ID_CONTRATO_PLANO',
'  AND CLBE.ID_CLIENTE        = CLI.ID',
'  AND CLBE.ID                = :GLOBAL_ID_CLIENTE_BENEFICIARIO;',
'--',
'V_DADOS C_DADOS%ROWTYPE;',
'V_ERRO  VARCHAR2(4000);',
'--',
'R_NO_DATA_FOUND EXCEPTION;',
'--',
'BEGIN',
'   --',
'    OPEN C_DADOS;',
'    FETCH C_DADOS INTO V_DADOS;',
'   --',
'    IF C_DADOS%NOTFOUND',
'     THEN',
'       RAISE R_NO_DATA_FOUND;',
'    END IF;',
'   --  ',
'    CLOSE C_DADOS;',
'   --',
'    IF V_DADOS.FORNECEDOR = ''TOPMED''',
'     THEN',
'       --',
'        PKG_INTEGRACOES_TOPMED.PRC_INCLUSAO_BENEFICIARIO_TOPMED(P_ID_CLIENTE_BENEFICIARIO => V_DADOS.ID,',
'											                    P_ID_CLIENTE              => V_DADOS.ID_CLIENTE);',
'       --',
'   --',
'    ELSIF V_DADOS.FORNECEDOR = ''ASQ''',
'     THEN',
'       --',
'        IF V_DADOS.ID_BENEFICIARIO_ASQ IS NULL',
'         THEN',
'           --',
'            PKG_INTEGRACOES_ASQ.PRC_INCLUSAO_BENENFICIARIO (P_ID_BENENFICIARIO     => V_DADOS.ID,',
'                                                            PO_ID_BENEFICIARIO_ASQ => V_DADOS.ID_BENEFICIARIO_ASQ, ',
'                                                            P_CODIGO_OPERADORA     => V_DADOS.ATRIBUTO_CONTRATO);',
'           --',
'        ELSIF V_DADOS.ID_BENEFICIARIO_ASQ IS NOT NULL',
'         THEN',
'           --',
'            PKG_INTEGRACOES_ASQ.PRC_ATUALIZA_BENEFICIARIO (P_ID_BENEFICIARIO => V_DADOS.ID, ',
'                                                           P_SITUACAO        => 1);',
'           --',
'        END IF;',
'       --',
'    END IF;  ',
'   --',
'    EXCEPTION',
'     WHEN R_NO_DATA_FOUND THEN',
unistr('      APEX_ERROR.ADD_ERROR (P_MESSAGE          => ''Dados do servi\00E7o n\00E3o encontrados. Entre em contato com nossa central.'','),
'                            P_DISPLAY_LOCATION => APEX_ERROR.C_INLINE_IN_NOTIFICATION );',
'',
'     WHEN OTHERS THEN',
'      V_ERRO := SQLERRM;',
'     -- ',
'      APEX_ERROR.ADD_ERROR (P_MESSAGE          => ''Ocorreu um erro! Info tecnica: '' || V_ERRO,',
'                           P_DISPLAY_LOCATION => APEX_ERROR.C_INLINE_IN_NOTIFICATION );',
'   --',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(200037060561822803)
,p_process_when=>'P20_TIPO_SERVICO'
,p_process_when_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_process_when2=>'Telemedicina'
,p_internal_uid=>80910493895780626
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(242221187300516219)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_ADESAO_TELEPSICOLOGIA'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'CURSOR C_DADOS IS',
'SELECT CLBE.ID',
' ,     CLI.ID ID_CLIENTE',
' ,     COTE.NOME_FORNECEDOR FORNECEDOR',
' ,     COTE.PAGINA_FLUXO',
' ,     NVL(CLBE.STATUS_PESSOA_TOPMED, 0) STATUS_TOPMED',
' ,     CLBE.DATA_STATUS_PESSOA_TOPMED',
' ,     NVL(CLBE.STATUS_PESSOA_ASQ, 0) STATUS_ASQ',
' ,     CLBE.DATA_STATUS_PESSOA_ASQ',
' ,     CLBE.ID_BENEFICIARIO_ASQ',
' ,     CLBE.ID_DSMPI_ASQ',
' ,     COTE.ATRIBUTO_CONTRATO',
' FROM RMS_CLIENTE_BENEFICIARIO CLBE',
' ,    VW_CONTRATO_TELEPSICOLOGIA COTE',
' ,    RMS_CLIENTE CLI',
'WHERE CLBE.ID_CONTRATO_PLANO = COTE.ID_CONTRATO_PLANO',
'  AND CLBE.ID_CLIENTE        = CLI.ID',
'  AND CLBE.ID                = :GLOBAL_ID_CLIENTE_BENEFICIARIO;',
'--',
'V_DADOS C_DADOS%ROWTYPE;',
'V_ERRO  VARCHAR2(4000);',
'--',
'R_NO_DATA_FOUND EXCEPTION;',
'--',
'BEGIN',
'   --',
'    OPEN C_DADOS;',
'    FETCH C_DADOS INTO V_DADOS;',
'   --',
'    IF C_DADOS%NOTFOUND',
'     THEN',
'       RAISE R_NO_DATA_FOUND;',
'    END IF;',
'   --  ',
'    CLOSE C_DADOS;',
'   --',
'    IF V_DADOS.FORNECEDOR = ''TOPMED''',
'     THEN',
'       --',
'        PKG_INTEGRACOES_TOPMED.PRC_INCLUSAO_BENEFICIARIO_TOPMED(P_ID_CLIENTE_BENEFICIARIO => V_DADOS.ID,',
'											                    P_ID_CLIENTE              => V_DADOS.ID_CLIENTE);',
'       --',
'   --',
'    ELSIF V_DADOS.FORNECEDOR = ''ASQ''',
'     THEN',
'       --',
'        IF V_DADOS.ID_BENEFICIARIO_ASQ IS NULL',
'         THEN',
'           --',
'            PKG_INTEGRACOES_ASQ.PRC_INCLUSAO_BENENFICIARIO (P_ID_BENENFICIARIO     => V_DADOS.ID,',
'                                                            PO_ID_BENEFICIARIO_ASQ => V_DADOS.ID_BENEFICIARIO_ASQ, ',
'                                                            P_CODIGO_OPERADORA     => V_DADOS.ATRIBUTO_CONTRATO);',
'           --',
'        ELSIF V_DADOS.ID_BENEFICIARIO_ASQ IS NOT NULL',
'         THEN',
'           --',
'            PKG_INTEGRACOES_ASQ.PRC_ATUALIZA_BENEFICIARIO (P_ID_BENEFICIARIO => V_DADOS.ID, ',
'                                                           P_SITUACAO        => 1);',
'           --',
'        END IF;',
'       --',
'    END IF;  ',
'   --',
'    EXCEPTION',
'     WHEN R_NO_DATA_FOUND THEN',
unistr('      APEX_ERROR.ADD_ERROR (P_MESSAGE          => ''Dados do servi\00E7o n\00E3o encontrados. Entre em contato com nossa central.'','),
'                            P_DISPLAY_LOCATION => APEX_ERROR.C_INLINE_IN_NOTIFICATION );',
'',
'     WHEN OTHERS THEN',
'      V_ERRO := SQLERRM;',
'     -- ',
'      APEX_ERROR.ADD_ERROR (P_MESSAGE          => ''Ocorreu um erro! Info tecnica: '' || V_ERRO,',
'                           P_DISPLAY_LOCATION => APEX_ERROR.C_INLINE_IN_NOTIFICATION );',
'   --',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(200037060561822803)
,p_process_when=>'P20_TIPO_SERVICO'
,p_process_when_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_process_when2=>'Psicologia On-line'
,p_internal_uid=>123088754097474036
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(153863168476277592)
,p_process_sequence=>60
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_ADESAO_APOIO_EMOCIONAL'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'CURSOR C_DADOS IS',
'SELECT CLBE.ID',
' ,     CLI.ID ID_CLIENTE',
' ,     COTE.NOME_FORNECEDOR FORNECEDOR',
' ,     COTE.PAGINA_FLUXO',
' ,     NVL(CLBE.STATUS_PESSOA_TOPMED, 0) STATUS_TOPMED',
' ,     CLBE.DATA_STATUS_PESSOA_TOPMED',
' ,     NVL(CLBE.STATUS_PESSOA_ASQ, 0) STATUS_ASQ',
' ,     CLBE.DATA_STATUS_PESSOA_ASQ',
' ,     CLBE.ID_BENEFICIARIO_ASQ',
' ,     CLBE.ID_DSMPI_ASQ',
' ,     COTE.ATRIBUTO_CONTRATO',
' FROM RMS_CLIENTE_BENEFICIARIO CLBE',
' ,    VW_CONTRATO_APOIO_EMOCIONAL COTE',
' ,    RMS_CLIENTE CLI',
'WHERE CLBE.ID_CONTRATO_PLANO = COTE.ID_CONTRATO_PLANO',
'  AND CLBE.ID_CLIENTE        = CLI.ID',
'  AND CLBE.ID                = :GLOBAL_ID_CLIENTE_BENEFICIARIO;',
'--',
'V_DADOS C_DADOS%ROWTYPE;',
'V_ERRO  VARCHAR2(4000);',
'--',
'R_NO_DATA_FOUND EXCEPTION;',
'--',
'BEGIN',
'   --',
'    OPEN C_DADOS;',
'    FETCH C_DADOS INTO V_DADOS;',
'   --',
'    IF C_DADOS%NOTFOUND',
'     THEN',
'       RAISE R_NO_DATA_FOUND;',
'    END IF;',
'   --  ',
'    CLOSE C_DADOS;',
'   --',
'    IF V_DADOS.FORNECEDOR = ''TOPMED''',
'     THEN',
'       --',
'        PKG_INTEGRACOES_TOPMED.PRC_INCLUSAO_BENEFICIARIO_TOPMED(P_ID_CLIENTE_BENEFICIARIO => V_DADOS.ID,',
'											                    P_ID_CLIENTE              => V_DADOS.ID_CLIENTE);',
'       --',
'   --',
'    ELSIF V_DADOS.FORNECEDOR = ''ASQ''',
'     THEN',
'       --',
'        IF V_DADOS.ID_BENEFICIARIO_ASQ IS NULL',
'         THEN',
'           --',
'            PKG_INTEGRACOES_ASQ.PRC_INCLUSAO_BENENFICIARIO (P_ID_BENENFICIARIO     => V_DADOS.ID,',
'                                                            PO_ID_BENEFICIARIO_ASQ => V_DADOS.ID_BENEFICIARIO_ASQ, ',
'                                                            P_CODIGO_OPERADORA     => V_DADOS.ATRIBUTO_CONTRATO);',
'           --',
'        ELSIF V_DADOS.ID_BENEFICIARIO_ASQ IS NOT NULL',
'         THEN',
'           --',
'            PKG_INTEGRACOES_ASQ.PRC_ATUALIZA_BENEFICIARIO (P_ID_BENEFICIARIO => V_DADOS.ID, ',
'                                                           P_SITUACAO        => 1);',
'           --',
'        END IF;',
'       --',
'    END IF;  ',
'   --',
'    EXCEPTION',
'     WHEN R_NO_DATA_FOUND THEN',
unistr('      APEX_ERROR.ADD_ERROR (P_MESSAGE          => ''Dados do servi\00E7o n\00E3o encontrados. Entre em contato com nossa central.'','),
'                            P_DISPLAY_LOCATION => APEX_ERROR.C_INLINE_IN_NOTIFICATION );',
'',
'     WHEN OTHERS THEN',
'      V_ERRO := SQLERRM;',
'     -- ',
'      APEX_ERROR.ADD_ERROR (P_MESSAGE          => ''Ocorreu um erro! Info tecnica: '' || V_ERRO,',
'                           P_DISPLAY_LOCATION => APEX_ERROR.C_INLINE_IN_NOTIFICATION );',
'   --',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(200037060561822803)
,p_process_when=>'P20_TIPO_SERVICO'
,p_process_when_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_process_when2=>'Apoio Emocional'
,p_internal_uid=>34730735273235409
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(179057566604713685)
,p_process_sequence=>70
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_ADESAO_APOIO_NUTRI'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'CURSOR C_DADOS IS',
'SELECT CLBE.ID',
' ,     CLI.ID ID_CLIENTE',
' ,     COTE.NOME_FORNECEDOR FORNECEDOR',
' ,     COTE.PAGINA_FLUXO',
' ,     NVL(CLBE.STATUS_PESSOA_TOPMED, 0) STATUS_TOPMED',
' ,     CLBE.DATA_STATUS_PESSOA_TOPMED',
' ,     NVL(CLBE.STATUS_PESSOA_ASQ, 0) STATUS_ASQ',
' ,     CLBE.DATA_STATUS_PESSOA_ASQ',
' ,     CLBE.ID_BENEFICIARIO_ASQ',
' ,     CLBE.ID_DSMPI_ASQ',
' ,     COTE.ATRIBUTO_CONTRATO',
' FROM RMS_CLIENTE_BENEFICIARIO CLBE',
' ,    VW_CONTRATO_APOIO_NUTRI COTE',
' ,    RMS_CLIENTE CLI',
'WHERE CLBE.ID_CONTRATO_PLANO = COTE.ID_CONTRATO_PLANO',
'  AND CLBE.ID_CLIENTE        = CLI.ID',
'  AND CLBE.ID                = :GLOBAL_ID_CLIENTE_BENEFICIARIO;',
'--',
'V_DADOS C_DADOS%ROWTYPE;',
'V_ERRO  VARCHAR2(4000);',
'--',
'R_NO_DATA_FOUND EXCEPTION;',
'--',
'BEGIN',
'   --',
'    OPEN C_DADOS;',
'    FETCH C_DADOS INTO V_DADOS;',
'   --',
'    IF C_DADOS%NOTFOUND',
'     THEN',
'       RAISE R_NO_DATA_FOUND;',
'    END IF;',
'   --  ',
'    CLOSE C_DADOS;',
'   --',
'    IF V_DADOS.FORNECEDOR = ''TOPMED''',
'     THEN',
'       --',
'        PKG_INTEGRACOES_TOPMED.PRC_INCLUSAO_BENEFICIARIO_TOPMED(P_ID_CLIENTE_BENEFICIARIO => V_DADOS.ID,',
'											                    P_ID_CLIENTE              => V_DADOS.ID_CLIENTE);',
'       --',
'   --',
'    ELSIF V_DADOS.FORNECEDOR = ''ASQ''',
'     THEN',
'       --',
'        IF V_DADOS.ID_BENEFICIARIO_ASQ IS NULL',
'         THEN',
'           --',
'            PKG_INTEGRACOES_ASQ.PRC_INCLUSAO_BENENFICIARIO (P_ID_BENENFICIARIO     => V_DADOS.ID,',
'                                                            PO_ID_BENEFICIARIO_ASQ => V_DADOS.ID_BENEFICIARIO_ASQ, ',
'                                                            P_CODIGO_OPERADORA     => V_DADOS.ATRIBUTO_CONTRATO);',
'           --',
'        ELSIF V_DADOS.ID_BENEFICIARIO_ASQ IS NOT NULL',
'         THEN',
'           --',
'            PKG_INTEGRACOES_ASQ.PRC_ATUALIZA_BENEFICIARIO (P_ID_BENEFICIARIO => V_DADOS.ID, ',
'                                                           P_SITUACAO        => 1);',
'           --',
'        END IF;',
'       --',
'    END IF;  ',
'   --',
'    EXCEPTION',
'     WHEN R_NO_DATA_FOUND THEN',
unistr('      APEX_ERROR.ADD_ERROR (P_MESSAGE          => ''Dados do servi\00E7o n\00E3o encontrados. Entre em contato com nossa central.'','),
'                            P_DISPLAY_LOCATION => APEX_ERROR.C_INLINE_IN_NOTIFICATION );',
'',
'     WHEN OTHERS THEN',
'      V_ERRO := SQLERRM;',
'     -- ',
'      APEX_ERROR.ADD_ERROR (P_MESSAGE          => ''Ocorreu um erro! Info tecnica: '' || V_ERRO,',
'                           P_DISPLAY_LOCATION => APEX_ERROR.C_INLINE_IN_NOTIFICATION );',
'   --',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(200037060561822803)
,p_process_when=>'P20_TIPO_SERVICO'
,p_process_when_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_process_when2=>'Apoio Nutri Online'
,p_internal_uid=>59925133401671502
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(200042461107822808)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Carrega Dados'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    SELECT FLOOR(MONTHS_BETWEEN(SYSDATE, TO_CHAR(DATA_NASCIMENTO, ''DD/MM/YYYY'')) / 12)',
'      INTO :P20_IDADE',
'      FROM RMS_CLIENTE_BENEFICIARIO',
'     WHERE ID = :GLOBAL_ID_CLIENTE_BENEFICIARIO;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>80910027904780625
);
wwv_flow_imp.component_end;
end;
/
