prompt --application/pages/page_00045
begin
--   Manifest
--     PAGE: 00045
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
 p_id=>45
,p_name=>'RMS-PORTAL-BENE-TELEMEDICINA REDIRECT PRODUTOS'
,p_alias=>'BNF-PORTAL-BENE-TELEMEDICINA-REDIRECT-PRODUTOS'
,p_step_title=>'Informativo'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.texto{',
'    font-size: 20px;',
'}',
'',
'#btnVoltar{',
'    width: 160px;',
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
'',
'#RegionInformativo_heading{',
'    font-size: 22px;',
'    font-weight: 600;',
'    margin-bottom: 10px;',
'    color: #333333;',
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
,p_step_template=>wwv_flow_imp.id(403879592100264662)
,p_page_template_options=>'#DEFAULT#'
,p_page_component_map=>'11'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(251252831416907074)
,p_plug_name=>'Informativo'
,p_region_name=>'RegionInformativo'
,p_region_template_options=>'#DEFAULT#:t-Region--textContent:t-Region--scrollBody:margin-left-sm'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_grid_column_span=>11
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="texto">',
unistr('Ol\00E1 &GLOBAL_NOME_USUARIO., n\00E3o identificamos saldo. Para realizar a Telemedicina \00E9 necess\00E1rio realizar a compra. <br><br>'),
'Basta clicar em <font color="red"> Pagamentos</font>.',
'</div>'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(256138904692824364)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(251252831416907074)
,p_button_name=>'BTN_MENU_PRINCIPAL'
,p_button_static_id=>'btnVoltar'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple:t-Button--iconLeft:t-Button--hoverIconPush:t-Button--gapRight:t-Button--gapTop'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>' Voltar'
,p_button_position=>'CLOSE'
,p_button_alignment=>'RIGHT'
,p_button_execute_validations=>'N'
,p_icon_css_classes=>' fa-arrow-left'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(256184796426705131)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(251252831416907074)
,p_button_name=>'BTN_PAGAMENTOS'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Pagamentos'
,p_button_position=>'CREATE'
,p_button_alignment=>'RIGHT'
,p_icon_css_classes=>'fa-plus-circle'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(256140627680824396)
,p_branch_name=>'BTN_VOLTAR'
,p_branch_action=>'f?p=&APP_ID.:&P45_PAGE_RETORNO.:&SESSION.::&DEBUG.:RP::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(256138904692824364)
,p_branch_sequence=>20
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(256184918138705132)
,p_branch_name=>'BTN_PAGAMENTOS'
,p_branch_action=>'f?p=&APP_ID.:43:&SESSION.::&DEBUG.:43::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>30
,p_branch_condition_type=>'REQUEST_IN_CONDITION'
,p_branch_condition=>'BTN_PAGAMENTOS'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(256139687713824391)
,p_name=>'AD_teste_dialog'
,p_event_sequence=>10
,p_triggering_element_type=>'JAVASCRIPT_EXPRESSION'
,p_triggering_element=>'window'
,p_triggering_condition_type=>'JAVASCRIPT_EXPRESSION'
,p_triggering_expression=>'window'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(256184952594705133)
,p_name=>'AD_BTN_PAGAMENTOS'
,p_event_sequence=>20
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(256185114708705134)
,p_event_id=>wwv_flow_imp.id(256184952594705133)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attribute_01=>'BTN_PAGAMENTOS'
,p_attribute_02=>'N'
);
wwv_flow_imp.component_end;
end;
/
