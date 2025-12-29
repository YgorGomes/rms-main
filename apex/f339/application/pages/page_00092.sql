prompt --application/pages/page_00092
begin
--   Manifest
--     PAGE: 00092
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
 p_id=>92
,p_name=>'RMS-FALE-CONOSCO'
,p_alias=>'RMS-FALE-CONOSCO'
,p_page_mode=>'MODAL'
,p_step_title=>'Fale Conosco'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function BtnWhats(){',
' var URL = "https://wa.me/55&GLOBAL_TELEFONE_WHATSAPP.?text=Produto: &GLOBAL_NOME_PLANO.  | Nome: &GLOBAL_NOME_USUARIO. | CPF: &GLOBAL_CPF_MASCARA. | Pode me ajudar?";',
' var win = window.open(URL, "_blank");',
'}',
'',
'function fncTelefone(){',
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
'   };'))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.t-Region-title {',
'    width: 65%;',
'}'))
,p_step_template=>wwv_flow_imp.id(251255879017003865)
,p_page_template_options=>'#DEFAULT#'
,p_dialog_height=>'330'
,p_protection_level=>'C'
,p_page_component_map=>'11'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(130250465203548388)
,p_plug_name=>unistr('Qual Canal de atendimento \00E9 de sua prefer\00EAncia?')
,p_region_template_options=>'#DEFAULT#:t-Region--textContent:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(130250553139548389)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(130250465203548388)
,p_button_name=>'Telefone'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--success:t-Button--iconLeft:t-Button--stretch:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Telefone'
,p_button_redirect_url=>'javascript:fncTelefone();'
,p_icon_css_classes=>'fa-volume-control-phone'
,p_grid_new_row=>'Y'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(130250682884548390)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(130250465203548388)
,p_button_name=>'whatsapp'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--success:t-Button--iconLeft:t-Button--stretch:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Whatsapp'
,p_button_redirect_url=>'javascript:BtnWhats()'
,p_icon_css_classes=>'fa-phone'
,p_grid_new_row=>'N'
,p_grid_new_column=>'Y'
);
wwv_flow_imp.component_end;
end;
/
