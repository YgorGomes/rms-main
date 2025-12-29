prompt --application/pages/page_00124
begin
--   Manifest
--     PAGE: 00124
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
 p_id=>124
,p_name=>unistr('Assist\00EAncia Pet')
,p_alias=>unistr('ASSIST\00CANCIA-PET1')
,p_page_mode=>'MODAL'
,p_step_title=>unistr('Assist\00EAncia Pet')
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function BtnWhats(){',
unistr('var message = " Ol\00E1, Gostaria de acionar a assist\00EAncia PET.";'),
'var URL = `https://wa.me/551132882526?text=${encodeURIComponent(message)}`;',
'var win = window.open(URL, "_blank");',
'};',
'',
'',
'',
'',
'',
'function fncTelefone(){',
'    ',
'    Swal.fire({',
'      title: ''<strong>Central de atendimento</strong>'',',
'      icon: ''warning'',',
'      html: ''<strong><h1>0800 717 3333</h1></strong>'',',
'      showCloseButton: true,',
'      showCancelButton: false,',
'      focusConfirm: false,                ',
'                        })',
'};'))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.t-Region--noUI>.t-Region-bodyWrap>.t-Region-body {',
'    text-align: -webkit-center;',
'}',
'',
unistr('/* Estilo para dispositivos m\00F3veis */'),
'@media only screen and (max-width: 600px) {',
'    .responsive-img {',
'        height: 30rem !important; /* Ajuste o tamanho da imagem para mobile */',
'    }',
'}',
''))
,p_step_template=>wwv_flow_imp.id(401043125721715713)
,p_page_template_options=>'#DEFAULT#'
,p_page_component_map=>'11'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(546745196583300350)
,p_plug_name=>'Buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401049327609715723)
,p_plug_display_sequence=>40
,p_plug_display_point=>'REGION_POSITION_03'
,p_location=>null
,p_ai_enabled=>false
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(700640476760892465)
,p_plug_name=>'IMG'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--removeHeader:t-Region--noUI:t-Region--scrollBody:margin-left-md:margin-right-sm'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<!-- <a href="tel: 0800-717-3333"><img src="https://imagens-portais.s3.amazonaws.com/portal-rms/assistencia-pet-rms-banner-ligacao.jpg" style="height: 53rem;"> </a> -->',
'<img src="https://imagens-portais.s3.us-east-1.amazonaws.com/portal-rms/banner-apet.png" ',
'     alt="Banner"',
'     style="max-width: 100%; height: auto; display: block; margin: 0 auto;">'))
,p_ai_enabled=>false
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(173481056063118908)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(546745196583300350)
,p_button_name=>'telefone'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--success:t-Button--iconRight:t-Button--stretch:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Telefone'
,p_button_position=>'CLOSE'
,p_button_redirect_url=>'javascript:fncTelefone()'
,p_icon_css_classes=>'fa-volume-control-phone'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(173481442761118909)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(546745196583300350)
,p_button_name=>'whatsapp'
,p_button_static_id=>'BtnWhatsApp'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--success:t-Button--iconRight:t-Button--stretch:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'WhatsApp'
,p_button_position=>'CREATE'
,p_button_redirect_url=>'javascript:BtnWhats();'
,p_icon_css_classes=>'fa-phone'
);
wwv_flow_imp.component_end;
end;
/
