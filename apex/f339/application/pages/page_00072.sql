prompt --application/pages/page_00072
begin
--   Manifest
--     PAGE: 00072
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
 p_id=>72
,p_name=>'RMS-HOME-V2'
,p_alias=>'RMS-HOME-V2'
,p_step_title=>'RMS-HOME-V2'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function BtnWhats(){',
unistr(' var URL = "http://wppredirect.tk/go/?p=5511983500126&m=Produto: Rede Mais Sa\00FAde  | Nome: &GLOBAL_NOME_USUARIO. | CPF: &GLOBAL_CPF_MASCARA. |.";'),
' var win = window.open(URL, "_blank");',
'};',
'function checkMobile() { ',
' if( navigator.userAgent.match(/Android/i)',
' || navigator.userAgent.match(/webOS/i)',
' || navigator.userAgent.match(/iPhone/i)',
' || navigator.userAgent.match(/iPad/i)',
' || navigator.userAgent.match(/iPod/i)',
' || navigator.userAgent.match(/BlackBerry/i)',
' || navigator.userAgent.match(/Windows Phone/i)',
' ){',
'    apex.item("P6_MOBILE").setValue(1);',
'  }',
' else {',
'     apex.item("P6_MOBILE").setValue(0);',
'  }',
'};',
'function openModalLgpd(){',
'var url = "f?p=" + $v(''pFlowId'') + ":66:" + $v("pInstance") + "::";',
'apex.server.process("PRC_PREPARE_URL", {',
'x01: url',
'  }, {',
'  success: function(pData) {',
'   if (pData.success === true) {',
'     apex.navigation.redirect(pData.url);',
'   } else {',
'     console.log("FALSE");',
'    }',
' },',
'error: function(request, status, error) {',
'console.log(url);',
'  }',
'})',
'};',
''))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'/*ACERTO SOBRE O BANNER*/',
'.carousel-control .glyphicon-chevron-left, .carousel-control .icon-prev {',
'    margin-left: -35px!important;',
'    color: #424242!important;',
'}',
'',
'.carousel-control .glyphicon-chevron-right, .carousel-control .icon-next {',
'    margin-right: -35px!important;',
'    color: #424242!important;',
'}',
'',
'.carousel-control:focus, .carousel-control:hover, .carousel-control {',
'    opacity: 0.4!important;',
'}',
'',
'#myCarousel_R124873992837287852{',
'    width: 1135px!important;',
'}',
'',
'.carousel-control.left{',
'    border-radius: 10px!important;',
'    background-image: linear-gradient(to right,#ce1d1d38 0,#ce1d1d00 70%)!important;',
'} ',
'',
'.carousel-control.right{',
'    border-radius: 10px!important;',
'    background-image: linear-gradient(to right,#ce1d1d00 0,#ce1d1d3d 100%)!important;',
'} ',
'',
'#R53220499550131229_tabs{',
'    display: none;',
'}',
'',
'.t-Region--carousel .a-Tabs-button{',
'    padding: 23px 4px;   ',
'}',
'',
'/*DESKTOP*/',
'@media screen and (min-width: 1000px) {',
'#arte1{',
'    width: 100%;',
'    height: 400px;',
'    margin-top: -25px;',
'}',
'',
'#arte2{',
'    width: 100%;',
'    height: 35rem;',
'    margin-top: -33px;',
'}',
'',
'#arte3{',
'    width: 100%;',
'    height: 35rem;',
'    margin-top: -8px;',
'}',
'}',
'',
'/*MOBILE*/',
'@media screen and (max-width: 400px) {',
'#R53220619372131231{',
'    height: 130px;',
'}',
'',
'.t-Region-carouselRegions{',
'    height: 130px;',
'}',
'',
'#R53220499550131229{',
'    height: 115px;',
'}',
'',
'.t-Region-carouselRegions{',
'    min-height: 0px;',
'    margin-top: -33px;   ',
'}',
'',
'}',
'',
'@media screen and (max-width: 600px) {',
'.carousel-control .glyphicon-chevron-left, .carousel-control .icon-prev, .carousel-control.right{',
'  display: none!important;',
'}',
'}',
'',
'/*RETIRA MARGIN REGION*/',
'.t-Region--stacked:first-child {',
'    border-top: 0!important;',
'    border-bottom: 0px!important;',
'}',
'',
'.margin-top-lg {',
'     margin-top: 32px!important;',
'}',
'',
'.t-Cards--basic.t-Cards--displaySubtitle .t-Card-subtitle {',
'    text-align: left;',
'    color:      #424242;',
'    font-size: 1.7rem;',
'}',
'',
'.t-Card-title {',
'    color: #850707;',
'}',
'',
'.t-Card-info, .t-Card-subtitle {',
'    text-align: end;',
'}',
'',
'/*BODY - Body do Card*/',
'.a-CardView-header {',
'    padding-left: 3rem;',
'    padding-right: 3rem;',
'    padding-top: 2rem;',
'    padding-bottom: 2rem;',
'    background-color: #ffffff;',
'    color: #424242;',
'}',
'',
unistr('/*BODY - CARDS - Retira borda dos \00EDcones*/'),
'.a-CardView-iconImg {',
'    border-radius: 0px;',
'',
'}',
'',
'/*BODY - Cards com borda arredondada*/',
'.a-CardView-header, .a-CardView {',
'    border-radius: 10px;',
'    border-bottom: 0px;',
'}',
'',
unistr('/*BOT\00C3O VER MAIS*/'),
'#DIVButtonP6{',
'    background-color: #CE1D1D;',
'    border: transparent;',
'    color: #FFFFFF;',
'    font-size: 13px;',
'    vertical-align: middle;',
'    width: 120px;',
'    height: 30px;',
'    border-radius: 8px 0px 8px 8px;',
'    font-weight: 700;',
'}',
'',
'/*BODY - CARDS - MEU PRODUTO*/',
'.t-Cards--basic .t-Card-wrap {',
'    border-radius: 10px;',
'}',
''))
,p_step_template=>wwv_flow_imp.id(403879592100264662)
,p_page_template_options=>'#DEFAULT#'
,p_page_component_map=>'23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(218691398992666045)
,p_plug_name=>unistr('Acesso r\00E1pido')
,p_region_name=>'RegionRedeCredenciada'
,p_region_template_options=>'#DEFAULT#:t-Region--stacked:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>30
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT :APP_IMAGES || file_name as IMAGEM,',
'       ',
'       CASE APPLICATION_FILE_ID WHEN 51957252876024819 THEN ''Dados cadastrais''',
'                                WHEN 51984605781385601 THEN ''Agendamento de consultas''',
'                                WHEN 51986850087442785 THEN ''Agendamento de exames''',
'                                WHEN 51992254023455034 THEN ''Agendamento de check-up''',
'                                WHEN 51993501233492002 THEN ''Telemedicina''',
'                                WHEN 51995092994497839 THEN ''Desconto em medicamentos''',
unistr('                                WHEN 51995461560500571 THEN ''Meus cart\00F5es'''),
unistr('                                WHEN 51995846695502586 THEN ''Hist\00F3rico de pagamentos'''),
'                                WHEN 51999536596544327 THEN ''Meus agendamentos''',
'                                WHEN 51999953898547450 THEN ''Dependentes''',
'                                WHEN 52000386199551611 THEN ''Carteirinha''',
'                                WHEN 52000712610553476 THEN ''Fale conosco''',
'       END TEXTO,',
'       ',
'       CASE APPLICATION_FILE_ID WHEN 51957252876024819 THEN APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID',
'                                                                              ,P_PAGE        => 1)',
'                                WHEN 51984605781385601 THEN APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID',
'                                                                              ,P_PAGE        => 50',
'                                                                              ,P_ITEMS       => ''P50_TIPO,P50_ESPECIALIDADE,P50_CEP,P50_IBGE,P50_ESTADO,P50_CIDADE,P50_TIPOBUSCA,P50_MOBILE,P50_LONGITUDE,P50_LATITUDE,P50_RETORNO_QUERY''',
'                                                                              ,P_VALUES      => ''1,,,,,,,,,,'')',
'                                WHEN 51986850087442785 THEN APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID',
'                                                                              ,P_PAGE        => 50',
'                                                                              ,P_ITEMS       => ''P50_TIPO,P50_ESPECIALIDADE,P50_CEP,P50_IBGE,P50_ESTADO,P50_CIDADE,P50_TIPOBUSCA,P50_MOBILE,P50_LONGITUDE,P50_LATITUDE,P50_RETORNO_QUERY''',
'                                                                              ,P_VALUES      => ''2,,,,,,,,,,'')',
'                                WHEN 51992254023455034 THEN APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID',
'                                                                              ,P_PAGE        => 60)',
'                                WHEN 51993501233492002 THEN APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID',
'                                                                              ,P_PAGE        => 15',
'                                                                              ,P_ITEMS       => ''P15_LISTAR_FATURAS''',
'                                                                              ,P_VALUES      => '''')',
'                                WHEN 51995092994497839 THEN APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID',
'                                                                              ,P_PAGE        => 67',
'                                                                              ,P_ITEMS       => ''P67_TIPO_DE_BUSCA''--''P19_TIPO_DE_BUSCA''',
'                                                                              ,P_VALUES      => ''''',
'                                                                              ,p_clear_cache => 19)',
'                                WHEN 51995461560500571 THEN APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID',
'                                                                              ,P_PAGE        => 44)',
'                                WHEN 51995846695502586 THEN APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID',
'                                                                              ,P_PAGE        => 46)',
'                                WHEN 51999536596544327 THEN APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID',
'                                                                              ,P_PAGE        => 3',
'                                                                              ,P_ITEMS       => ''P3_NUM_PROTOCOLO''',
'                                                                              ,P_VALUES      => '''')',
'                                WHEN 51999953898547450 THEN APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID',
'                                                                              ,P_PAGE        => 7)',
'                                WHEN 52000386199551611 THEN APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID',
'                                                                              ,P_PAGE        => 12)',
'                                WHEN 52000712610553476 THEN APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID',
'                                                                              ,P_PAGE        => 37)',
'       END LINK      ',
'  FROM apex_application_static_files',
' WHERE application_file_id in (51957252876024819,51984605781385601,51986850087442785,51992254023455034,',
'                               51993501233492002,51995092994497839,51995461560500571,51995846695502586,',
'                               51999536596544327,51999953898547450,52000386199551611,52000712610553476)',
'ORDER BY APPLICATION_FILE_ID'))
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_CARDS'
,p_plug_query_num_rows_type=>'SCROLL'
,p_show_total_row_count=>false
,p_plug_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'CASE APPLICATION_FILE_ID WHEN 51957252876024819 THEN 1',
'                                WHEN 51984605781385601 THEN 50',
'                                WHEN 51986850087442785 THEN 50',
'                                WHEN 51992254023455034 THEN 50',
'                                WHEN 51993501233492002 THEN 15',
'                                WHEN 51995092994497839 THEN 19',
'                                WHEN 51995461560500571 THEN 44',
'                                WHEN 51995846695502586 THEN 46',
'                                WHEN 51999536596544327 THEN 3',
'                                WHEN 51999953898547450 THEN 7',
'                                WHEN 52000386199551611 THEN 12',
'                                WHEN 52000712610553476 THEN 37',
'       END PAGINA,                       '))
);
wwv_flow_imp_page.create_card(
 p_id=>wwv_flow_imp.id(181796120960945403)
,p_region_id=>wwv_flow_imp.id(218691398992666045)
,p_layout_type=>'GRID'
,p_grid_column_count=>4
,p_title_adv_formatting=>false
,p_title_column_name=>'TEXTO'
,p_sub_title_adv_formatting=>false
,p_body_adv_formatting=>false
,p_second_body_adv_formatting=>false
,p_icon_source_type=>'URL'
,p_icon_image_url=>'&IMAGEM.'
,p_icon_position=>'START'
,p_media_adv_formatting=>false
);
wwv_flow_imp_page.create_card_action(
 p_id=>wwv_flow_imp.id(181796610114945404)
,p_card_id=>wwv_flow_imp.id(181796120960945403)
,p_action_type=>'FULL_CARD'
,p_display_sequence=>10
,p_link_target_type=>'REDIRECT_URL'
,p_link_target=>'&LINK.'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(306675278808261145)
,p_plug_name=>'Banner_desktop'
,p_region_name=>'banner'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401048498139715723)
,p_plug_display_sequence=>20
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT IMBA.SEQUENCE_NO SLIDE_KEY',
',      IMBA.URL         SLIDE_URL',
'  FROM RMS_IMAGE_BANNERS IMBA',
' WHERE IMBA.APP         = 139',
'   AND IMBA.PAGE_NUMBER = 6',
'   AND IMBA.TIPO        = ''W''',
'ORDER BY SEQUENCE_NO'))
,p_plug_source_type=>'PLUGIN_ORCLKING.BOOTSTRAP.CAROUSEL.EXTENSION'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'attribute_02', '1140',
  'attribute_03', 'Y',
  'attribute_04', '10',
  'attribute_05', '0')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(181801557857973299)
,p_name=>'P72_MOBILE'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(306675278808261145)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp.component_end;
end;
/
