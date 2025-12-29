prompt --application/pages/page_00057
begin
--   Manifest
--     PAGE: 00057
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
 p_id=>57
,p_name=>unistr('RMS-SELECIONE O CART\00C3O (PROTOCOLO)')
,p_alias=>unistr('BNF-SELECIONE-O-CART\00C3O-PROTOCOLO')
,p_page_mode=>'MODAL'
,p_step_title=>'Pagamento de protocolo'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function fncExcluirCartao(idFormaPagamento) {',
'  ',
'        Swal.fire({',
unistr('        title: ''Aten\00E7\00E3o, deseja mesmo deletar esse cart\00E3o?'','),
'        icon: ''warning'',',
'        confirmButtonColor: ''#1f479a'',',
'		cancelButtonColor: ''#EC0000'',        ',
'        confirmButtonText: ''Sim'',',
'        showCancelButton: true,',
'		reverseButtons: true,',
unistr('        cancelButtonText: ''N\00E3o''}).then((result) => { if (result.value) {   '),
'                                                                           document.getElementById(''P44_ID_FORMA_PAGAMENTO_IUGU'').value = idFormaPagamento;',
'',
'                                                                           apex.submit(''ATUALIZA'');',
'                                                                           ',
'                                                                        }',
'                                                                }',
'                                                    );',
'    ',
'}'))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.t-Region .t-Region-body {',
'    padding: 16px;',
'    padding-top: 0px;',
'}',
'',
'.fa-2x, .fa-sm.fa-2x, .force-fa-lg .fa.fa-sm.fa-2x {',
'    font-size: 25px;',
'    color: #dc0000;',
'}',
'',
'.a-CardView-iconImg {',
'    width: 55px;',
'    height: 55px;',
'    border-radius: 10px;',
'    margin-top: -9px;',
'}',
'',
'.ButtonExcluir {',
'    text-align: right;',
'    margin-bottom: -15px;',
'    margin-top: -15px;',
'}',
'',
'.a-CardView-button {',
'    margin-top: -228px;',
'    --a-button-font-size: 12px;',
'    --a-button-line-height: 16px;',
'    --a-button-border-width: 0px;',
'    --a-button-border-radius: 2px;',
'    --a-button-background-color: transparent;',
'    --a-button-text-color: #dc0000;',
'    --a-button-shadow: 0 0 0 1px rgba(0, 0, 0, 0.125) inset;',
'    --a-button-hover-background-color: transparent;',
'    --a-button-hover-shadow: 0 0 0 1px rgb(255 0 0) inset;',
'    --a-button-active-background-color: #a90000;',
'    --a-button-focus-background-color: #ff2a2a;',
'    transition: background-color 0.2s ease, box-shadow 0.2s ease, color 0.2s ease;',
'}',
'',
'.a-CardView-actions {',
'    justify-content: flex-end;',
'}',
'',
'/*Icones Nav*/',
'.IconHome {',
'    background-image: url(#APP_IMAGES#home.png);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'.IconTeleconsulta {',
'    background-image: url(#APP_IMAGES#teleconsulta.png);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'.IconConsultas {',
'    background-image: url(#APP_IMAGES#consultas.png);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'.IconExames {',
'    background-image: url(#APP_IMAGES#exames.png);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'.IconAgendamentos {',
'    background-image: url(#APP_IMAGES#agendamento.png);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'.IconNotificacoes {',
'    background-image: url(#APP_IMAGES#notificacoes.png);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'.IconCarteirinha {',
'    background-image: url(#APP_IMAGES#carteirinha.png);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'.IconPerfil {',
'    background-image: url(#APP_IMAGES#perfil.png);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'.IconDependentes {',
'    background-image: url(#APP_IMAGES#perfil.png);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'.IconAjuda {',
'    background-image: url(#APP_IMAGES#ajuda.png);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'.IconMedicamentosFarmacias {',
'    background-image: url(#APP_IMAGES#medicamentos.png);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'/*TitleCards*/',
'.t-Cards--basic .t-Card-title {',
'    font-size: 15px;',
'    line-height: 2rem;',
'    margin: 0;',
'    overflow: hidden;',
'    margin-top: 20px;',
'    text-overflow: ellipsis;',
'    font-weight: bold;',
'    color: #333333;',
'}',
'',
'/*SubTitleCards*/',
'.t-Card-desc {',
'    color: #333333;',
'}',
'',
unistr('/*Espa\00E7o entre o title e a region*/'),
'.t-Region-headerItems--title {',
'    flex-grow: 1;',
'    text-align: left;',
'    padding: 1.5rem;',
'    padding-bottom: 15px;',
'    display: flex;',
'    align-items: center;',
'}',
'',
'/*BG Cards*/',
'.t-Cards--basic .t-Card-wrap {',
'    display: flex;',
'    flex-direction: column;',
'    overflow: hidden;',
'    border-radius: 8px;',
'    border-color: #E1E1E1;',
'    background-color: #f2f2f2;',
'}',
'',
'/*Botao Selecionar*/',
'.ButtonSelecione{',
'   text-align: right;',
'}',
'',
'#DIVButtonP7{',
'    background-color: #EC0000;',
'    border: transparent;',
'    color: #F0F0F0;',
'    font-size: 13px;',
'    vertical-align: middle;',
'    width: 120px;',
'    height: 30px;',
'    border-radius: 8px 0px 8px 8px;',
'    font-weight: 700;',
'}',
'',
'',
'.t-Region-body>.t-Cards {',
'    margin: 0;',
'    margin-top: 15px;',
'    margin-bottom: 15px;',
'}',
'',
'',
'',
'.t-Cards--basic .t-Card-icon {',
'    position: absolute;',
'    right: 16px;',
'    top: 12px;',
'    width: 32px;',
'    height: 32px;',
'    line-height: 32px;',
'}',
'',
'.t-Card-info {',
'    font-size: 1.1rem;',
'    line-height: 1.6rem;',
'    margin-top: 12px;',
'    overflow: hidden;',
'    text-overflow: ellipsis;',
'}',
'',
'.t-Cards--basic .t-Card-titleWrap {',
'    display: flex;',
'    flex-direction: column;',
'    justify-content: center;',
'    padding: 0px 64px 12px 16px;',
'    min-height: 50px;',
'    box-shadow: 0 -1px 0 rgba(0,0,0,0) inset;',
'}'))
,p_step_template=>wwv_flow_imp.id(251255879017003865)
,p_page_template_options=>'#DEFAULT#'
,p_dialog_height=>'500'
,p_dialog_width=>'1000'
,p_page_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#btnVoltar{',
'    width: 160px;',
'}',
'',
'#RegionCartoes_heading{',
'    margin-bottom: 10px;',
'    color: #333333;',
'    font-size: 22px;',
'    font-weight: 600;',
'}'))
,p_page_component_map=>'23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(299153943957021080)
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
 p_id=>wwv_flow_imp.id(306820478843122874)
,p_plug_name=>'LISTA_PAGAMENTO'
,p_region_template_options=>'#DEFAULT#:margin-right-lg'
,p_component_template_options=>'t-WizardSteps--displayLabels'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>40
,p_plug_display_point=>'REGION_POSITION_01'
,p_list_id=>wwv_flow_imp.id(223068833606213039)
,p_plug_source_type=>'NATIVE_LIST'
,p_list_template_id=>wwv_flow_imp.id(401135012686715776)
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(550835001495353375)
,p_plug_name=>unistr('Selecione o cart\00E3o')
,p_region_name=>'RegionCartoes'
,p_region_template_options=>'#DEFAULT#:t-Region--textContent:t-Region--scrollBody:margin-left-lg:margin-right-lg'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>30
,p_include_in_reg_disp_sel_yn=>'Y'
,p_location=>'WEB_SOURCE'
,p_web_src_module_id=>wwv_flow_imp.id(243373320700161551)
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_CARDS'
,p_plug_query_num_rows_type=>'SCROLL'
,p_plug_query_no_data_found=>unistr('Nenhum cart\00E3o cadastrado')
,p_show_total_row_count=>false
);
wwv_flow_imp_page.create_card(
 p_id=>wwv_flow_imp.id(223055816533201357)
,p_region_id=>wwv_flow_imp.id(550835001495353375)
,p_layout_type=>'ROW'
,p_title_adv_formatting=>false
,p_title_column_name=>'NOMETITULAR'
,p_sub_title_adv_formatting=>false
,p_sub_title_column_name=>'NUMEROEXIBICAO'
,p_body_adv_formatting=>false
,p_second_body_adv_formatting=>false
,p_icon_source_type=>'URL'
,p_icon_image_url=>'#APP_IMAGES#&BANDEIRA..png'
,p_icon_css_classes=>'iconeCartao'
,p_icon_position=>'START'
,p_media_adv_formatting=>false
,p_pk1_column_name=>'IDCARTAOFORMAPAGAMENTO'
);
wwv_flow_imp_page.create_card_action(
 p_id=>wwv_flow_imp.id(223056245869201358)
,p_card_id=>wwv_flow_imp.id(223055816533201357)
,p_action_type=>'FULL_CARD'
,p_display_sequence=>15
,p_link_target_type=>'REDIRECT_PAGE'
,p_link_target=>'f?p=&APP_ID.:58:&SESSION.::&DEBUG.::P58_ID_FORMA_PAGAMENTO,P58_VALOR,P58_ID_PROTOCOLO:&IDCARTAOFORMAPAGAMENTO.,&P57_VALOR.,&P57_ID_PROTOCOLO.'
);
wwv_flow_imp_shared.create_web_source_comp_param(
 p_id=>wwv_flow_imp.id(223056963694201363)
,p_page_id=>57
,p_web_src_param_id=>wwv_flow_imp.id(243379008800208676)
,p_page_plug_id=>wwv_flow_imp.id(550835001495353375)
,p_value_type=>'ITEM'
,p_value=>'GLOBAL_ID_BENEFICIARIO_IUGU'
);
wwv_flow_imp_shared.create_web_source_comp_param(
 p_id=>wwv_flow_imp.id(223057435957201364)
,p_page_id=>57
,p_web_src_param_id=>wwv_flow_imp.id(243376440945174845)
,p_page_plug_id=>wwv_flow_imp.id(550835001495353375)
,p_value_type=>'NULL'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(223054328766201349)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(299153943957021080)
,p_button_name=>'BTN_VOLTAR'
,p_button_static_id=>'btnVoltar'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple:t-Button--iconLeft:t-Button--hoverIconPush:t-Button--gapRight'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Voltar'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'LEFT'
,p_button_execute_validations=>'N'
,p_icon_css_classes=>'fa-arrow-left'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(223054826284201350)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(299153943957021080)
,p_button_name=>'BTN_PROXIMO'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--iconRight:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>unistr('Pr\00F3ximo')
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'RIGHT'
,p_button_condition_type=>'NEVER'
,p_icon_css_classes=>'fa-arrow-right'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(223057834083201364)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(550835001495353375)
,p_button_name=>'BTN_NOVO_CARTAO'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--iconLeft:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>unistr('Novo Cart\00E3o')
,p_button_position=>'TOP'
,p_button_alignment=>'RIGHT'
,p_icon_css_classes=>'fa-plus-circle'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(223060460728201397)
,p_branch_name=>'BTN_VOLTAR'
,p_branch_action=>'f?p=&APP_ID.:3:&SESSION.::&DEBUG.:RP,::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(223054328766201349)
,p_branch_sequence=>20
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(223060044950201397)
,p_branch_name=>'BTN_CRIAR'
,p_branch_action=>'f?p=&APP_ID.:42:&SESSION.::&DEBUG.:RP,42:P42_RETORNA_PAGINA:57&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(223057834083201364)
,p_branch_sequence=>50
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220548632273035956)
,p_name=>'P57_ID_PROTOCOLO'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(550835001495353375)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(220548859254035958)
,p_name=>'P57_VALOR'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(550835001495353375)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(223058299707201365)
,p_name=>'P57_ID_FORMA_PAGAMENTO_IUGU'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(550835001495353375)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(223059057279201392)
,p_name=>'AD_ATUALIZA'
,p_event_sequence=>10
,p_condition_element=>'P57_ID_FORMA_PAGAMENTO_IUGU'
,p_triggering_condition_type=>'NOT_NULL'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(223059591516201395)
,p_event_id=>wwv_flow_imp.id(223059057279201392)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attribute_01=>'EXCLUIR_CARTAO'
,p_attribute_02=>'Y'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(223058632888201391)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_EXCLUSAO_CARTAO'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
' ',
' PKG_INTEGRACOES_IUGU.PRC_EXCLUSAO_FORMAPAGAMENTO_IUGU(P_ID_BENEFICIARIO_IUGU    => :GLOBAL_ID_BENEFICIARIO_IUGU,',
'                                                                    P_ID_FORMA_PAGAMENTO      => :P57_ID_FORMA_PAGAMENTO_IUGU);',
'',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'EXCLUIR_CARTAO'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_process_success_message=>unistr('Exclu\00EDdo com Sucesso')
,p_internal_uid=>103926199685159208
);
wwv_flow_imp.component_end;
end;
/
