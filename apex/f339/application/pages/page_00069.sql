prompt --application/pages/page_00069
begin
--   Manifest
--     PAGE: 00069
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
 p_id=>69
,p_name=>'RMS-PORTAL-BENE-NAO CONSEGUI ACESSAR'
,p_alias=>'BMG-PORTAL-BENE-NAO-CONSEGUI-ACESSAR'
,p_page_mode=>'MODAL'
,p_step_title=>'Atendimento'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function fncTelefone(){',
'  Swal.fire({icon: ''warning'',',
unistr('             title: ''Solicite o Atendimento pelo n\00FAmero &P9998_TELEFONE_0800.'','),
'             showConfirmButton: false,',
'             timer: 5000',
'           })',
'};',
'',
'function BtnWhats(){',
unistr(' var URL = "https://wa.me/5511983500126?text=Produto: Rede Mais Sa\00FAde | Solicita\00E7\00E3o: N\00E3o consegui acessar.";'),
' var win = window.open(URL, "_blank");',
'};',
'',
'function BtnWhats1(){',
unistr(' var URL = "https://wa.me/&P9998_TELEFONE_WHATS.?text=Produto: Rede Mais Sa\00FAde | Solicita\00E7\00E3o: N\00E3o consegui acessar.";'),
' var win = window.open(URL, "_blank");',
'};',
'',
'function fncTelefone_2(){',
'    ',
'    Swal.fire({',
'      title: ''<strong>Central de atendimento</strong>'',',
'      icon: ''warning'',',
'      html: ''<strong><h1>&P9998_TELEFONE_0800.</h1></strong>'',',
'      showCloseButton: true,',
'      showCancelButton: false,',
'      focusConfirm: false,',
'      confirmButtonText: ''Clique para ligar'',',
'      confirmButtonColor: ''#dc0000''',
'      }).then((result) => { ',
'     ',
'       if (result.value) { ',
'                           window.open("tel:&P9998_TELEFONE_0800.");',
'                           }                        ',
'                         })',
'   };'))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.t-Region--scrollBody>.t-Region-bodyWrap>.t-Region-body {',
'    text-align-last: center;',
'}',
'',
'.msgInformativa{',
'    font-size: 22px;',
'    margin-top: 15px;',
'    margin-bottom: 30px;',
' //   margin-left: 100px;',
' //   margin-right: 100px;',
'    line-height: 30px;',
'}'))
,p_step_template=>wwv_flow_imp.id(401043125721715713)
,p_page_template_options=>'#DEFAULT#'
,p_dialog_height=>'350'
,p_dialog_width=>'800'
,p_page_is_public_y_n=>'Y'
,p_page_component_map=>'17'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(240132969441694135)
,p_plug_name=>'Region Texto'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--textContent:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="msgInformativa">',
' Entre em contato com a nossa central de atendimento:',
' <br>',
' &P69_TELEFONE_0800.',
'</div>',
'',
unistr('<i>Para redefinir sua senha, insira seu CPF e clique no bot\00E3o "Redefinir Senha".</i>')))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_plug_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="msgInformativa">',
' Escolha qual melhor canal para entrar em contato com a nossa central de atendimento:',
'</div>'))
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(180217008402361079)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(240132969441694135)
,p_button_name=>'BTN_ATENDIMENTO_TELEFONE'
,p_button_static_id=>'btnTelefone'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--danger:t-Button--iconLeft:t-Button--hoverIconPush:t-Button--gapRight:t-Button--gapTop'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Telefone'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'LEFT'
,p_button_redirect_url=>'javascript:fncTelefone_2();'
,p_button_condition=>'P69_PAG'
,p_button_condition2=>'9996'
,p_button_condition_type=>'VAL_OF_ITEM_IN_COND_NOT_EQ_COND2'
,p_icon_css_classes=>'fa-volume-control-phone'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(180217328506363115)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(240132969441694135)
,p_button_name=>'BTN_ATENDIMENTO_WHATS'
,p_button_static_id=>'BtnWhatsApp'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--danger:t-Button--iconLeft:t-Button--hoverIconPush:t-Button--gapLeft:t-Button--gapTop'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'WhatsApp'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'LEFT'
,p_button_redirect_url=>'javascript:BtnWhats();'
,p_button_condition=>'P69_PAG'
,p_button_condition2=>'9996'
,p_button_condition_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_icon_css_classes=>'fa-phone'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(167375099620378690)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(240132969441694135)
,p_button_name=>'BTN_ATENDIMENTO_WHATS_1'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--danger:t-Button--iconLeft:t-Button--hoverIconPush:t-Button--gapLeft:t-Button--gapTop'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'WhatsApp'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'LEFT'
,p_button_redirect_url=>'javascript:BtnWhats1();'
,p_button_condition=>'P69_PAG'
,p_button_condition2=>'9996'
,p_button_condition_type=>'VAL_OF_ITEM_IN_COND_NOT_EQ_COND2'
,p_icon_css_classes=>'fa-phone'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(163592067398583120)
,p_name=>'P69_PAG'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(240132969441694135)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(218181806702490007)
,p_name=>'P69_TELEFONE_0800'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(240132969441694135)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp.component_end;
end;
/
