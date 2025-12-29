prompt --application/pages/page_00037
begin
--   Manifest
--     PAGE: 00037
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
 p_id=>37
,p_name=>'RMS-PORTAL-BENE-FALE CONOSCO'
,p_alias=>'PNB-FALE-CONOSCO'
,p_page_mode=>'MODAL'
,p_step_title=>'Fale conosco'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function fncTelefone(){',
'  Swal.fire({icon: ''warning'',',
unistr('             title: ''Solicite o Atendimento pelo n\00FAmero &GLOBAL_TELEFONE_CENTRAL.'','),
'             showConfirmButton: false,',
'             timer: 5000',
'           })',
'}',
'',
'function fncTelefone_2(){',
'    ',
'    Swal.fire({',
'      title: ''<strong>Central de atendimento</strong>'',',
'      icon: ''warning'',',
'      html: ''<strong><h1>&GLOBAL_TELEFONE_CENTRAL.</h1></strong>'',',
'      showCloseButton: true,',
'      showCancelButton: false,',
'      focusConfirm: false,',
'      confirmButtonText: ''Clique para ligar''',
'      }).then((result) => { ',
'     ',
'       if (result.value) { ',
'                           window.open("tel:&GLOBAL_TELEFONE_CENTRAL.");',
'                           }                        ',
'                         })',
'   };',
'',
'function BtnWhats(){',
' var URL = "https://wa.me/55&GLOBAL_TELEFONE_WHATSAPP.?text=Produto: &GLOBAL_NOME_PLANO.  | Nome: &GLOBAL_NOME_USUARIO. | CPF: &GLOBAL_CPF_MASCARA. | Pode me ajudar?";',
' var win = window.open(URL, "_blank");',
'}',
'',
'	',
''))
,p_javascript_code_onload=>wwv_flow_string.join(wwv_flow_t_varchar2(
'',
''))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.t-Region-title {',
'    width: 65%;',
'}'))
,p_step_template=>wwv_flow_imp.id(251255879017003865)
,p_page_template_options=>'#DEFAULT#'
,p_dialog_height=>'800'
,p_dialog_width=>'1200'
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(219637966799972135)
,p_plug_name=>'Buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401049327609715723)
,p_plug_display_sequence=>10
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_point=>'REGION_POSITION_03'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(434310960118113440)
,p_plug_name=>unistr('Qual canal de atendimento \00E9 de sua prefer\00EAncia?')
,p_region_name=>'RegionCanalPreferencia'
,p_region_template_options=>'#DEFAULT#:t-Region--stacked:t-Region--scrollBody:t-Form--labelsAbove:margin-top-md'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(259459276914596731)
,p_plug_name=>unistr('Se preferir, preencha o formul\00E1rio abaixo para nos enviar uma mensagem')
,p_region_name=>'subTitle'
,p_parent_plug_id=>wwv_flow_imp.id(434310960118113440)
,p_region_template_options=>'#DEFAULT#:t-Region--textContent:t-Region--scrollBody:margin-top-md'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(260676652799305750)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(219637966799972135)
,p_button_name=>'CANCEL'
,p_button_static_id=>'btnVoltarMenu'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple:t-Button--iconLeft:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Voltar'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'LEFT'
,p_button_redirect_url=>'f?p=&APP_ID.:6:&SESSION.::&DEBUG.:6::'
,p_icon_css_classes=>'fa-arrow-left'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(260730140053977616)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(219637966799972135)
,p_button_name=>'ENVIAR'
,p_button_static_id=>'btnSolicitarAgendamento'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--iconLeft:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Enviar mensagem'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'RIGHT'
,p_button_redirect_url=>'javascript:saveButtonMessage(''ENVIAR'', ''Deseja realmente enviar?'');'
,p_icon_css_classes=>'fa-send'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(261166249746455210)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(434310960118113440)
,p_button_name=>'BTN_ATENDIMENTO_TELEFONE'
,p_button_static_id=>'btnTelefone'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--danger:t-Button--iconLeft:t-Button--hoverIconPush:t-Button--gapLeft:t-Button--gapRight'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Telefone'
,p_button_position=>'COPY'
,p_button_alignment=>'RIGHT'
,p_button_redirect_url=>'javascript:fncTelefone_2();'
,p_icon_css_classes=>'fa-volume-control-phone'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(261165469560455209)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(434310960118113440)
,p_button_name=>'BTN_ATENDIMENTO_WHATS'
,p_button_static_id=>'BtnWhatsApp'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--danger:t-Button--iconLeft:t-Button--hoverIconPush:t-Button--gapLeft'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'WhatsApp'
,p_button_position=>'COPY'
,p_button_alignment=>'RIGHT'
,p_button_redirect_url=>'javascript:BtnWhats();'
,p_icon_css_classes=>'fa-phone'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(199101639176432901)
,p_branch_name=>'Go to page 37'
,p_branch_action=>'f?p=&APP_ID.:37:&SESSION.::&DEBUG.:37::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(260730140053977616)
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(130757101931671982)
,p_name=>'P37_ID_CANAL_CONTATO'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(259459276914596731)
,p_prompt=>'Qual o canal que devemos retornar?'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT NOME_CANAL_CONTATO NOME_CANAL_CONTATO, ',
'       ID_CANAL_CONTATO',
'  FROM CRM_CANAL_CONTATO',
' WHERE STATUS = 1',
'   AND TIPO_CANAL_CONTATO = ''RETORNO''',
'   AND ID_CANAL_CONTATO != 11'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Selecione -'
,p_cHeight=>1
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(130768019212701436)
,p_name=>'P37_PERIODO'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(259459276914596731)
,p_prompt=>unistr('Qual o melhor per\00EDodo para retornarmos?')
,p_display_as=>'NATIVE_CHECKBOX'
,p_lov=>unistr('STATIC2:Manh\00E3 - 8:00 as 11:59;Manh\00E3,Tarde - 12:00 as 17:59;Tarde,Noite - 18:00 as 19:59;Noite,Todos os Per\00EDodos;INDIFERENTE')
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--stretchInputs'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '4')).to_clob
,p_multi_value_type=>'SEPARATED'
,p_multi_value_separator=>':'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(130768361641701440)
,p_name=>'P37_DIA_SEMANA'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(259459276914596731)
,p_prompt=>'Qual o melhor dia da semana para retornarmos?'
,p_display_as=>'NATIVE_CHECKBOX'
,p_lov=>unistr('STATIC2:Segunda-Feira;2,Ter\00E7a-Feira;3,Quarta-Feira;4,Quinta-Feira;5,Sexta-Feira;6,S\00E1bado;7,Todos os Dias;8')
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--stretchInputs'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '7')).to_clob
,p_multi_value_type=>'SEPARATED'
,p_multi_value_separator=>':'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(130769536373701446)
,p_name=>'P37_DSP_CELULAR_BENEFICIARIO'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(259459276914596731)
,p_prompt=>'Celular'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(130769983206701446)
,p_name=>'P37_DSP_WHATSAPP'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(259459276914596731)
,p_prompt=>'Whatsapp'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_begin_on_new_field=>'N'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(130770368145701447)
,p_name=>'P37_DSP_TELEFONE_BENEFICIARIO'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(259459276914596731)
,p_prompt=>'Telefone'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_begin_on_new_field=>'N'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_item_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT NVL(',
'(SELECT TELEFONE_FIXO',
'  FROM RMS_CLIENTE_BENEFICIARIO',
' WHERE ID = :P37_ID_BENEFICIARIO), ''SEM TELEFONE'') ',
'FROM DUAL'))
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(130770823569701449)
,p_name=>'P37_DSP_EMAIL_BENEFICIARIO'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(259459276914596731)
,p_prompt=>'Email'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_begin_on_new_field=>'N'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(179668695625845532)
,p_name=>'P37_AREA_AFETADA_RECLAMACAO'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(259459276914596731)
,p_prompt=>unistr('\00C1rea Afetada')
,p_placeholder=>'- Digite aqui -'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cMaxlength=>4000
,p_cHeight=>8
,p_begin_on_new_line=>'N'
,p_begin_on_new_field=>'N'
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
 p_id=>wwv_flow_imp.id(199101422104432898)
,p_name=>'P37_OUT_NUM_PROTOCOLO'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(434310960118113440)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(259457330342596712)
,p_name=>'P37_ID_TIPO_SOLICITACAO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(259459276914596731)
,p_prompt=>unistr('Tipo de solicita\00E7\00E3o')
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select NOME_TIPO_SOLICITACAO, ',
'       ID_TIPO_SOLICITACAO',
'  from crm_tipo_solicitacao',
' where ID_TIPO_SOLICITACAO in (6, 7, 10, 11, 12, 13, 24);'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>unistr('- Selecione o Tipo da Solicita\00E7\00E3o -')
,p_cHeight=>1
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_icon_css_classes=>'fa-search'
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(259457510694596713)
,p_name=>'P37_DESCRICAO'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(259459276914596731)
,p_prompt=>'Mensagem'
,p_placeholder=>'- Preencha aqui -'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cMaxlength=>4000
,p_cHeight=>8
,p_field_template=>wwv_flow_imp.id(401136987391715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'Y',
  'resizable', 'N',
  'trim_spaces', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(259458001177596718)
,p_name=>'P37_RETORNO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(434310960118113440)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(265203475340841782)
,p_name=>'P37_MENSAGEM'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(434310960118113440)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(259457721058596715)
,p_validation_name=>'VLD_TIPO_SOLICITACAO'
,p_validation_sequence=>10
,p_validation=>'P37_ID_TIPO_SOLICITACAO'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Escolha o tipo da solicita\00E7\00E3o.')
,p_when_button_pressed=>wwv_flow_imp.id(260730140053977616)
,p_associated_item=>wwv_flow_imp.id(259457330342596712)
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(259457747113596716)
,p_validation_name=>'VLD_DESCRICAO'
,p_validation_sequence=>20
,p_validation=>'P37_DESCRICAO'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'Preencha a mensagem'
,p_when_button_pressed=>wwv_flow_imp.id(260730140053977616)
,p_associated_item=>wwv_flow_imp.id(259457510694596713)
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(209495535299535017)
,p_validation_name=>'VLD_PERIODO'
,p_validation_sequence=>30
,p_validation=>'P37_PERIODO'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Favor preencher o per\00EDodo.')
,p_when_button_pressed=>wwv_flow_imp.id(260730140053977616)
,p_associated_item=>wwv_flow_imp.id(130768019212701436)
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(209495637222535018)
,p_validation_name=>'VLD_DIA_SEMANA'
,p_validation_sequence=>40
,p_validation=>'P37_DIA_SEMANA'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'Favor preencher o dia da semana.'
,p_when_button_pressed=>wwv_flow_imp.id(260730140053977616)
,p_associated_item=>wwv_flow_imp.id(130768361641701440)
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(209495791343535019)
,p_validation_name=>'VLD_ID_CANAL_CONTATO'
,p_validation_sequence=>50
,p_validation=>'P37_ID_CANAL_CONTATO'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'Favor preencher o canal de contato.'
,p_when_button_pressed=>wwv_flow_imp.id(260730140053977616)
,p_associated_item=>wwv_flow_imp.id(130757101931671982)
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(209495856524535020)
,p_validation_name=>'VLD_ID_CANAL_CONTATO_WHATS'
,p_validation_sequence=>60
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF :P37_ID_CANAL_CONTATO = 8 AND :P37_DSP_WHATSAPP IS NULL THEN',
' RETURN FALSE;',
'END IF;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>unistr('Para prosseguir \00E9 necess\00E1rio atualizar o seu cadastro. ')
,p_when_button_pressed=>wwv_flow_imp.id(260730140053977616)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(209496154727535023)
,p_validation_name=>'VLD_ID_CANAL_CONTATO_TELEFONE'
,p_validation_sequence=>70
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
' IF :P37_ID_CANAL_CONTATO = 9 AND :P37_DSP_TELEFONE_BENEFICIARIO IS NULL THEN',
'  RETURN FALSE;',
' END IF;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>unistr('Para prosseguir \00E9 necess\00E1rio atualizar o seu cadastro. ')
,p_when_button_pressed=>wwv_flow_imp.id(260730140053977616)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(209496065194535022)
,p_validation_name=>'VLD_ID_CANAL_CONTATO_EMAIL'
,p_validation_sequence=>80
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF :P37_ID_CANAL_CONTATO = 10 AND :P37_DSP_EMAIL_BENEFICIARIO IS NULL THEN',
' RETURN FALSE;',
'END IF;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>unistr('Para prosseguir \00E9 necess\00E1rio atualizar o seu cadastro. ')
,p_when_button_pressed=>wwv_flow_imp.id(260730140053977616)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(209495939447535021)
,p_validation_name=>'VLD_ID_CANAL_CONTATO_CELULAR'
,p_validation_sequence=>90
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF :P37_ID_CANAL_CONTATO = 15 AND :P37_DSP_CELULAR_BENEFICIARIO IS NULL THEN',
' RETURN FALSE;',
'END IF;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>unistr('Para prosseguir \00E9 necess\00E1rio atualizar o seu cadastro. ')
,p_when_button_pressed=>wwv_flow_imp.id(260730140053977616)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(179668736446845533)
,p_name=>'AD-MOSTRA-RECLAMACAO'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P37_ID_TIPO_SOLICITACAO'
,p_condition_element=>'P37_ID_TIPO_SOLICITACAO'
,p_triggering_condition_type=>'IN_LIST'
,p_triggering_expression=>'10, 13'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(179668853919845534)
,p_event_id=>wwv_flow_imp.id(179668736446845533)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P37_AREA_AFETADA_RECLAMACAO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(179668951291845535)
,p_event_id=>wwv_flow_imp.id(179668736446845533)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P37_AREA_AFETADA_RECLAMACAO'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(130757452318674778)
,p_name=>'AD_ID_CANAL_CONTATO_NULL'
,p_event_sequence=>20
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P37_ID_CANAL_CONTATO'
,p_triggering_condition_type=>'NULL'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(130757916286674779)
,p_event_id=>wwv_flow_imp.id(130757452318674778)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P37_DSP_CELULAR_BENEFICIARIO,P37_DSP_TELEFONE_BENEFICIARIO,P37_DSP_EMAIL_BENEFICIARIO,P37_DSP_WHATSAPP'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(130758314876677199)
,p_name=>'AD_ID_CANAL_CONTATO_WHATSAPP'
,p_event_sequence=>30
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P37_ID_CANAL_CONTATO'
,p_condition_element=>'P37_ID_CANAL_CONTATO'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'8'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(130758666370677200)
,p_event_id=>wwv_flow_imp.id(130758314876677199)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P37_DSP_WHATSAPP'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(130759183707677200)
,p_event_id=>wwv_flow_imp.id(130758314876677199)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P37_DSP_TELEFONE_BENEFICIARIO,P37_DSP_EMAIL_BENEFICIARIO,P37_DSP_CELULAR_BENEFICIARIO'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(130759608770678528)
,p_name=>'AD_ID_CANAL_CONTATO_CELULAR'
,p_event_sequence=>40
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P37_ID_CANAL_CONTATO'
,p_condition_element=>'P37_ID_CANAL_CONTATO'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'15'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(130759970746678528)
,p_event_id=>wwv_flow_imp.id(130759608770678528)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P37_DSP_CELULAR_BENEFICIARIO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(130760462736678529)
,p_event_id=>wwv_flow_imp.id(130759608770678528)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P37_DSP_TELEFONE_BENEFICIARIO,P37_DSP_EMAIL_BENEFICIARIO,P37_DSP_WHATSAPP'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(130760892036680273)
,p_name=>'AD_ID_CANAL_CONTATO_TELEFONE'
,p_event_sequence=>50
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P37_ID_CANAL_CONTATO'
,p_condition_element=>'P37_ID_CANAL_CONTATO'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'9'
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(130761241535680273)
,p_event_id=>wwv_flow_imp.id(130760892036680273)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P37_DSP_TELEFONE_BENEFICIARIO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(130761735257680274)
,p_event_id=>wwv_flow_imp.id(130760892036680273)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P37_DSP_CELULAR_BENEFICIARIO,P37_DSP_EMAIL_BENEFICIARIO,P37_DSP_WHATSAPP'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(130762138207681608)
,p_name=>'AD_ID_CANAL_CONTATO_EMAIL'
,p_event_sequence=>60
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P37_ID_CANAL_CONTATO'
,p_condition_element=>'P37_ID_CANAL_CONTATO'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'10'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(130762567244681609)
,p_event_id=>wwv_flow_imp.id(130762138207681608)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P37_DSP_EMAIL_BENEFICIARIO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(130763091218681610)
,p_event_id=>wwv_flow_imp.id(130762138207681608)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P37_DSP_CELULAR_BENEFICIARIO,P37_DSP_TELEFONE_BENEFICIARIO,P37_DSP_WHATSAPP'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(130763467246682967)
,p_name=>'AD_ID_CANAL_CONTATO_OUTROS'
,p_event_sequence=>70
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P37_ID_CANAL_CONTATO'
,p_condition_element=>'P37_ID_CANAL_CONTATO'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'11'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(130763880264682968)
,p_event_id=>wwv_flow_imp.id(130763467246682967)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P37_OUTRO_TELEFONE'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(130764347382682968)
,p_event_id=>wwv_flow_imp.id(130763467246682967)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P37_DSP_CELULAR_BENEFICIARIO,P37_DSP_TELEFONE_BENEFICIARIO,P37_DSP_EMAIL_BENEFICIARIO,P37_DSP_WHATSAPP'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(130771550179703612)
,p_name=>'AD_HORARIO_RETORNO_CHECKBOX'
,p_event_sequence=>80
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P37_PERIODO'
,p_condition_element=>'P37_PERIODO'
,p_triggering_condition_type=>'IN_LIST'
,p_triggering_expression=>'INDIFERENTE'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(130772019645703614)
,p_event_id=>wwv_flow_imp.id(130771550179703612)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'$(''#P37_PERIODO_0'').prop(''checked'', false);',
'$(''#P37_PERIODO_1'').prop(''checked'', false);',
'$(''#P37_PERIODO_2'').prop(''checked'', false);',
'',
'$(''#P37_PERIODO_0:not(:checked)'').prop(''disabled'', true);',
'$(''#P37_PERIODO_1:not(:checked)'').prop(''disabled'', true);',
'$(''#P37_PERIODO_2:not(:checked)'').prop(''disabled'', true);'))
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(130772477044703615)
,p_event_id=>wwv_flow_imp.id(130771550179703612)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'apex.item("P37_PERIODO").enable();'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(130772913767705207)
,p_name=>'AD_DIA_RETORNO_CHECKBOX'
,p_event_sequence=>90
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P37_DIA_SEMANA'
,p_condition_element=>'P37_DIA_SEMANA'
,p_triggering_condition_type=>'IN_LIST'
,p_triggering_expression=>'8'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(130773273213705208)
,p_event_id=>wwv_flow_imp.id(130772913767705207)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'$(''#P37_DIA_SEMANA_0'').prop(''checked'', false);',
'$(''#P37_DIA_SEMANA_1'').prop(''checked'', false);',
'$(''#P37_DIA_SEMANA_2'').prop(''checked'', false);',
'$(''#P37_DIA_SEMANA_3'').prop(''checked'', false);',
'$(''#P37_DIA_SEMANA_4'').prop(''checked'', false);',
'$(''#P37_DIA_SEMANA_5'').prop(''checked'', false);',
'',
'$(''#P37_DIA_SEMANA_0:not(:checked)'').prop(''disabled'', true);',
'$(''#P37_DIA_SEMANA_1:not(:checked)'').prop(''disabled'', true);',
'$(''#P37_DIA_SEMANA_2:not(:checked)'').prop(''disabled'', true);',
'$(''#P37_DIA_SEMANA_3:not(:checked)'').prop(''disabled'', true);',
'$(''#P37_DIA_SEMANA_4:not(:checked)'').prop(''disabled'', true);',
'$(''#P37_DIA_SEMANA_5:not(:checked)'').prop(''disabled'', true);'))
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(130773754173705208)
,p_event_id=>wwv_flow_imp.id(130772913767705207)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'apex.item("P37_DIA_SEMANA").enable();'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(130784339533756257)
,p_name=>'AD_CHECKBOX_COMPLEMENTO'
,p_event_sequence=>100
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexbeforepagesubmit'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(130784812326756258)
,p_event_id=>wwv_flow_imp.id(130784339533756257)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'apex.item("P37_PERIODO").enable();',
'apex.item("P37_DIA_SEMANA").enable();',
''))
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(130783151256746078)
,p_process_sequence=>30
,p_process_point=>'AFTER_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_CARREGA_DADOS'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'SELECT TELEFONE_FIXO,',
'       CELULAR,',
'       EMAIL,',
'       WHATSAPP',
'  INTO :P37_DSP_TELEFONE_BENEFICIARIO,',
'       :P37_DSP_CELULAR_BENEFICIARIO,',
'       :P37_DSP_EMAIL_BENEFICIARIO,',
'       :P37_DSP_WHATSAPP',
'  FROM RMS_CLIENTE_BENEFICIARIO',
' WHERE ID = :GLOBAL_ID_CLIENTE_BENEFICIARIO;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>11650718053703895
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(259457597201596714)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_FALE_CONSCO'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
' PKG_RMS_PORTAL.PRC_API_FALE_CONOSCO(P_ID_CLIENTE_BENEFICIARIO     => :GLOBAL_ID_CLIENTE_BENEFICIARIO,',
'                                     P_ID_TIPO_SOLICITACAO         => :P37_ID_TIPO_SOLICITACAO,',
'                                     P_DESCRICAO                   => :P37_DESCRICAO,',
'                                     P_ID_CANAL_CONTATO            => 3,',
'                                     P_AREA_AFETADA                => :P37_AREA_AFETADA_RECLAMACAO,',
'                                     P_PREFERENCIA_HORARIO_RETORNO => :P37_PERIODO,',
'                                     P_PREFERENCIA_DIA_RETORNO     => :P37_DIA_SEMANA,',
'                                     PO_NUMERO_PROTOCOLO           => :P37_OUT_NUM_PROTOCOLO,',
'                                     PO_RETORNO                    => :P37_RETORNO,',
'                                     PO_MENSAGEM_RETORNO           => :P37_MENSAGEM);',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(260730140053977616)
,p_process_success_message=>'&P37_MENSAGEM.'
,p_internal_uid=>140325163998554531
);
wwv_flow_imp.component_end;
end;
/
