prompt --application/pages/page_09995
begin
--   Manifest
--     PAGE: 09995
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
 p_id=>9995
,p_name=>'RMS-DESCONTO E CASHBACK'
,p_alias=>'RMS-DESCONTO-E-CASHBACK'
,p_page_mode=>'MODAL'
,p_step_title=>'RMS-DESCONTO E CASHBACK'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function fncRedirect(){',
'  console.log(''CHAMOU'');',
'  window.open(''https://redetotalbeneficios.convenia.com.br/entrar'');',
'};',
'',
'function ConfirmNovaAba(p_message){',
'	',
'	var mensagem = p_message;',
'',
'       if (mensagem == '''') {',
'		   mensagem = ''Deseja acessar em nova aba?'';',
'	   }',
'	',
'        Swal.fire({',
'        title: p_message,',
'        icon: ''question'',',
'        confirmButtonColor: ''#00e1fb'',',
'        cancelButtonColor: ''#9E9E9E'',',
'		color: ''#212121'',',
'		confirmButtonText: ''Sim'',',
'        showCancelButton: true,        ',
unistr('        cancelButtonText: ''N\00E3o'','),
'		reverseButtons: true,',
'        cancelButtonAriaLabel: ''Thumbs down''}).then((result) => { if (result.value) { ',
'                                                                                      //apex.submit(p_request);',
'                                                                                      apex.navigation.openInNewWindow(''https://redetotalbeneficios.convenia.com.br/entrar?redirectTo=%2F'');',
'                                                                                    }',
'                                                                }',
'                                                    );',
'}',
'',
'function BtnWhats(){',
' var URL = "http://wppredirect.tk/go/?p=555511983500126&m=Produto: &GLOBAL_NOME_PLANO.  | Nome: &GLOBAL_NOME_USUARIO. | CPF: &GLOBAL_CPF_MASCARA. | Pode me ajudar?";',
' var win = window.open(URL, "_blank");',
'}',
''))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.t-Region--noUI>.t-Region-bodyWrap>.t-Region-body {',
'    text-align: -webkit-center;',
'}',
''))
,p_step_template=>wwv_flow_imp.id(251255879017003865)
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'10'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(262756461668568491)
,p_plug_name=>'IMG'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--removeHeader js-removeLandmark:t-Region--noUI:t-Region--scrollBody:margin-left-md:margin-right-sm'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>50
,p_include_in_reg_disp_sel_yn=>'Y'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'if :GLOBAL_ID_CLIENTE_CONTRATO in (100577963,100577957) then',
'  htp.p(''<a href="https://redetotalbeneficios.convenia.com.br/entrar?redirectTo=%2F" target="_blank"><img src="https://imagens-portais.s3.us-east-1.amazonaws.com/portal-rms/desconto-cash-back-mobile.png" style="height: 50rem;"> </a>'');',
'else',
'  htp.p(''<a href="https://redetotalbeneficios.convenia.com.br/entrar?redirectTo=%2F" target="_blank"><img src="https://imagens-portais.s3.us-east-1.amazonaws.com/portal-rms/desconto-cash-back-mobile.png" style="height: 50rem;"> </a>'');',
'end if;'))
,p_plug_source_type=>'NATIVE_PLSQL'
,p_plug_display_condition_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_plug_display_when_condition=>'P9995_STATUS_CONVENIA'
,p_plug_display_when_cond2=>'1'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(262756687488568493)
,p_plug_name=>'ERRO'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--removeHeader js-removeLandmark:t-Region--noUI:t-Region--scrollBody:margin-right-sm'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>60
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_source=>'<CENTER>Erro ao redirecionar para Descontos e Cashback.<br />Entre em contato com a nossa Central via WhastApp.</CENTER>'
,p_plug_display_condition_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_plug_display_when_condition=>'P9995_STATUS_CONVENIA'
,p_plug_display_when_cond2=>'0'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(262756876625568495)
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
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(161882800248022453)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(262756876625568495)
,p_button_name=>'CANCEL'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--simple:t-Button--iconLeft:t-Button--hoverIconPush:t-Button--gapRight:t-Button--gapTop'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Voltar'
,p_button_position=>'BOTTOM'
,p_button_alignment=>'LEFT'
,p_button_redirect_url=>'f?p=&APP_ID.:6:&SESSION.::&DEBUG.:::'
,p_icon_css_classes=>'fa-arrow-left'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(161883226278022454)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(262756876625568495)
,p_button_name=>'BTN_ATENDIMENTO_WHATS'
,p_button_static_id=>'BtnWhatsApp'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--iconLeft:t-Button--hoverIconPush:t-Button--gapLeft'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'WhatsApp'
,p_button_position=>'BOTTOM'
,p_button_alignment=>'RIGHT'
,p_button_redirect_url=>'javascript:BtnWhats();'
,p_button_condition=>'P9995_STATUS_CONVENIA'
,p_button_condition2=>'0'
,p_button_condition_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_icon_css_classes=>'fa-phone'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(161883604682022454)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(262756876625568495)
,p_button_name=>'BTN_REDIRECT'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--iconLeft:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Redirecionar para o site'
,p_button_position=>'BOTTOM'
,p_button_alignment=>'RIGHT'
,p_button_redirect_url=>'javascript:window.open(''&P9995_URL.'', ''_blank'');'
,p_button_condition=>'P9995_STATUS_CONVENIA'
,p_button_condition2=>'1'
,p_button_condition_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(161885308282022456)
,p_branch_name=>'GO TO CONVENIA'
,p_branch_action=>'javascript:apex.navigation.openInNewWindow(''https://redetotalbeneficios.convenia.com.br/entrar?redirectTo=%2F'');'
,p_branch_point=>'BEFORE_COMPUTATION'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_branch_condition_type=>'NEVER'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(218119445651516697)
,p_name=>'P9995_STATUS_CONVENIA'
,p_item_sequence=>20
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(218119855456516701)
,p_name=>'P9995_MSG'
,p_item_sequence=>40
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(240131935144528420)
,p_name=>'P9995_URL'
,p_item_sequence=>70
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(161884746991022455)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_ADESAO_CONVENIA'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'V_STATUS_CONVENIA NUMBER;',
'V_ID_CLIENTE NUMBER;',
'V_PORTAL NUMBER;',
'V_URL VARCHAR2(1000);',
'V_STATUS_CODE NUMBER;',
'',
'V_RETORNO NUMBER;',
'',
'BEGIN',
'    :P9995_URL := NULL;',
'    BEGIN',
'        SELECT STATUS_PESSOA_CONVENIA, ID_CLIENTE',
'          INTO V_STATUS_CONVENIA, V_ID_CLIENTE',
'          FROM RMS_CLIENTE_BENEFICIARIO',
'         WHERE ID = :GLOBAL_ID_CLIENTE_BENEFICIARIO;',
'    EXCEPTION WHEN OTHERS THEN',
'        V_STATUS_CONVENIA := 0;',
'    END;',
'',
'    IF V_ID_CLIENTE = 10207 THEN',
'        V_PORTAL := 20001;',
'    ELSE ',
'        V_PORTAL := :APP_ID;',
'        V_URL    := ''https://redetotalbeneficios.convenia.com.br/entrar?redirectTo=%2F'';',
'    END IF;',
'',
'',
'',
'   IF V_STATUS_CONVENIA = 0 THEN',
'     PKG_INTEGRACOES_CONVENIA.PRC_ADESAO_CONVENIA(P_ID_BENEFICIARIO => :GLOBAL_ID_CLIENTE_BENEFICIARIO,',
'                                                  PO_RETORNO        => :P9995_STATUS_CONVENIA,',
'                                                  PO_MENSAGEM       => :P9995_MSG);',
'                             ',
'    ELSE ',
'     :P9995_STATUS_CONVENIA := V_STATUS_CONVENIA;',
'   END IF;',
'',
'',
'   PKG_INTEGRACOES_CONVENIA.PRC_GERA_URL_CONVENIA(P_ID_CLIENTE_BENEFICIARIO => :GLOBAL_ID_CLIENTE_BENEFICIARIO,',
'                                                  P_URL                     => V_URL,',
'                                                  P_PORTAL                  => V_PORTAL,',
'                                                  P_STATUS_CODE             => V_STATUS_CODE);            ',
'',
'    IF V_URL IS NOT NULL THEN',
'       :P9995_URL := V_URL;',
'       --APEX_UTIL.REDIRECT_URL (P_URL => V_URL);',
'    ELSE',
'       --APEX_UTIL.REDIRECT_URL (P_URL => V_URL);',
'       V_URL := ''https://saudemaisperto.suasvantagens.com.br'';',
'   END IF;',
'',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>42752313787980272
);
wwv_flow_imp.component_end;
end;
/
