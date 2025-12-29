prompt --application/pages/page_00115
begin
--   Manifest
--     PAGE: 00115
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
 p_id=>115
,p_name=>unistr('Assist\00EAncia PET')
,p_alias=>unistr('ASSIST\00CANCIA-PET')
,p_page_mode=>'MODAL'
,p_step_title=>unistr('Assist\00EAncia PET')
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
,p_step_template=>wwv_flow_imp.id(792026117959549319)
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'10'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(1018362111433582517)
,p_plug_name=>'IMG'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--removeHeader js-removeLandmark:t-Region--noUI:t-Region--scrollBody:margin-left-md:margin-right-sm'
,p_plug_template=>wwv_flow_imp.id(941845960936261191)
,p_plug_display_sequence=>50
,p_include_in_reg_disp_sel_yn=>'Y'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'/*',
'if :GLOBAL_ID_CLIENTE_CONTRATO in (100577963,100577957) then',
'  htp.p(''<img src="https://imagens-portais.s3.us-east-1.amazonaws.com/portal-medicfacil/banner-padrao.jpg" class="responsive-img" style="height: 50rem;">'');',
'else',
'  htp.p(''<img src="https://imagens-portais.s3.us-east-1.amazonaws.com/portal-medicfacil/banner-padrao.jpg" class="responsive-img" style="height: 50rem;">'');',
'end if;',
'*/',
' htp.p(''<img src="https://imagens-portais.s3.us-east-1.amazonaws.com/portal-rms/banner-apet.png" style="height: 53rem;"> '');'))
,p_plug_source_type=>'NATIVE_PLSQL'
,p_plug_display_condition_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_plug_display_when_condition=>'P115_STATUS_CONVENIA'
,p_plug_display_when_cond2=>'1'
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(1018362337253582519)
,p_plug_name=>'ERRO'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--removeHeader js-removeLandmark:t-Region--noUI:t-Region--scrollBody:margin-right-sm'
,p_plug_template=>wwv_flow_imp.id(941845960936261191)
,p_plug_display_sequence=>60
,p_include_in_reg_disp_sel_yn=>'Y'
,p_location=>null
,p_plug_source=>unistr('<CENTER>Erro ao redirecionar para Assist\00EAncia PET.<br />Entre em contato com a nossa Central via WhastApp.</CENTER>')
,p_plug_display_condition_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_plug_display_when_condition=>'P115_STATUS_CONVENIA'
,p_plug_display_when_cond2=>'0'
,p_ai_enabled=>false
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(1018362526390582521)
,p_plug_name=>'Buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(941819566552261177)
,p_plug_display_sequence=>10
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_point=>'REGION_POSITION_03'
,p_ai_enabled=>false
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(158100168098557646)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(1018362526390582521)
,p_button_name=>'BTN_ATENDIMENTO'
,p_button_static_id=>'BtnWhatsApp'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--iconRight:t-Button--stretch:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(198888561503007382)
,p_button_image_alt=>unistr('Liga\00E7\00E3o')
,p_button_position=>'CLOSE'
,p_button_redirect_url=>'javascript:fncTelefone();'
,p_icon_css_classes=>'fa-volume-control-phone'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(158100609730557647)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(1018362526390582521)
,p_button_name=>'BTN_WHATSAPP'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--iconRight:t-Button--stretch:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(198888561503007382)
,p_button_image_alt=>'WhatsApp '
,p_button_position=>'CREATE'
,p_button_redirect_url=>'javascript:BtnWhats();'
,p_icon_css_classes=>'fa-phone'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(158102257635557651)
,p_branch_name=>'GO TO CONVENIA'
,p_branch_action=>'javascript:apex.navigation.openInNewWindow(''https://redetotalbeneficios.convenia.com.br/entrar?redirectTo=%2F'');'
,p_branch_point=>'BEFORE_COMPUTATION'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_branch_condition_type=>'NEVER'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(973734567287530915)
,p_name=>'P115_STATUS_CONVENIA'
,p_item_sequence=>20
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(973734977092530919)
,p_name=>'P115_MSG'
,p_item_sequence=>40
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(158101755853557650)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_ADESAO_CONVENIA'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'',
'V_STATUS_CONVENIA NUMBER;',
'',
'V_RETORNO NUMBER;',
'V_MENSAGEM VARCHAR2(100);',
'',
'BEGIN',
'  BEGIN',
'    SELECT STATUS_PESSOA_CONVENIA',
'      INTO V_STATUS_CONVENIA',
'      FROM RMS_CLIENTE_BENEFICIARIO',
'     WHERE ID = :GLOBAL_ID_CLIENTE_BENEFICIARIO;',
'  EXCEPTION WHEN OTHERS THEN',
'    V_STATUS_CONVENIA := 0;',
'  END;',
'',
'   IF V_STATUS_CONVENIA = 0 THEN',
'     PKG_INTEGRACOES_CONVENIA.PRC_ADESAO_CONVENIA(P_ID_BENEFICIARIO => :GLOBAL_ID_CLIENTE_BENEFICIARIO,',
'                                                  PO_RETORNO        => :P115_STATUS_CONVENIA,',
'                                                  PO_MENSAGEM       => :P115_MSG);',
'      ',
'   ELSE ',
'     :P115_STATUS_CONVENIA := V_STATUS_CONVENIA;',
'     :P115_MSG := V_MENSAGEM;',
'   END IF;',
'',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>38969322650515467
);
wwv_flow_imp.component_end;
end;
/
