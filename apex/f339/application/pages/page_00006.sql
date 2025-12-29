prompt --application/set_environment
set define off verify off feedback off
whenever sqlerror exit sql.sqlcode rollback
--------------------------------------------------------------------------------
--
-- Oracle APEX export file
--
-- You should run this script using a SQL client connected to the database as
-- the owner (parsing schema) of the application or as a database user with the
-- APEX_ADMINISTRATOR_ROLE role.
--
-- This export file has been automatically generated. Modifying this file is not
-- supported by Oracle and can lead to unexpected application and/or instance
-- behavior now or in the future.
--
-- NOTE: Calls to apex_application_install override the defaults below.
--
--------------------------------------------------------------------------------
begin
wwv_flow_imp.import_begin (
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.11'
,p_default_workspace_id=>14422258495952708
,p_default_application_id=>339
,p_default_id_offset=>119132433203042183
,p_default_owner=>'RMSOWN'
);
end;
/
 
prompt APPLICATION 339 - Portal RMS v2 - TESTE GIT
--
-- Application Export:
--   Application:     339
--   Name:            Portal RMS v2 - TESTE GIT
--   Exported By:     RMSOWN
--   Flashback:       0
--   Export Type:     Page Export
--   Manifest
--     PAGE: 6
--   Manifest End
--   Version:         24.2.11
--   Instance ID:     9264151943567432
--

begin
null;
end;
/
prompt --application/pages/delete_00006
begin
wwv_flow_imp_page.remove_page (p_flow_id=>wwv_flow.g_flow_id, p_page_id=>6);
end;
/
prompt --application/pages/page_00006
begin
wwv_flow_imp_page.create_page(
 p_id=>6
,p_name=>'RMS-HOME'
,p_alias=>'PNM-HOME'
,p_step_title=>'Home NOVO RMS '
,p_welcome_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css">',
'<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>',
'<script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/js/bootstrap.min.js"></script>'))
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
'',
'function openModalDados(){',
'var url = "f?p=" + $v(''pFlowId'') + ":103:" + $v("pInstance") + "::";',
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
'};'))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.inadimplente{',
'    font-size: 24px;',
'    text-align: center;',
'    font-weight: 700;',
'    margin-bottom: 12px;',
'}',
'',
'',
'.central{',
'    font-size: 20px;',
'    text-align: center;',
'    margin-bottom: 6px;',
'}',
'',
'/*ACERTO SOBRE O BANNER*/',
'.carousel-inner {',
'    border-radius: 10px!important;',
'}',
'',
'.carousel-control .glyphicon-chevron-left, .carousel-control .icon-prev {',
'    margin-left: -35px!important;',
'    color: #424242!important;',
'    transition: 1s;',
'}',
'',
'.carousel-control .glyphicon-chevron-right, .carousel-control .icon-next {',
'    margin-right: -35px!important;',
'    color: #424242!important;',
'    transition: 1s;',
'}',
'',
'.carousel-control .glyphicon-chevron-left:hover, .carousel-control .glyphicon-chevron-right:hover {',
'    transform: scale(1.3);',
'}',
'',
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
'    .carousel-control .glyphicon-chevron-right .glyphicon-chevron-left, .glyphicon .carousel-control .icon-prev, .icon-next .carousel-control.right {',
'        display: none;',
'    }',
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
'',
'icone{',
'    filter: invert(17%) sepia(38%) saturate(7301%) hue-rotate(353deg) brightness(97%) contrast(89%);',
'}',
'',
'',
'/* Bolinhas ou Lista Ordenada do Carousel, esse CSS permite que no mobile seja mais facil clicar para trocar o banner */',
'@media (max-width: 768px) {',
'  .carousel-indicators li {',
'      position: relative;',
'      width: 10px; ',
'      height: 10px; ',
'      background-color: #666;',
'      border-radius: 50%; ',
'      margin: 8px;',
'      cursor: pointer;',
'  }',
'',
'  .carousel-indicators li::before {',
'      content: ''''; ',
'      position: absolute; ',
'      top: -15px; ',
'      bottom: -15px; ',
'      left: -15px; ',
'      right: -15px;',
'      background: transparent;',
'  }',
'}'))
,p_step_template=>wwv_flow_imp.id(403879592100264662)
,p_page_template_options=>'#DEFAULT#'
,p_page_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.t-Button {',
'    font-size: 11px!important;',
'    line-height: 1.6rem!important;',
'    padding: 0px!important;',
'    font-weight: 600!important;',
'}',
'',
'.i-h320>.t-Region-bodyWrap>.t-Region-body {',
'    height: 350px;',
'}',
'',
'.t-Body-contentInner {',
'    padding-bottom: 0px;',
'}',
'',
'.t-Cards--basic .t-Card-body {',
'    padding: 16px;',
'    padding-top: 0px;',
'}',
'',
'#btnMedicamentos{',
'    margin-top: -18%;',
'    margin-left: 3.5%;',
'    border-radius: 50px;',
'    width: 19%;',
'    height: 22px!important;',
'}',
'',
'#btnFarmacias{',
'    margin-top: -18%;',
'    margin-left: 2%;',
'    border-radius: 50px;',
'    width: 20%;',
'    height: 22px!important;',
'}',
'',
'#btnMedicosClinicas {',
'    margin-top: -31.4%;',
'    margin-left: 55%;',
'    border-radius: 50px;',
'    width: 48%;',
'    height: 22px!important;',
'}',
'',
'#btnExamesLaboratorios {',
'    margin-top: -27%;',
'    margin-right: 45%;',
'    border-radius: 50px;',
'    width: 48%;',
'    height: 22px!important;',
'}',
'',
'#btnTelemedicina{',
'    margin-top: -11%;',
'    margin-left: 3%;',
'    border-radius: 50px;',
'    width: 16%;',
'    height: 22px!important;',
'}',
'',
'.col-8 {',
'    width: 66.66666666666666%;',
'    margin-left: 0px;',
'    padding: 10px;',
'    padding-top: 5px;',
'}',
'',
'#Region1Img{',
'    width: 100%;',
'    border-radius: 15px;',
'    margin-top: 3px;',
'}',
'',
'#Region2Img{',
'    width: 100%;',
'    border-radius: 15px;',
'}',
'',
'#Region4Img{',
'    width: 100%;',
'    border-radius: 15px;',
'}',
'',
'/*Banner e Cards alinhados*/',
'#Cards{',
'     margin-top: -30px;',
'}',
'',
'',
'',
'/*Inicio da Region02*/',
'.Region02{',
'    border-radius: 10px;',
'    background-color: #f2f2f2;',
'    border-color: rgba(0, 0, 0, 0.075);',
'    border: 0px;',
'    height: 125px;',
'}',
'',
'/*TitleRegion02*/',
'.R02Title{',
'   color: #1d3c85;',
'}',
'',
'/*IconeRegion02*/',
'#R02Icone{',
'    width: 40px;',
'    margin: 15px;',
'}',
'',
'.TituloRegion02 {',
'    margin-left: 70px;',
'    margin-top: -65px;',
'    color: #1d3c85;',
'    font-size: 15px;',
'    font-weight: 600;',
'}',
'',
'.Text02 {',
'    margin-left: 70px;',
'    margin-right: 85px;',
'    color: #858585;',
'    font-size: 15px;',
'    font-weight: 500;',
'    margin-top: 5px;',
'}',
'',
'.Button02 {',
'    text-align: end;',
'    margin-right: 15px;',
'}',
'',
'#DIVButtonConsulteRegion02{',
'    background-color: #fddd04;',
'    border-radius: 15px;',
'    width: 110px;',
'    border: none;',
'    font-size: 12px;',
'}',
'',
'/*Inicio da Region03*/',
'/*Region03*/',
'.Region03{',
'    border-radius: 10px;',
'    background-color: #f2f2f2;',
'    border-color: rgba(0, 0, 0, 0.075);',
'    border: 0px;',
'    height: 125px;',
'    margin-right: 10px;',
'}',
'',
'/*TitleRegion03*/',
'.R03Title{',
'   color: #1d3c85;',
'}',
'',
'/*IconeRegion03*/',
'#R03Icone{',
'    width: 40px;',
'    margin: 15px;',
'}',
'',
'.TituloRegion03 {',
'    margin-left: 70px;',
'    margin-top: -65px;',
'    color: #1d3c85;',
'    font-size: 15px;',
'    font-weight: 600;',
'}',
'',
'.Text03 {',
'    margin-left: 70px;',
'    margin-right: 85px;',
'    color: #858585;',
'    font-size: 15px;',
'    font-weight: 500;',
'    margin-top: 5px;',
'}',
'',
'.Button03 {',
'    text-align: end;',
'    margin-right: 15px;',
'}',
'',
'#DIVButtonConsulteRegion03{',
'    background-color: #fddd04;',
'    border-radius: 15px;',
'    width: 110px;',
'    border: none;',
'    font-size: 12px;',
'}',
'',
'',
'',
'/*Cards Estilizado*/',
'.t-Card-wrap {',
'    border-radius: 10px;',
'    background-color: #f2f2f2;',
'    border-color: rgba(0, 0, 0, 0.075);',
'    border: 0px;',
'}',
'',
'.t-Cards--basic .t-Card-titleWrap {',
'    box-shadow: 0 -1px 0 rgba(0, 0, 0, 0.00) inset;',
'    padding: 12px 12px 12px 16px;',
'}',
'',
'',
'/*Cards do mesmo tamanho*/',
'.t-Card, .t-Cards, .t-Cards-item {',
'    display: inline;',
'}',
'',
'/*Title Cards*/',
'.t-Cards--basic .t-Card-title {',
'    font-size: 12px;',
'    line-height: 2rem;',
'    margin: 0;',
'    font-weight: 600;',
'    color: #333333;',
'}',
'',
'/*Subtitle Cards*/',
'.t-Cards--basic.t-Cards--displaySubtitle .t-Card-subtitle {',
'    display: block;',
'    font-size: 80%;',
'    margin: 0px 0 0;',
'    line-height: 16px;',
'    font-weight: 400;',
'    color: #333333;',
'}',
'',
'/*Data e Hora CARDS*/',
'.t-Cards--basic .t-Card-desc {',
'    font-size: 12px;',
'    line-height: 20px;',
'}',
'',
'',
'',
'/*Subtext Cards*/',
'.t-Card-info, .t-Card-subtitle {',
'    color: #000000;',
'    font-size: 13px;',
'    font-weight: 700;',
'}',
'',
'#Calendario{',
'    width: 18px;',
'    margin-right: 5px;',
'    margin-bottom: -3px;',
'}',
'',
'#Horario {',
'    width: 18px;'))
,p_page_component_map=>'13'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(156054975261466128)
,p_plug_name=>'Carousel'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>50
,p_include_in_reg_disp_sel_yn=>'Y'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  v_slide_index NUMBER := 0; ',
'  v_count       NUMBER := 0;',
'BEGIN',
'    htp.p(''<div class="container">'');',
'        htp.p(''<div id="myCarousel" class="carousel slide" data-ride="carousel">'');',
'                V_COUNT := V_COUNT + 1;',
'                ',
'                    -- Indicators -->',
'                    IF :GLOBAL_STA_APOIO_EMOCIONAL      = 1 THEN',
'                        V_COUNT := V_COUNT + 1;',
'',
'                    END IF;',
'',
'                    IF :GLOBAL_STA_CHECKUP              = 1 THEN',
'                        V_COUNT := V_COUNT + 1;',
'',
'                    END IF;',
'',
'                    IF :GLOBAL_STA_TELEMEDICINA = 1 THEN',
'                        V_COUNT := V_COUNT + 1;',
'',
'                    END IF;',
'',
'                    IF :GLOBAL_STA_EPHARMA         = 1 THEN',
'                        V_COUNT := V_COUNT + 1;',
'',
'                    END IF;',
'',
'                    IF :GLOBAL_STA_DESCONTO_CASHBACK         = 1 THEN',
'                        V_COUNT := V_COUNT + 1;',
'',
'                    END IF;',
'',
'                    IF :GLOBAL_STA_SUBSIDIO_MEDICAMENTO         = 1 THEN',
'                        V_COUNT := V_COUNT + 1;',
'',
'                    END IF;',
'',
'                    IF :GLOBAL_STA_DEPENDENTE         = 1 THEN',
'                        V_COUNT := V_COUNT + 1;',
'',
'                    END IF;',
'',
'                    IF :GLOBAL_IA_MEDIKTOR         = 1 THEN',
'                        V_COUNT := V_COUNT + 1;',
'',
'                    END IF;',
'',
'                     IF :GLOBAL_STA_PRECO_FIXO         = 1 THEN  -- demanda_38169',
'                        V_COUNT := V_COUNT + 1;',
'',
'                    END IF;  ',
'                    ',
'                    IF :GLOBAL_STA_ASSISTENCIA_PET = 1 THEN',
'                        V_COUNT := V_COUNT + 1;',
'',
'                    END IF;',
'',
'',
'                    IF V_COUNT > 0 THEN',
'',
'                        htp.p(''<ol class="carousel-indicators">'');',
'',
'                    END IF;  ',
'',
'                    IF V_COUNT > 0 THEN',
'',
'                        htp.p(''<li data-target="#myCarousel" data-slide-to="''||v_slide_index||''" class="active"></li>'');',
'                        v_slide_index := v_slide_index + 1; ',
'',
'                    END IF;',
'',
'                    IF :GLOBAL_STA_ASSISTENCIA_PET = 1 THEN',
'                        htp.p(''<li data-target="#myCarousel" data-slide-to="''||v_slide_index||''"></li>'');',
'                        v_slide_index := v_slide_index + 1; ',
'                    END IF;',
'',
'                    IF :GLOBAL_STA_APOIO_EMOCIONAL = 1 THEN',
'                        htp.p(''<li data-target="#myCarousel" data-slide-to="''||v_slide_index||''"></li>'');',
'                        v_slide_index := v_slide_index + 1; ',
'                    END IF;',
'',
'                    IF :GLOBAL_STA_CHECKUP = 1 THEN',
'                        htp.p(''<li data-target="#myCarousel" data-slide-to="''||v_slide_index||''"></li>'');',
'                        v_slide_index := v_slide_index + 1; ',
'                    END IF;',
'',
'                    IF :GLOBAL_STA_TELEMEDICINA = 1 THEN',
'                        htp.p(''<li data-target="#myCarousel" data-slide-to="''||v_slide_index||''"></li>'');',
'                        v_slide_index := v_slide_index + 1; ',
'                    END IF;',
'',
'                    IF :GLOBAL_STA_EPHARMA = 1 THEN',
'                        htp.p(''<li data-target="#myCarousel" data-slide-to="''||v_slide_index||''"></li>'');',
'                        v_slide_index := v_slide_index + 1; ',
'                    END IF;',
'',
'                    IF :GLOBAL_STA_DESCONTO_CASHBACK = 1 THEN',
'                        htp.p(''<li data-target="#myCarousel" data-slide-to="''||v_slide_index||''"></li>'');',
'                        v_slide_index := v_slide_index + 1; ',
'                    END IF;',
'',
'                    IF :GLOBAL_STA_SUBSIDIO_MEDICAMENTO = 1 THEN',
'                        htp.p(''<li data-target="#myCarousel" data-slide-to="''||v_slide_index||''"></li>'');',
'                        v_slide_index := v_slide_index + 1; ',
'                    END IF;',
'',
'                    IF :GLOBAL_STA_DEPENDENTE = 1 THEN',
'                        htp.p(''<li data-target="#myCarousel" data-slide-to="''||v_slide_index||''"></li>'');',
'                        v_slide_index := v_slide_index + 1; ',
'                    END IF;',
'',
'                    IF :GLOBAL_IA_MEDIKTOR = 1 THEN -- demanda_37091',
'                        htp.p(''<li data-target="#myCarousel" data-slide-to="''||v_slide_index||''"></li>'');',
'                        v_slide_index := v_slide_index + 1; ',
'                    END IF;',
'',
'                     IF :GLOBAL_STA_PRECO_FIXO = 1 THEN -- demanda_38169',
'                        htp.p(''<li data-target="#myCarousel" data-slide-to="''||v_slide_index||''"></li>'');',
'                        v_slide_index := v_slide_index + 1; ',
'                    END IF;',
'',
'',
'                    IF V_COUNT > 0 THEN',
'',
'                        htp.p(''</ol>'');',
'',
'                    END IF;    ',
'',
'',
'                -- Wrapper for slides -->',
'                ',
'                htp.p(''<div class="carousel-inner">'');',
'                ',
'                  htp.p(''<div class="item active">'');',
'                   htp.p(''<picture>'');',
'                     htp.p(''<source srcset="https://imagens-portais.s3.us-east-1.amazonaws.com/portal-rms/banner-padrao-app.png" media="(max-width: 500px)">'');',
'                     htp.p(''<source srcset="https://imagens-portais.s3.us-east-1.amazonaws.com/portal-rms/banner-padrao-rms.png">'');',
unistr('                     htp.p(''<img src="https://imagens-portais.s3.us-east-1.amazonaws.com/portal-rms/banner-padrao-mobile.png" alt="Beneficios_Para_Voc\00EA" style="width:100%;">'');'),
'                   htp.p(''</picture>'');',
'                  htp.p(''</div>'');',
'',
'',
'                   htp.p(''<div class="item">'');',
'                   htp.p(''<picture>'');',
'                     htp.p(''<source srcset="https://imagens-portais.s3.us-east-1.amazonaws.com/portal-rms/assistencia-saude-mobile.jpg" media="(max-width: 500px)">'');',
'                     htp.p(''<source srcset="https://imagens-portais.s3.us-east-1.amazonaws.com/portal-rms/assistencia-saude-banner.jpg">'');',
unistr('                     htp.p(''<img src="https://imagens-portais.s3.us-east-1.amazonaws.com/portal-rms/assistencia-saude-banner.jpg" alt="Beneficios_Para_Voc\00EA" style="width:100%;">'');'),
'                   htp.p(''</picture>'');',
'                  htp.p(''</div>'');',
'',
'',
'                    IF :GLOBAL_STA_APOIO_EMOCIONAL = 1 THEN',
'                       htp.p(''<div class="item">'');',
'                         htp.p(''<picture>'');',
'                         htp.p(''<source srcset="https://imagens-portais.s3.us-east-1.amazonaws.com/portal-rms/apoio-emocional-Mobile.jpg" media="(max-width: 500px)">'');',
'                         htp.p(''<source srcset="https://imagens-portais.s3.us-east-1.amazonaws.com/portal-rms/Apoio-emocional.jpg">'');',
'                         htp.p(''<img src="https://imagens-portais.s3.us-east-1.amazonaws.com/portal-rms/Apoio-emocional.jpg" alt="Descontos_ate_80" style="width:100%;">'');',
'                       htp.p(''</picture>'');',
'                      htp.p(''</div>'');',
'                    END IF;',
'                ',
'                  IF :GLOBAL_STA_CHECKUP = 1 THEN',
'                  htp.p(''<div class="item">'');',
'                    htp.p(''<picture>'');',
'                     htp.p(''<source srcset="https://imagens-portais.s3.us-east-1.amazonaws.com/portal-rms/check-up-anual-mobile.jpg" media="(max-width: 500px)">'');',
'                     htp.p(''<source srcset="https://imagens-portais.s3.us-east-1.amazonaws.com/portal-rms/check-up-anual-banner.jpg">'');',
'                     htp.p(''<img src="https://imagens-portais.s3.us-east-1.amazonaws.com/portal-rms/check-up-anual-banner.jpg" alt="PET" style="width:100%;">'');',
'                   htp.p(''</picture>'');',
'                  htp.p(''</div>'');',
'                  END IF;',
'',
'',
'',
'                  IF :GLOBAL_STA_EPHARMA = 1 THEN',
'                  htp.p(''<div class="item">'');',
'                    htp.p(''<picture>'');',
'                     htp.p(''<source srcset="https://imagens-portais.s3.us-east-1.amazonaws.com/portal-rms/desconto-medicamentos-mobile.jpg" media="(max-width: 500px)">'');',
'                     htp.p(''<source srcset="https://imagens-portais.s3.us-east-1.amazonaws.com/portal-rms/desconto-medicamentos-banner.jpg">'');',
unistr('                     htp.p(''<img src="https://imagens-portais.s3.us-east-1.amazonaws.com/portal-rms/desconto-medicamentos-banner.jpg" alt="Assist\00EAncia Nutricional" style="width:100%;">'');'),
'                   htp.p(''</picture>'');',
'                  htp.p(''</div>'');',
'                  END IF;',
'',
'                    IF :GLOBAL_STA_DESCONTO_CASHBACK = 1 THEN',
'                        htp.p(''<div class="item">'');',
'                            htp.p(''<picture>'');',
'                             htp.p(''<source srcset="https://imagens-portais.s3.us-east-1.amazonaws.com/portal-rms/desconto-cash-back-mobile.png" media="(max-width: 500px)">'');',
'                             htp.p(''<source srcset="https://imagens-portais.s3.us-east-1.amazonaws.com/portal-rms/desconto-cash-back-banner.jpg">'');',
unistr('                             htp.p(''<img src="https://imagens-portais.s3.us-east-1.amazonaws.com/portal-rms/desconto-cash-back-banner.jpg" alt="Assist\00EAncia Nutricional" style="width:100%;">'');'),
'                           htp.p(''</picture>'');',
'                        htp.p(''</div>'');',
'                    END IF;',
'',
'                    IF :GLOBAL_STA_TELEMEDICINA = 1 THEN',
'                        htp.p(''<div class="item">'');',
'                            htp.p(''<picture>'');',
'                             htp.p(''<source srcset="https://imagens-portais.s3.us-east-1.amazonaws.com/portal-rms/orientacao-saude-online-mobile.jpg" media="(max-width: 500px)">'');',
'                             htp.p(''<source srcset="https://imagens-portais.s3.us-east-1.amazonaws.com/portal-rms/orientacao-saude-online-banner.jpg">'');',
unistr('                             htp.p(''<img src="https://imagens-portais.s3.us-east-1.amazonaws.com/portal-rms/orientacao-saude-online-banner.jpg" alt="Assist\00EAncia Nutricional" style="width:100%;">'');'),
'                           htp.p(''</picture>'');',
'                        htp.p(''</div>'');',
'                    END IF;',
'',
'                    IF :GLOBAL_STA_SUBSIDIO_MEDICAMENTO = 1 THEN',
'                        htp.p(''<div class="item">'');',
'                            htp.p(''<picture>'');',
'                             htp.p(''<source srcset="https://imagens-portais.s3.us-east-1.amazonaws.com/portal-rms/subsidio-medicamento-mobile.png" media="(max-width: 500px)">'');',
'                             htp.p(''<source srcset="https://imagens-portais.s3.us-east-1.amazonaws.com/portal-rms/subsidio-medicamento-banner.png">'');',
unistr('                             htp.p(''<img src="https://imagens-portais.s3.us-east-1.amazonaws.com/portal-rms/subsidio-medicamento-banner.png" alt="Assist\00EAncia Nutricional" style="width:100%;">'');'),
'                           htp.p(''</picture>'');',
'                        htp.p(''</div>'');',
'                    END IF;',
'',
'                    IF :GLOBAL_STA_DEPENDENTE = 1 THEN',
'                        htp.p(''<div class="item">'');',
'                            htp.p(''<picture>'');',
'                             htp.p(''<source srcset="https://imagens-portais.s3.amazonaws.com/portal-rms/banner1-mobile-home-rms.png" media="(max-width: 500px)">'');',
'                             htp.p(''<source srcset="https://imagens-portais.s3.amazonaws.com/portal-rms/banner1-home-rms.png">'');',
unistr('                             htp.p(''<img src="https://imagens-portais.s3.amazonaws.com/portal-rms/banner1-home-rms.png" alt="Beneficios_Para_Voc\00EA" style="width:100%;">'');'),
'                            htp.p(''</picture>'');',
'                        htp.p(''</div>'');',
'                    END IF;',
'',
'                    IF :GLOBAL_IA_MEDIKTOR = 1 THEN -- DEMANDA_37091',
'                        htp.p(''<div class="item">'');',
'                            htp.p(''<picture>'');',
'                            htp.p(''<source srcset="https://imagens-portais.s3.us-east-1.amazonaws.com/portal-rms/banner-enf-virtual-mobile.png" media="(max-width: 500px)">'');',
'                            htp.p(''<source srcset="https://imagens-portais.s3.us-east-1.amazonaws.com/portal-rms/banner-enf-virtual-home.png">'');',
'                            htp.p(''<img src="https://imagens-portais.s3.us-east-1.amazonaws.com/portal-rms/banner-enf-virtual-home.png" alt="ia_mediktor" style="width:100%;">'');',
'                            htp.p(''</picture>'');',
'                        htp.p(''</div>'');',
'                    END IF;',
'',
'                    IF :GLOBAL_STA_PRECO_FIXO = 1 THEN -- demanda_38169',
'                        htp.p(''<div class="item">'');',
'                            htp.p(''<picture>'');',
'                            htp.p(''<source srcset="https://imagens-portais.s3.us-east-1.amazonaws.com/portal-rms/banner-mobile-rms.png" media="(max-width: 500px)">'');',
'                            htp.p(''<source srcset="https://imagens-portais.s3.us-east-1.amazonaws.com/portal-rms/banner-rms.png">'');',
'                            htp.p(''<img src="https://imagens-portais.s3.us-east-1.amazonaws.com/portal-rms/banner-rms.png" alt="ia_mediktor" style="width:100%;">'');',
'                            htp.p(''</picture>'');',
'                        htp.p(''</div>'');',
'                    END IF;',
'',
'                    IF :GLOBAL_STA_ASSISTENCIA_PET = 1 THEN',
'                        htp.p(''<div class="item">'');',
'                            htp.p(''<picture>'');',
'                            htp.p(''<source srcset="https://imagens-portais.s3.us-east-1.amazonaws.com/portal-rms/assistencia-pet-rms-ligacao.jpg" media="(max-width: 500px)">'');',
'                            htp.p(''<source srcset="https://imagens-portais.s3.us-east-1.amazonaws.com/portal-rms/assistencia-pet-rms-banner.jpg">'');',
'                            htp.p(''<img src="https://imagens-portais.s3.us-east-1.amazonaws.com/portal-rms/assistencia-pet-rms-banner-mobile.jpg" alt="assistencia-pet" style="width:100%;">'');',
'                            htp.p(''</picture>'');',
'                        htp.p(''</div>'');',
'                    END IF;',
'',
'',
'                ',
'                htp.p(''</div> '');',
'',
'                IF :GLOBAL_STA_DESCONTO_CASHBACK = 1 OR :GLOBAL_STA_APOIO_EMOCIONAL = 1 ',
'                   OR :GLOBAL_STA_CHECKUP = 1 OR :GLOBAL_STA_EPHARMA = 1 ',
'                   OR :GLOBAL_STA_TELEMEDICINA = 1 OR :GLOBAL_STA_SUBSIDIO_MEDICAMENTO = 1 ',
'                   OR :GLOBAL_STA_DEPENDENTE = 1 OR :GLOBAL_STA_ASSISTENCIA_PET = 1  THEN',
'',
'                    IF V_COUNT > 0 THEN',
'',
'                        -- Left and right controls -->',
'                        htp.p(''<a class="left carousel-control" href="#myCarousel" data-slide="prev">'');',
'                          htp.p(''<span class="glyphicon glyphicon-chevron-left"></span>'');',
'                          htp.p(''<span class="sr-only">Previous</span>'');',
'                        htp.p(''</a>'');',
'                        htp.p(''<a class="right carousel-control" href="#myCarousel" data-slide="next">'');',
'                          htp.p(''<span class="glyphicon glyphicon-chevron-right"></span>'');',
'                          htp.p(''<span class="sr-only">Next</span>'');',
'                        htp.p(''</a>'');',
'                    END IF;',
'',
'                END IF;',
'        htp.p(''</div>'');',
'    htp.p(''</div>'');',
'END;'))
,p_plug_source_type=>'NATIVE_PLSQL'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(189910250273878415)
,p_plug_name=>'Inadimplente'
,p_region_template_options=>'#DEFAULT#:i-h240:t-Region--removeHeader:t-Region--noUI:t-Region--scrollBody:margin-top-lg'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>100
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="inadimplente">Atendimento Suspenso</div>',
'<div class="central">Entre em contato com a central de atendimento</div>',
'<div class="central">&P0_TELEFONE_CENTRAL.</div>'))
,p_plug_display_condition_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_plug_display_when_condition=>'P6_INADIMPLENTE'
,p_plug_display_when_cond2=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(204352860937974069)
,p_plug_name=>unistr('Acesso r\00E1pido')
,p_region_template_options=>'#DEFAULT#:t-Region--stacked:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>90
,p_include_in_reg_disp_sel_yn=>'Y'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''&P0_LINK_IMG.icon-dados-cadastrais.svg'' IMAGEM,',
'       ''Dados cadastrais''          TEXTO,',
'       1                           ORDEM,',
'       APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                          P_PAGE        => 1,',
'                          P_CLEAR_CACHE => 1) LINK',
'  FROM DUAL',
'  UNION ALL',
'  SELECT ''&P0_LINK_IMG.icon-agendamento-consultas.svg'' IMAGEM,',
'         ''Agendamento de consultas copart''    TEXTO,',
'          2                            ORDEM,',
'          APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                             P_PAGE        => 50,',
'                             P_ITEMS       => ''P50_TIPO,P50_ESPECIALIDADE,P50_CEP,P50_IBGE,P50_ESTADO,P50_CIDADE,P50_TIPOBUSCA,P50_MOBILE,P50_LONGITUDE,P50_LATITUDE,P50_RETORNO_QUERY,P50_TIPO_CATEGORIA'',',
'                             P_VALUES      => ''1'')',
'  FROM DUAL',
' -- WHERE PKG_RMS_COPART.FNC_REDE_CREDENCIADA(:GLOBAL_ID_CONTRATO_PLANO) in (1,2)',
'  UNION ALL',
'SELECT ''&P0_LINK_IMG.icon-agendamento-exames.svg'' IMAGEM,',
'       ''Agendamento de exames''      TEXTO,',
'       3                            ORDEM,',
'       APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                          P_PAGE        => 50,',
'                          P_ITEMS       => ''P50_TIPO,P50_ESPECIALIDADE,P50_CEP,P50_IBGE,P50_ESTADO,P50_CIDADE,P50_TIPOBUSCA,P50_MOBILE,P50_LONGITUDE,P50_LATITUDE,P50_RETORNO_QUERY,P50_TIPO_CATEGORIA'',',
'                          P_VALUES      => ''2'')',
'  FROM DUAL',
' WHERE PKG_RMS_COPART.FNC_REDE_CREDENCIADA(:GLOBAL_ID_CONTRATO_PLANO) = 2',
'UNION ALL',
'  SELECT ''&P0_LINK_IMG.icon-agendamento-consultas.svg'' IMAGEM,',
'        -- ''Agendamento de Consultas''    TEXTO,',
'         ''Atendimento Presencial copart''    TEXTO,',
'          2                            ORDEM,',
'          APEX_PAGE.GET_URL (P_APPLICATION => 270,',
'                             P_PAGE        => 15,',
'                             P_ITEMS       => ''P_ID_BENEFICIARIO,P_APP_ID,P_COR_1,P_COR_2,P_COR_3,P_COR_4,P_0800,P_WHATSAPP,P15_TIPO_ATENDIMENTO'',',
'                             P_VALUES      => :GLOBAL_ID_CLIENTE_BENEFICIARIO ',
'                                              ||'',''|| :APP_ID',
'                                              ||'',''|| ''ce1c1c''',
'                                              ||'',''|| ''3f3f40''',
'                                              ||'',''|| ''f6f8fa''',
'                                              ||'',''|| ''f6f8fa''',
'                                              ||'',''|| :P0_TELEFONE_CENTRAL',
'                                              ||'',''|| :GLOBAL_TELEFONE_WHATSAPP',
'                                              ||'',''|| 1 )',
'  FROM DUAL',
' -- WHERE PKG_RMS_COPART.FNC_REDE_CREDENCIADA(:GLOBAL_ID_CONTRATO_PLANO) = 5',
'UNION ALL',
'  SELECT ''&P0_LINK_IMG.icon-agendamento-consultas.svg'' IMAGEM,',
'         ''Agendamento de Exames''    TEXTO,',
'          2                            ORDEM,',
'          APEX_PAGE.GET_URL (P_APPLICATION => 270,',
'                             P_PAGE        => 15,',
'                             P_ITEMS       => ''P_ID_BENEFICIARIO,P_APP_ID,P_COR_1,P_COR_2,P_COR_3,P_COR_4,P_0800,P_WHATSAPP,P15_TIPO_ATENDIMENTO'',',
'                             P_VALUES      => :GLOBAL_ID_CLIENTE_BENEFICIARIO ',
'                                              ||'',''|| :APP_ID',
'                                              ||'',''|| ''ce1c1c''',
'                                              ||'',''|| ''3f3f40''',
'                                              ||'',''|| ''f6f8fa''',
'                                              ||'',''|| ''f6f8fa''',
'                                              ||'',''|| :P0_TELEFONE_CENTRAL',
'                                              ||'',''|| :GLOBAL_TELEFONE_WHATSAPP',
'                                              ||'',''|| 2 )',
'  FROM DUAL',
'  WHERE PKG_RMS_COPART.FNC_REDE_CREDENCIADA(:GLOBAL_ID_CONTRATO_PLANO) = 2',
'UNION ALL',
'SELECT ''&P0_LINK_IMG.icon-agendamento-consultas.svg'' IMAGEM,',
unistr('       ''Sa\00FAde Mental''               TEXTO,'),
'       3                            ORDEM,',
'       APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                          P_PAGE        => 50,',
'                         -- P_ITEMS       => ''P50_TIPO,P50_ESPECIALIDADE,P50_CEP,P50_IBGE,P50_ESTADO,P50_CIDADE,P50_TIPOBUSCA,P50_MOBILE,P50_LONGITUDE,P50_LATITUDE,P50_RETORNO_QUERY,P50_TIPO_CATEGORIA'',',
'                          P_ITEMS       => ''P50_TIPO,P50_TIPO_CATEGORIA'',',
'                          P_VALUES      => ''1,44'',',
'                          P_REQUEST     => ''mental'')',
'  FROM DUAL',
' WHERE :GLOBAL_STA_SAUDE_MENTAL = 1',
'UNION ALL',
'SELECT ''&P0_LINK_IMG.icon-desconto-medicamento.svg'' IMAGEM,',
unistr('       ''Medicamentos e Farm\00E1cias''          TEXTO,'),
'       4                            ORDEM,',
'       APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                          P_PAGE        => 67,',
'                          P_CLEAR_CACHE => 67)',
'  FROM DUAL',
' WHERE :GLOBAL_STA_EPHARMA = 1',
' UNION ALL',
'  SELECT ''&P0_LINK_IMG.icon-desconto-cashback.svg'' IMAGEM,',
'         ''Descontos e Cashback'' TEXTO,',
'         15 ORDEM,',
'          APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                             P_PAGE        => 9995,',
'                             p_request     =>''ACESSO'')  LINK',
'  FROM DUAL',
' WHERE :GLOBAL_STA_DESCONTO_CASHBACK = 1',
'UNION ALL',
'SELECT ''&P0_LINK_IMG.icon-meus-agendamentos.svg#'' IMAGEM,',
unistr('       ''Minhas Solicita\00E7\00F5es''          TEXTO,'),
'       6                            ORDEM,',
'       APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                          P_PAGE        => 3,',
'                          P_CLEAR_CACHE => 3,',
'                          P_ITEMS       => ''P3_NUM_PROTOCOLO'',',
'                          P_VALUES      => '''')',
'  FROM DUAL',
' WHERE :GLOBAL_STA_AGENDAMENTO = 1',
'UNION ALL',
'SELECT ''&P0_LINK_IMG.icon-carteirinha.svg'' IMAGEM,',
'       ''Carteirinha''          TEXTO,',
'       7                            ORDEM,',
'       APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                          P_PAGE        => 12,',
'                          P_CLEAR_CACHE => 12)',
'  FROM DUAL',
'UNION ALL',
'SELECT ''&P0_LINK_IMG.icon-agendamento-checkup.svg'' IMAGEM,',
'       ''Agendamento de Check-UP Anual''          TEXTO,',
'       8                            ORDEM,',
'       APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                          P_PAGE        => 60,',
'                          P_CLEAR_CACHE => 60)',
'  FROM DUAL',
' WHERE :GLOBAL_STA_CHECKUP = 1',
' UNION ALL',
'  SELECT ''&P0_LINK_IMG.icon-assist-pet.svg'' IMAGEM,',
unistr('       ''Assist\00EAncia PET''          TEXTO,'),
'       10                            ORDEM,',
'       APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                          P_PAGE        => 124,',
'                          P_CLEAR_CACHE => 124)',
'  FROM DUAL',
' WHERE :GLOBAL_STA_ASSISTENCIA_PET = 1  ',
'--  WHERE :GLOBAL_STA_IGS_COMBO = 1',
'--    AND :GLOBAL_COD_IGS_COMBO IN (31095741,31095742,31095744)',
' UNION ALL',
'SELECT ''&P0_LINK_IMG.icon-assist-cesta.svg'' IMAGEM,',
unistr('       ''Cesta B\00E1sica''          TEXTO,'),
'       10                            ORDEM,',
'       APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                          P_PAGE        => 79,',
'                          P_CLEAR_CACHE => 79)',
'  FROM DUAL',
' WHERE :GLOBAL_STA_IGS_CESTA = 1',
'   AND :GLOBAL_COD_IGS_CESTA IN (31076029,31076031)',
'UNION ALL',
'SELECT ''&P0_LINK_IMG.icon-seguros.svg'' IMAGEM,',
'       ''Seguro Acidentes pessoais ''          TEXTO,',
'       11                                  ORDEM,',
'       APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                          P_PAGE        => 87,',
'                          P_CLEAR_CACHE => 87)',
'  FROM DUAL',
' WHERE :GLOBAL_STA_SEGURO = 1',
'UNION ALL',
'SELECT ''&P0_LINK_IMG.icon-seguro-vida.svg'' IMAGEM,',
'       ''Seguro Vida ''          TEXTO,',
'       11                                  ORDEM,',
'       APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                          P_PAGE        => 87,',
'                          P_CLEAR_CACHE => 87)',
'  FROM DUAL',
' WHERE :GLOBAL_STA_SEGURO_VIDA = 1',
'UNION ALL',
'SELECT ''&P0_LINK_IMG.icon-orientacao-odonto.svg'' IMAGEM,',
unistr('       ''Odontologia de Urg\00EAncia''          TEXTO,'),
'       11                                  ORDEM,',
'       APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                          P_PAGE        => 82,',
'                          P_CLEAR_CACHE => 82)',
'  FROM DUAL',
' WHERE :GLOBAL_STA_ODONTOLOGICA = 1',
'UNION ALL',
'SELECT ''&P0_LINK_IMG.icon-assist-funeral.svg'' IMAGEM,',
unistr('       ''Assist\00EAncia Funer\00E1ria''          TEXTO,'),
'       12                            ORDEM,',
'       APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                          P_PAGE        => 88,',
'                          P_CLEAR_CACHE => 88)',
'  FROM DUAL',
' WHERE :GLOBAL_STA_ASSISTENCIA_FUNERAL = 1',
'UNION ALL',
'SELECT ''&P0_LINK_IMG.icon-assist-residencial.svg'' IMAGEM,',
unistr('       ''Assist\00EAncia Residencial''          TEXTO,'),
'       13                            ORDEM,',
'       APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                          P_PAGE        => 86,',
'                          P_CLEAR_CACHE => 86)',
'  FROM DUAL',
' WHERE :GLOBAL_STA_ASSISTENCIA_RESIDENCIAL = 1',
'UNION ALL',
'SELECT ''&P0_LINK_IMG.icon-assist-veicular.svg'' IMAGEM,',
unistr('       ''Assist\00EAncia Veicular''          TEXTO,'),
'       14                            ORDEM,',
'       APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                          P_PAGE        => 89,',
'                          P_CLEAR_CACHE => 89)',
'  FROM DUAL',
' WHERE :GLOBAL_STA_ASSISTENCIA_VEICULAR = 1',
'UNION ALL',
'SELECT ''&P0_LINK_IMG.icon-morte-acidental.svg'' IMAGEM,',
'       ''Seguro de Vida Acidentes''          TEXTO,',
'       15                         ORDEM,',
'       APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                          P_PAGE        => 85,',
'                          P_CLEAR_CACHE => 85)',
'  FROM DUAL',
' WHERE :GLOBAL_STA_MORTE_ACIDENTAL = 1',
' UNION ALL',
'SELECT ''&P0_LINK_IMG.icon-assist-fitness.svg'' IMAGEM,',
unistr('       ''Assist\00EAncia Fitness''          TEXTO,'),
'       15                         ORDEM,',
'       APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                          P_PAGE        => 83,',
'                          P_CLEAR_CACHE => 83)',
'  FROM DUAL',
' WHERE :GLOBAL_STA_ASSISTENCIA_FITNESS = 1',
'UNION ALL',
'SELECT ''&P0_LINK_IMG.icon-fale-conosco.svg'' IMAGEM,',
'       ''Fale conosco''          TEXTO,',
'       15                            ORDEM,',
'       APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                          P_PAGE        => 92, --37(antigo)',
'                          P_CLEAR_CACHE => 92)',
'  FROM DUAL',
'UNION ALL',
'SELECT ''&P0_LINK_IMG.icon-telemedicina.svg'' IMAGEM,',
'       ',
'       --''Telemedicina''          TEXTO,',
unistr('       ''Orienta\00E7\00E3o de Sa\00FAde Online''          TEXTO,'),
'       16                      ORDEM,',
'       APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                          P_PAGE        => 15,',
'                          P_CLEAR_CACHE => 15,',
'                          P_ITEMS       => ''P15_TIPO_SERVICO'', ',
unistr('                          P_VALUES      => ''Orienta\00E7\00E3o de Sa\00FAde Online'') '),
'                        ',
'  FROM DUAL',
' WHERE :GLOBAL_STA_TELEMEDICINA = 1',
'   AND :GLOBAL_ID_CONTRATO_PLANO NOT IN (1192,1191) -- 26/07/2024 SOLICITADO PARA OS PLANOS DA LOCKTON',
'UNION ALL',
'SELECT ''&P0_LINK_IMG.icon-assist-psicologica.svg'' IMAGEM,',
'       --''Telepsicologia''          TEXTO,',
unistr('       --''Assist\00EAncia Psicol\00F3gica'' TEXTO,'),
'       ''Psicologia Online''      TEXTO, -- demanda 38233 ',
'       17                         ORDEM,',
'       APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                          P_PAGE        => 15,',
'                          P_CLEAR_CACHE => 15,',
'                          P_ITEMS       => ''P15_TIPO_SERVICO'', -- 20096 - Ajuste APEX 10/07/2024',
'                          P_VALUES      => ''Psicologia On-line'') -- demanda_38233',
'                         ',
'  FROM DUAL',
' WHERE :GLOBAL_STA_TELEPSICOLOGIA = 1',
'UNION ALL',
' SELECT ''&P0_LINK_IMG.icon-telemedicina.svg'' IMAGEM,',
unistr('        --''Assist\00EAncia Psicol\00F3gica''          TEXTO,'),
'        ''Apoio Emocional''          TEXTO,',
'        17                         ORDEM,',
'        APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                           P_PAGE        => 15,',
'                           P_CLEAR_CACHE => 15,',
'                           P_ITEMS       => ''P15_TIPO_SERVICO'', -- demanda_38233',
'                           P_VALUES      => ''Apoio Emocional'') -- demanda_38233',
'   FROM DUAL',
'  WHERE :GLOBAL_STA_APOIO_EMOCIONAL = 1',
'  UNION ALL ',
' SELECT ''&P0_LINK_IMG.icon-telemedicina.svg'' IMAGEM,',
'        ''Apoio Nutri Online''          TEXTO,',
'        17                         ORDEM,',
'        APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                           P_PAGE        => 15,',
'                           P_CLEAR_CACHE => 15,',
'                           P_ITEMS       => ''P15_TIPO_SERVICO'', -- demanda_44032 ',
'                           P_VALUES      => ''Apoio Nutri Online'') -- demanda_44032 ',
'   FROM DUAL',
'  WHERE :GLOBAL_STA_APOIO_NUTRI = 1',
'  UNION ALL',
'SELECT ''#APP_FILES#icon-dependentes.png'' IMAGEM,',
'       ''Dependentes''          TEXTO,',
'       18                         ORDEM,',
'       APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                          P_PAGE        => 7,',
'                          P_CLEAR_CACHE => 7)',
'  FROM DUAL',
' WHERE :GLOBAL_STA_DEPENDENTE = 1',
'   AND :GLOBAL_ID_BENEFICIARIO_TIPO = 1',
'UNION ALL',
'SELECT ''#APP_FILES#icone_sorteio_mensal.png'' IMAGEM,',
'       ''Sorteio Mensal''          TEXTO,',
'       18                         ORDEM,',
'       APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                          P_PAGE        => 105,',
'                          P_CLEAR_CACHE => 105)',
'  FROM DUAL',
' WHERE :GLOBAL_STA_CAPITALIZACAO = 1 ',
'UNION ALL',
'SELECT ''&P0_LINK_IMG.icon-forma-pagamento.svg'' IMAGEM,',
unistr('       ''Meus cart\00F5es''          TEXTO,'),
'       19                         ORDEM,',
'       APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                          P_PAGE        => 44,',
'                          P_CLEAR_CACHE => 44)',
'  FROM DUAL',
' WHERE :GLOBAL_GATEWAY_PAGTO = 2',
'UNION ALL',
'SELECT ''&P0_LINK_IMG.icon-historico-pagamento.svg'' IMAGEM,',
unistr('       ''Hist\00F3rico de pagamentos''  TEXTO,'),
'       20                         ORDEM,',
'       APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                          P_PAGE        => 46,',
'                          P_CLEAR_CACHE => 46)',
'  FROM DUAL',
' WHERE :GLOBAL_GATEWAY_PAGTO = 1',
' UNION ALL',
'SELECT ''&P0_LINK_IMG.icon-subsidio-medicamento.svg'' IMAGEM,',
unistr('       ''Subs\00EDdio de Medicamentos''          TEXTO,'),
'       21                         ORDEM,',
'       APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                          P_PAGE        => 95,',
'                          P_CLEAR_CACHE => 95)',
'  FROM DUAL',
' WHERE :GLOBAL_STA_SUBSIDIO_MEDICAMENTO = 1',
' UNION ALL',
'  SELECT ''&P0_LINK_IMG.icon-assist-nutri.svg'' IMAGEM,',
'         ''Consulta Nutri Online'' TEXTO,',
'          22 ORDEM,',
'          APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                             P_PAGE        => 81)  LINK',
'  FROM DUAL',
'    WHERE :GLOBAL_STA_ASSISTENCIA_NUTRICIONAL = 1',
'UNION ALL',
'  SELECT ''&P0_LINK_IMG.icon-internacao-hospitalar.svg'' imagem,--''&P0_LINK_IMG.icon-assist-nutri.svg'' IMAGEM,',
unistr('         ''Interna\00E7\00E3o Hospitalar'' TEXTO,'),
'          23 ORDEM,',
'          APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                             P_PAGE        => 93)  LINK',
'  FROM DUAL',
' WHERE :GLOBAL_STA_INTEGRACAO_AIG = 1 -- DEMANDA 34315',
' UNION ALL',
'  SELECT ''&P0_LINK_IMG.icon-meus-agendamentos.svg#'' IMAGEM,',
unistr('       ''Hist\00F3rico de Assist\00EAncias''  TEXTO,'),
'       6                            ORDEM,',
'       APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                          P_PAGE        => 106,',
'                          P_CLEAR_CACHE => 106)',
'  FROM DUAL',
' WHERE :GLOBAL_STA_HISTORICO_ASSISTENCIA = 1',
'-- INICIO DEMANDA 37166 - APEX 30/08/2024 --',
'UNION ALL ',
' SELECT ''&P0_LINK_IMG.icon-telemedicina.svg''   IMAGEM,',
'       --''Telemedicina - 24h''           TEXTO,',
'       ''Consultas Online 24h''           TEXTO,',
'        24                            ORDEM,',
'        /*APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                           P_PAGE        => 6,',
'                           P_CLEAR_CACHE => 6,',
'                           P_REQUEST     => ''TELEMEDICINA24H'')*/',
'        APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                           P_PAGE        => 108,',
'                           P_CLEAR_CACHE => 108,',
'                           P_ITEMS       => ''P108_ID_BENEFICIARIO'',',
'                           P_VALUES      => :GLOBAL_ID_CLIENTE_BENEFICIARIO)',
'  FROM DUAL',
' WHERE :GLOBAL_STA_TELEMEDICINA24H = 1 --PKG_TELECONSULTA.FNC_RETORNA_TELEMEDICINA24(:GLOBAL_ID_CONTRATO_PLANO) = 1',
'UNION ALL',
'  SELECT ''&P0_LINK_IMG.icon-telemedicina.svg'' IMAGEM,',
'         --''Telemedicina - Especialidades''      TEXTO,',
'         ''Consultas Online - Especialidades''      TEXTO,',
'          25                                  ORDEM,',
'          CASE WHEN :GLOBAL_FORNECEDOR_TELEAGENDAMENTO = ''DOC24'' THEN',
'                      APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                                         P_PAGE        => 113,',
'                                         P_CLEAR_CACHE => 113,',
'                                         P_ITEMS       => ''P113_ID_BENEFICIARIO'',',
'                                         P_VALUES      => :GLOBAL_ID_CLIENTE_BENEFICIARIO)',
'               WHEN :GLOBAL_FORNECEDOR_TELEAGENDAMENTO = ''BRTELE'' THEN',
'                      APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                                         P_PAGE        => 111,',
'                                         P_CLEAR_CACHE => 111,',
'                                         P_ITEMS       => ''P111_ID_BENEFICIARIO'',',
'                                         P_VALUES      => :GLOBAL_ID_CLIENTE_BENEFICIARIO)           ',
'               END                                 ',
'  FROM DUAL',
'  WHERE EXISTS(SELECT 1',
'                 FROM VW_CONTRATO_TELESERVICO ',
'                WHERE TIPO_SERVICO      = ''TELEAGENDAMENTO_PORTAL''',
'                  AND ID_CONTRATO_PLANO = :GLOBAL_ID_CONTRATO_PLANO)',
'-- FIM DEMANDA 37166 - APEX 30/08/2024 --',
'UNION ALL -- DEMANDA_37091',
'  SELECT --''#APP_FILES#enf-virtual.png'' IMAGEM,',
'         ''https://imagens-portais.s3.us-east-1.amazonaws.com/portal-rms/enf-virtual.svg'' IMAGEM,   ',
'         ''Enfermeira Virtual''           TEXTO,',
'          26                            ORDEM,',
'          APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                             P_PAGE        => 116,',
'                             P_CLEAR_CACHE => 116)',
'  FROM DUAL',
'  WHERE :GLOBAL_IA_MEDIKTOR = 1',
'UNION ALL',
'SELECT ''#APP_FILES#campanha.png'' IMAGEM,',
'       ''Campanha''          TEXTO,',
'       15                            ORDEM,',
'       APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                          P_PAGE        => 124, --115 em HML',
'                          P_CLEAR_CACHE => 124)',
'  FROM DUAL',
'UNION ALL',
'SELECT ''&P0_LINK_IMG.icon-morte-acidental.svg'' IMAGEM,',
unistr('       ''Pre\00E7o Fixo''          TEXTO,'),
'       27                         ORDEM,',
'       APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                          P_PAGE        => 117,',
'                          P_CLEAR_CACHE => 117)',
'  FROM DUAL',
' WHERE :GLOBAL_STA_PRECO_FIXO = 1 -- demanda_38169',
' UNION ALL',
'SELECT ''#APP_FILES#assistencia_maternidade.svg'' IMAGEM,',
'       ''Assistencia Maternidade''                TEXTO,',
'       28                                       ORDEM,',
'       APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                          P_PAGE        => 121,',
'                          P_CLEAR_CACHE => 121)',
'  FROM DUAL',
' WHERE :GLOBAL_STA_ASSISTENCIA_MATERNIDADE = 1 -- demanda_49125',
'  UNION ALL',
'SELECT ''#APP_FILES#assistencia_estar_bem.svg'' IMAGEM,',
'       ''Assistencia Estar Bem''                TEXTO,',
'       29                                     ORDEM,',
'       APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                          P_PAGE        => 122,',
'                          P_CLEAR_CACHE => 122)',
'  FROM DUAL',
' WHERE :GLOBAL_STA_ASSISTENCIA_ESTAR_BEM = 1 -- demanda_49125'))
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_CARDS'
,p_plug_query_num_rows_type=>'SCROLL'
,p_show_total_row_count=>false
,p_plug_display_condition_type=>'VAL_OF_ITEM_IN_COND_NOT_EQ_COND2'
,p_plug_display_when_condition=>'P6_INADIMPLENTE'
,p_plug_display_when_cond2=>'S'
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
 p_id=>wwv_flow_imp.id(204352979859974070)
,p_region_id=>wwv_flow_imp.id(204352860937974069)
,p_layout_type=>'GRID'
,p_grid_column_count=>4
,p_title_adv_formatting=>false
,p_title_column_name=>'TEXTO'
,p_sub_title_adv_formatting=>false
,p_body_adv_formatting=>false
,p_second_body_adv_formatting=>false
,p_icon_source_type=>'URL'
,p_icon_image_url=>'&IMAGEM.'
,p_icon_css_classes=>'icone'
,p_icon_position=>'START'
,p_media_adv_formatting=>false
);
wwv_flow_imp_page.create_card_action(
 p_id=>wwv_flow_imp.id(204353122938974071)
,p_card_id=>wwv_flow_imp.id(204352979859974070)
,p_action_type=>'FULL_CARD'
,p_display_sequence=>10
,p_link_target_type=>'REDIRECT_URL'
,p_link_target=>'&LINK.'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(229842604291610958)
,p_plug_name=>'Banner_mobile'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>70
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT IMBA.SEQUENCE_NO SLIDE_KEY',
',      IMBA.URL         SLIDE_URL',
'  FROM RMS_IMAGE_BANNERS IMBA',
' WHERE IMBA.APP         = 139',
'   AND IMBA.PAGE_NUMBER = 6',
'   AND IMBA.TIPO        = ''M''',
'ORDER BY SEQUENCE_NO'))
,p_plug_source_type=>'PLUGIN_ORCLKING.BOOTSTRAP.CAROUSEL.EXTENSION'
,p_plug_display_condition_type=>'NEVER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'attribute_01', '284',
  'attribute_02', '330',
  'attribute_03', 'Y',
  'attribute_04', '10',
  'attribute_05', '0')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(292331221441541276)
,p_plug_name=>'Banner_desktop'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>60
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT IMBA.SEQUENCE_NO SLIDE_KEY',
',      IMBA.URL         SLIDE_URL',
'  FROM RMS_IMAGE_BANNERS IMBA',
' WHERE IMBA.APP         = 139',
'   AND IMBA.PAGE_NUMBER = 6',
'   AND IMBA.TIPO        = ''W''',
'ORDER BY SEQUENCE_NO'))
,p_plug_source_type=>'PLUGIN_ORCLKING.BOOTSTRAP.CAROUSEL.EXTENSION'
,p_plug_display_condition_type=>'NEVER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'attribute_02', '1140',
  'attribute_03', 'Y',
  'attribute_04', '10',
  'attribute_05', '0')).to_clob
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(408597324615391520)
,p_branch_name=>'BTN_Teleconsulta'
,p_branch_action=>'f?p=&APP_ID.:15:&SESSION.::&DEBUG.:15::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_branch_condition_type=>'REQUEST_IN_CONDITION'
,p_branch_condition=>'Teleconsulta'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(390198822569342152)
,p_branch_name=>'BTN_WHATS'
,p_branch_action=>'javascript:BtnWhats();'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>20
,p_branch_condition_type=>'REQUEST_IN_CONDITION'
,p_branch_condition=>'HomeWhats'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(153866850549277629)
,p_name=>'P6_REQUEST'
,p_item_sequence=>190
,p_item_plug_id=>wwv_flow_imp.id(448419884746949256)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(153867001441277630)
,p_name=>'P6_TIPO_ATENDIMENTO'
,p_item_sequence=>200
,p_item_plug_id=>wwv_flow_imp.id(448419884746949256)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(176584403343264239)
,p_name=>'P0_ACEITE_TERMO'
,p_item_sequence=>150
,p_item_plug_id=>wwv_flow_imp.id(448419884746949256)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(186824032303951124)
,p_name=>'P6_RETURN_103'
,p_item_sequence=>180
,p_item_plug_id=>wwv_flow_imp.id(448419884746949256)
,p_use_cache_before_default=>'NO'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(189910186858878414)
,p_name=>'P6_INADIMPLENTE'
,p_item_sequence=>80
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(216182796661244186)
,p_name=>'P6_CONTADOR_REGRA'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(448419884746949256)
,p_use_cache_before_default=>'NO'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'V_PRIMEIRO_ACESSO NUMBER;',
'V_CONTADOR_REGRA  NUMBER := 0; ',
'V_NOME            VARCHAR2(400);',
'V_DATA_NASCIMENTO DATE;',
'V_CPF             NUMBER;',
'V_EMAIL           VARCHAR2(100);',
'V_CELULAR         VARCHAR2(20);',
'V_WHATSAPP        VARCHAR2(20);',
'V_CEP             VARCHAR2(20);',
'V_LOGRADOURO      VARCHAR2(400);',
'V_NUMERO          VARCHAR2(20);',
'V_BAIRRO          VARCHAR2(100);',
'V_CIDADE          VARCHAR2(100);',
'V_UF              VARCHAR2(2);',
'V_DATA_ALTERACAO  DATE;',
'V_DATA_ALTERACAO_FLUXO DATE;',
'BEGIN ',
unistr('-- VERIFICA SE \00C9 O PRIMEIRO ACESSO DO USUARIO'),
'/*SELECT COUNT(1)',
'  INTO V_PRIMEIRO_ACESSO',
'  FROM RMS_PORTAL_TOKEN',
' WHERE ID_BENEFICIARIO = :GLOBAL_ID_CLIENTE_BENEFICIARIO;',
'*/',
'',
'IF :P0_ACEITE_TERMO = ''N'' THEN ',
'V_CONTADOR_REGRA := 0; ',
'ELSE',
' IF :GLOBAL_PRIMEIRO_ACESSO = 0 THEN',
'    V_CONTADOR_REGRA := 1; --  CONTADOR DE REGRA RECEBE 1 SE FOR O PRIMEIRO ACESSO',
' ELSE',
unistr('    V_CONTADOR_REGRA := 0; --  CONTADOR DE REGRA RECEBE 0 SE N\00C3O FOR O PRIMEIRO ACESSO'),
' END IF;',
'',
unistr('  -- SELECT QUE RETORNA OS PRINCIPAIS DADOS DO USU\00C1RIO DADOS QUE N\00C3O PODEM SER NULOS E A DATA DE ALTERA\00C7\00C3O DOS DADOS'),
'    SELECT NOME',
'          ,DATA_NASCIMENTO',
'          ,CPF',
'          ,EMAIL',
'          ,CELULAR',
'          ,WHATSAPP',
'          ,CEP',
'          ,LOGRADOURO',
'          ,NUMERO',
'          ,BAIRRO',
'          ,CIDADE',
'          ,UF',
'       --   ,DATA_ALTERACAO',
'       --   ,DATA_ALTERACAO_FLUXO',
'      INTO V_NOME',
'        , V_DATA_NASCIMENTO',
'        , V_CPF',
'        , V_EMAIL',
'        , V_CELULAR',
'        , V_WHATSAPP',
'        , V_CEP',
'        , V_LOGRADOURO',
'        , V_NUMERO',
'        , V_BAIRRO',
'        , V_CIDADE',
'        , V_UF',
'       -- , V_DATA_ALTERACAO',
'       -- , V_DATA_ALTERACAO_FLUXO',
'      FROM RMS_CLIENTE_BENEFICIARIO',
'     WHERE ID = :GLOBAL_ID_CLIENTE_BENEFICIARIO;',
'',
'      -- SE O NOME FOR NULO RETORNA 1',
'      IF V_NOME IS NULL THEN ',
'		V_CONTADOR_REGRA := V_CONTADOR_REGRA +1;',
'	  END IF;',
'      -- SE A DATA DE NASCIMENTO FOR NULO RETORNA 1',
'      IF V_DATA_NASCIMENTO IS NULL THEN ',
'		V_CONTADOR_REGRA := V_CONTADOR_REGRA +1;',
'	  END IF;',
'      -- SE O CPF FOR NULO RETORNA 1',
'      IF V_CPF IS NULL THEN ',
'		V_CONTADOR_REGRA := V_CONTADOR_REGRA +1;',
'	  END IF;',
'      -- SE O EMAIL FOR NULO RETORNA 1',
'      IF V_EMAIL IS NULL THEN ',
'		V_CONTADOR_REGRA := V_CONTADOR_REGRA +1;',
'	  END IF;',
'      -- SE O CELULAR FOR NULO RETORNA 1',
'      IF V_CELULAR IS NULL THEN ',
'		V_CONTADOR_REGRA := V_CONTADOR_REGRA +1;',
'	  END IF;',
'      -- SE O WHATSAPP FOR NULO RETORNA 1',
'      IF V_WHATSAPP IS NULL THEN ',
'		V_CONTADOR_REGRA := V_CONTADOR_REGRA +1;',
'	  END IF;',
'      -- SE O CEP FOR NULO RETORNA 1',
'      IF V_CEP IS NULL THEN ',
'		V_CONTADOR_REGRA := V_CONTADOR_REGRA +1;',
'	  END IF;',
'      -- SE O LOGRADOURO FOR NULO RETORNA 1',
'      IF V_LOGRADOURO IS NULL THEN ',
'		V_CONTADOR_REGRA := V_CONTADOR_REGRA +1;',
'	  END IF;',
'      -- SE O NUMERO FOR NULO RETORNA 1',
'      IF V_NUMERO IS NULL THEN ',
'		V_CONTADOR_REGRA := V_CONTADOR_REGRA +1;',
'	  END IF;',
'      -- SE O BAIRRO FOR NULO RETORNA 1',
'      IF V_BAIRRO IS NULL THEN ',
'		V_CONTADOR_REGRA := V_CONTADOR_REGRA +1;',
'	  END IF;',
'      -- SE A CIDADE FOR NULO RETORNA 1',
'      IF V_CIDADE IS NULL THEN ',
'		V_CONTADOR_REGRA := V_CONTADOR_REGRA +1;',
'	  END IF;',
'      -- SE O UF FOR NULO RETORNA 1',
'      IF V_UF IS NULL THEN ',
'		V_CONTADOR_REGRA := V_CONTADOR_REGRA +1;',
'	  END IF;',
unistr('      -- SE O A DATA DE ALTERA\00C7\00C3O FOR MAIOR QUE 4 MESES RETORNA 1'),
'        IF ADD_MONTHS(V_DATA_ALTERACAO, 4) < SYSDATE ',
'           OR ADD_MONTHS(V_DATA_ALTERACAO_FLUXO, 4) < SYSDATE ',
'            THEN',
'               V_CONTADOR_REGRA := V_CONTADOR_REGRA + 1;',
'        END IF;',
'',
'',
'END IF;',
'      -- SE O RETORNO FOR MAIOR QUE 0 O ITEM CHAMA A TELA PELA AD "Valida Dados Cadastrais"',
'      return V_CONTADOR_REGRA;',
'',
'',
' END;'))
,p_source_type=>'FUNCTION_BODY'
,p_source_language=>'PLSQL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(229840445089610937)
,p_name=>'P6_MOBILE'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(292331221441541276)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(229840776794610940)
,p_name=>'AD_CHECKMOBILE'
,p_event_sequence=>5
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
,p_display_when_type=>'NEVER'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(229840867378610941)
,p_event_id=>wwv_flow_imp.id(229840776794610940)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'checkMobile();'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(229840256161610935)
,p_name=>'AD_ESCONDE_BANNER'
,p_event_sequence=>10
,p_condition_element=>'P6_MOBILE'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'0'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
,p_display_when_type=>'NEVER'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(229841029549610943)
,p_event_id=>wwv_flow_imp.id(229840256161610935)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(229842604291610958)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(229841145689610944)
,p_event_id=>wwv_flow_imp.id(229840256161610935)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(292331221441541276)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(229842890832610961)
,p_event_id=>wwv_flow_imp.id(229840256161610935)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(229842604291610958)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(229840942055610942)
,p_event_id=>wwv_flow_imp.id(229840256161610935)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(292331221441541276)
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(176584550155264241)
,p_name=>'AD_VALIDA_TERMO'
,p_event_sequence=>20
,p_condition_element=>'P0_ACEITE_TERMO'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'N'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(176584719376264242)
,p_event_id=>wwv_flow_imp.id(176584550155264241)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'openModalLgpd();'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(161823637614205590)
,p_name=>'Valida Dados Cadastrais'
,p_event_sequence=>30
,p_condition_element=>'P6_CONTADOR_REGRA'
,p_triggering_condition_type=>'NOT_EQUALS'
,p_triggering_expression=>'0'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(161823829744205591)
,p_event_id=>wwv_flow_imp.id(161823637614205590)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'openModalDados();'
,p_da_action_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF PKG_RMS_CLIENTE.FNC_RMS_VALIDA_DADOS_BENEFICIARIO_FLUXO(:GLOBAL_ID_CLIENTE_BENEFICIARIO) = 1 THEN',
'    RETURN TRUE;',
'ELSIF PKG_RMS_CLIENTE.FNC_RMS_VALIDA_DADOS_BENEFICIARIO_FLUXO(:GLOBAL_ID_CLIENTE_BENEFICIARIO) = 0 THEN',
'    RETURN FALSE;',
'END IF;',
''))
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(216182856011244187)
,p_name=>'Novo'
,p_event_sequence=>40
,p_triggering_element_type=>'JAVASCRIPT_EXPRESSION'
,p_triggering_element=>'window'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosecanceldialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(216182942662244188)
,p_event_id=>wwv_flow_imp.id(216182856011244187)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attribute_02=>'N'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(260646658181129884)
,p_process_sequence=>20
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_TELEMEDICINA_24H'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- INICIO DEMANDA 37166 - APEX 30/08/2024 --',
'DECLARE',
'    V_SUCESSO  NUMBER;',
'    V_MENSAGEM VARCHAR2(400);',
'    R_ERRO     EXCEPTION;',
'',
'BEGIN',
'    -- Melhoria feita mediante demanda 33089 --',
'    --',
'    IF :GLOBAL_FORNECEDOR_TELE24H = ''DOC24'' THEN -- atendimento DOC24',
'        PKG_INTEGRACOES_DOC24.PRC_TELEMEDICINA24H(P_ID_BENEFICIARIO     => :GLOBAL_ID_CLIENTE_BENEFICIARIO',
'                                                 ,P_USER                => :APP_USER',
'                                                 ,P_ID_PROJETO          => 40 -- REDE MAIS',
'                                                 ,P_TIPO_ATENDIMENTO    => :P6_TIPO_ATENDIMENTO',
'                                                 ,PO_SUCESSO            => V_SUCESSO',
'                                                 ,PO_MENSAGEM           => V_MENSAGEM);                                             ',
'',
'    ELSIF :GLOBAL_FORNECEDOR_TELE24H = ''BRTELE'' THEN -- atendimento Brasil Telemedicina',
'        PKG_INTEGRACOES_BRTELE.PRC_TELEMEDICINA24H(P_ID_BENEFICIARIO     => :GLOBAL_ID_CLIENTE_BENEFICIARIO   ',
'                                                  ,P_USER                => :APP_USER',
'                                                  ,P_TIPO_ATENDIMENTO    => :P6_TIPO_ATENDIMENTO',
'                                                  ,P_ID_PROJETO          => :GLOBAL_ID_PROJETO -- 50 ABCard / 40 RMS',
'                                                  ,PO_SUCESSO            => V_SUCESSO',
'                                                  ,PO_MENSAGEM           => V_MENSAGEM); ',
'    END IF;',
'',
'    :P6_REQUEST := NULL;',
'    ',
'    IF V_SUCESSO = 1',
'    THEN',
'      --',
'       APEX_APPLICATION.G_PRINT_SUCCESS_MESSAGE := V_MENSAGEM;',
'      --',
'    ELSE',
'      --',
'       :P6_CONTADOR_REGRA := 0; ',
'       RAISE R_ERRO;',
'      --',
'    END IF;',
'    --',
'    EXCEPTION',
'        WHEN R_ERRO THEN',
'            APEX_ERROR.ADD_ERROR (P_MESSAGE          => V_MENSAGEM',
'                                 ,P_DISPLAY_LOCATION => APEX_ERROR.C_INLINE_IN_NOTIFICATION );',
'END;',
'-- FIM DEMANDA 37166 - APEX 30/08/2024 --'))
,p_process_clob_language=>'PLSQL'
,p_process_when=>'P6_REQUEST'
,p_process_when_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_process_when2=>'TELEMEDICINA24H'
,p_internal_uid=>141514224978087701
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(176584513471264240)
,p_process_sequence=>30
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_VALIDA_LGPD'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
' SELECT NVL(',
'  (SELECT ''N''',
'    FROM RMS_CLIENTE_BENEFICIARIO CLBN',
'   WHERE CLBN.ID = :GLOBAL_ID_CLIENTE_BENEFICIARIO',
'     AND (CLBN.ACEITE_TERMO_LGPD = ''N'' OR CLBN.ACEITE_TERMO_LGPD IS NULL)), ''S'') INTO :P0_ACEITE_TERMO',
'  FROM DUAL;',
''))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>57452080268222057
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(189910131011878413)
,p_process_sequence=>40
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Inadimplencia 60 dias'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    V_DATA_ATUAL DATE := TRUNC(SYSDATE);',
'    V_DATA_PGTO  DATE;',
'    ',
'    V_MESES_DIFF NUMBER;    ',
'',
'    V_STATUS NUMBER;',
'    V_TIPO_COBRANCA RMS_CLIENTE_CONTRATO.TIPO_COBRANCA%TYPE;',
'BEGIN',
'    SELECT STATUS',
'      INTO V_STATUS',
'      FROM RMS_CLIENTE_BENEFICIARIO',
'     WHERE ID = :GLOBAL_ID_CLIENTE_BENEFICIARIO;',
'    ',
'    IF V_STATUS = 5 THEN',
'        :P6_INADIMPLENTE := ''S'';',
'    ELSE',
'',
'        SELECT MAX(TRUNC(DATA_PAGAMENTO))',
'          INTO V_DATA_PGTO',
'          FROM VW_PAGAMENTO_BENEFICIARIO',
'         WHERE ID_BENEFICIARIO = :GLOBAL_ID_CLIENTE_BENEFICIARIO;',
'',
'',
'        -- BASE PAGANTE',
'        SELECT TIPO_COBRANCA',
'          INTO V_TIPO_COBRANCA',
'          FROM RMS_CLIENTE_CONTRATO',
'         WHERE ID = :GLOBAL_ID_CLIENTE_CONTRATO ;',
'         ',
'        V_MESES_DIFF := MONTHS_BETWEEN(V_DATA_ATUAL,V_DATA_PGTO);',
'',
'        IF V_MESES_DIFF > 2 AND  V_TIPO_COBRANCA = ''P'' THEN',
'            --VIDA INADIMPLENTE',
'            BEGIN',
'                UPDATE RMS_CLIENTE_BENEFICIARIO',
'                   SET STATUS            = 5,',
'                       DATA_INADIMPLENTE = LOCALTIMESTAMP,',
'                       DATA_ALTERACAO    = LOCALTIMESTAMP,',
'                       USUARIO_ALTERACAO = ''RMS_PORTAL_130_VLD_INADIMPLENTE''',
'                 WHERE ID = :GLOBAL_ID_CLIENTE_BENEFICIARIO;',
'                 ',
'                 :P6_INADIMPLENTE := ''S'';',
'                 COMMIT;',
'             EXCEPTION',
'             WHEN OTHERS THEN',
'                ROLLBACK;',
'             END;',
'                 ',
'        ELSE',
'            :P6_INADIMPLENTE := ''N''; ',
'        END IF;',
'    END IF;',
'EXCEPTION',
'WHEN OTHERS THEN',
'    :P6_INADIMPLENTE := ''N'';',
'    NULL;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>70777697808836230
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(176584759105264243)
,p_process_sequence=>10
,p_process_point=>'ON_DEMAND'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_PREPARE_URL'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'   result varchar2(1000);',
'begin',
'   result := apex_util.prepare_url(apex_application.g_x01);',
'   apex_json.open_object;',
'   apex_json.write(''success'', true);',
'   apex_json.write(''url'', result);',
'   apex_json.close_object;',
'exception',
' when others then',
'   apex_json.open_object;',
'   apex_json.write(''success'', false);',
'   apex_json.write(''message'', sqlerrm);',
'   apex_json.close_object;',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>57452325902222060
);
end;
/
prompt --application/end_environment
begin
wwv_flow_imp.import_end(p_auto_install_sup_obj => nvl(wwv_flow_application_install.get_auto_install_sup_obj, false)
);
commit;
end;
/
set verify on feedback on define on
prompt  ...done
