prompt --application/pages/page_08888
begin
--   Manifest
--     PAGE: 08888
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
 p_id=>8888
,p_name=>'RMS-HOME-BKP'
,p_alias=>'PNB-HOME-BKP'
,p_step_title=>'PNB-HOME-BKP'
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
''))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'/*ACERTO SOBRE O BANNER*/',
'.carousel-inner {',
'    border-radius: 10px!important;',
'}',
'',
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
,p_page_component_map=>'23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(176407412963713976)
,p_plug_name=>'Carousel'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>50
,p_include_in_reg_disp_sel_yn=>'Y'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'htp.p(''<div class="container">'');',
'  htp.p(''<div id="myCarousel" class="carousel slide" data-ride="carousel">'');',
'    -- Indicators -->',
'    htp.p(''<ol class="carousel-indicators">'');',
'      htp.p(''<li data-target="#myCarousel" data-slide-to="0" class="active"></li>'');',
'      IF :GLOBAL_STA_REDECREDENCIADA = 1 THEN',
'      htp.p(''<li data-target="#myCarousel" data-slide-to="1"></li>'');',
'      END IF;',
'      IF :GLOBAL_STA_IGS_COMBO = 1 THEN',
'      htp.p(''<li data-target="#myCarousel" data-slide-to="2"></li>'');',
'      END IF;',
'      IF :GLOBAL_STA_ASSISTENCIA_NUTRICIONAL = 1 THEN',
'      htp.p(''<li data-target="#myCarousel" data-slide-to="2"></li>'');',
'      END IF;',
'    htp.p(''</ol>'');',
'',
'    -- Wrapper for slides -->',
'    ',
'    htp.p(''<div class="carousel-inner">'');',
'      ',
'      htp.p(''<div class="item active">'');',
'       htp.p(''<picture>'');',
'         htp.p(''<source srcset="https://imagens-portais.s3.amazonaws.com/portal-rms/banner1-mobile-home-rms.png" media="(max-width: 500px)">'');',
'         htp.p(''<source srcset="https://imagens-portais.s3.amazonaws.com/portal-rms/banner1-home-rms.png">'');',
unistr('         htp.p(''<img src="https://imagens-portais.s3.amazonaws.com/portal-rms/banner1-home-rms.png" alt="Beneficios_Para_Voc\00EA" style="width:100%;">'');'),
'       htp.p(''</picture>'');',
'      htp.p(''</div>'');',
'',
'      IF :GLOBAL_STA_REDECREDENCIADA = 1 THEN',
'       htp.p(''<div class="item">'');',
'         htp.p(''<picture>'');',
'         htp.p(''<source srcset="https://imagens-portais.s3.amazonaws.com/portal-rms/banner2-mobile-home-rms.png" media="(max-width: 500px)">'');',
'         htp.p(''<source srcset="https://imagens-portais.s3.amazonaws.com/portal-rms/banner2-home-rms.png">'');',
'         htp.p(''<img src="https://imagens-portais.s3.amazonaws.com/portal-rms/banner2-home-rms.png" alt="Descontos_ate_80" style="width:100%;">'');',
'       htp.p(''</picture>'');',
'      htp.p(''</div>'');',
'      ',
'      END IF;',
'    ',
'      IF :GLOBAL_STA_IGS_COMBO = 1 THEN',
'      htp.p(''<div class="item">'');',
'        htp.p(''<picture>'');',
'         htp.p(''<source srcset="#APP_FILES#banner3-mobile-home-rms.png" media="(max-width: 500px)">'');',
'         htp.p(''<source srcset="#APP_FILES#banner3-home-rms.png">'');',
'         htp.p(''<img src="#APP_FILES#banner3-home-rms.png" alt="PET" style="width:100%;">'');',
'       htp.p(''</picture>'');',
'      htp.p(''</div>'');',
'      END IF;',
'',
'      IF :GLOBAL_STA_ASSISTENCIA_NUTRICIONAL = 1 THEN',
'      htp.p(''<div class="item">'');',
'        htp.p(''<picture>'');',
'         htp.p(''<source srcset="#APP_FILES#banner4-mobile-home-rms.png" media="(max-width: 500px)">'');',
'         htp.p(''<source srcset="#APP_FILES#banner4-home-rms.png">'');',
'         htp.p(''<img src="#APP_FILES#banner4-home-rms.png" alt="PET" style="width:100%;">'');',
'       htp.p(''</picture>'');',
'      htp.p(''</div>'');',
'      END IF;',
'    ',
'    htp.p(''</div> '');',
'',
'    IF :GLOBAL_STA_REDECREDENCIADA = 1 OR :GLOBAL_STA_IGS_COMBO = 1 OR :GLOBAL_STA_ASSISTENCIA_NUTRICIONAL = 1 THEN',
'    -- Left and right controls -->',
'    htp.p(''<a class="left carousel-control" href="#myCarousel" data-slide="prev">'');',
'      htp.p(''<span class="glyphicon glyphicon-chevron-left"></span>'');',
'      htp.p(''<span class="sr-only">Previous</span>'');',
'    htp.p(''</a>'');',
'    htp.p(''<a class="right carousel-control" href="#myCarousel" data-slide="next">'');',
'      htp.p(''<span class="glyphicon glyphicon-chevron-right"></span>'');',
'      htp.p(''<span class="sr-only">Next</span>'');',
'    htp.p(''</a>'');',
'    END IF;',
'  htp.p(''</div>'');',
'htp.p(''</div>'');'))
,p_plug_source_type=>'NATIVE_PLSQL'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(224705298640221917)
,p_plug_name=>unistr('Acesso r\00E1pido')
,p_region_template_options=>'#DEFAULT#:t-Region--stacked:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>80
,p_include_in_reg_disp_sel_yn=>'Y'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT IMAGEM,',
'       TEXTO,',
'       LINK,',
'       CASE APPLICATION_FILE_ID WHEN 51957252876024819 THEN 1 -- ''Dados cadastrais''',
'                                WHEN 51984605781385601 THEN 2 -- ''Agendamento de consultas''',
'                                WHEN 51986850087442785 THEN 3 -- ''Agendamento de exames''',
'								WHEN 51995092994497839 THEN 4 -- ''Desconto em medicamentos''',
'                                WHEN 51999536596544327 THEN 5 -- ''Meus agendamentos''',
'								WHEN 52000386199551611 THEN 6 -- ''Carteirinha''',
'                                WHEN 51992254023455034 THEN 7 -- ''Agendamento de check-up''',
'                                WHEN 51993501233492002 THEN 8 -- ''Telemedicina''',
'								WHEN 36906229153785911 THEN 9 -- ''Combo PET'' ',
unistr('                                WHEN 36906083051785879 THEN 10 -- ''Cesta B\00E1sica'''),
'								WHEN 51999953898547450 THEN 11 -- ''Dependentes''',
'                                WHEN 52000712610553476 THEN 12 -- ''Fale conosco''',
unistr('                                WHEN 51995461560500571 THEN 13 -- ''Meus cart\00F5es'''),
unistr('                                WHEN 51995846695502586 THEN 14 -- ''Hist\00F3rico de pagamentos'''),
'                                WHEN 15 THEN 15 -- Desconto e CashBack',
'                                WHEN 16 THEN 16 -- ',
'                               ',
'                                ',
'       END ORDEM',
'  FROM (',
'',
'SELECT :APP_IMAGES || file_name as IMAGEM,',
'       ',
'       CASE APPLICATION_FILE_ID WHEN 51957252876024819 THEN ''Dados cadastrais''',
'                                WHEN 52000386199551611 THEN ''Carteirinha''',
'                                WHEN 52000712610553476 THEN ''Fale conosco''',
'       END TEXTO,',
'',
'            --''Dados cadastrais''',
'       CASE WHEN APPLICATION_FILE_ID = 51957252876024819 THEN APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                                                                                 P_PAGE        => 1)',
'            --''Carteirinha''',
'            WHEN APPLICATION_FILE_ID = 52000386199551611 THEN APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                                                                                 P_PAGE        => 12,',
'                                                                                 P_CLEAR_CACHE => 12)',
'            --''Fale conosco''',
'            WHEN APPLICATION_FILE_ID = 52000712610553476 THEN APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                                                                                 P_PAGE        => 37,',
'                                                                                 P_CLEAR_CACHE => 37)',
'       END LINK,  ',
'       APPLICATION_FILE_ID',
'  FROM apex_application_static_files',
' WHERE APPLICATION_FILE_ID IN (51957252876024819,52000386199551611,52000712610553476)',
' ',
'UNION ALL',
'',
'SELECT :APP_IMAGES || file_name as IMAGEM,',
'       ',
'       ''Desconto em medicamentos''  TEXTO,',
'       ',
'       APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                          P_PAGE        => 67,',
'                          /*P_ITEMS       => ''P67_TIPO_DE_BUSCA'',',
'                          P_VALUES      => '''',*/',
'                          p_clear_cache => 67)',
'       END,',
'       ',
'       APPLICATION_FILE_ID',
'  FROM apex_application_static_files',
' WHERE :GLOBAL_STA_EPHARMA = 1',
'   AND APPLICATION_FILE_ID = 51995092994497839',
'',
'UNION ALL',
'',
'SELECT :APP_IMAGES || file_name as IMAGEM,',
'       ',
unistr('       CASE APPLICATION_FILE_ID WHEN 51995461560500571 THEN ''Meus cart\00F5es'''),
unistr('                                WHEN 51995846695502586 THEN ''Hist\00F3rico de pagamentos'''),
'       END TEXTO,',
'',
unistr('            --''Meus cart\00F5es'''),
'             -->Plano possui Gateway de pgto?    ',
'       CASE WHEN APPLICATION_FILE_ID = 51995461560500571 THEN APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                                                                                 P_PAGE        => 44)',
unistr('            --''Hist\00F3rico de pagamentos'''),
'             -->Plano possui Gateway de pgto?    ',
'            WHEN APPLICATION_FILE_ID = 51995846695502586 THEN APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                                                                                 P_PAGE        => 46)',
'       END LINK,',
'       ',
'       APPLICATION_FILE_ID',
'  FROM apex_application_static_files',
' WHERE :GLOBAL_GATEWAY_PAGTO = 1',
'   AND APPLICATION_FILE_ID IN (51995461560500571,51995846695502586)',
'   ',
'UNION ALL',
'',
'SELECT :APP_IMAGES || file_name as IMAGEM,',
'       ',
'       CASE APPLICATION_FILE_ID WHEN 51984605781385601 THEN ''Agendamento de consultas''',
'                                WHEN 51986850087442785 THEN ''Agendamento de exames''',
'       END TEXTO,',
'',
'            --''Agendamento de consultas''',
'       CASE WHEN APPLICATION_FILE_ID = 51984605781385601 THEN APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                                                                                 P_PAGE        => 50,',
'                                                                                 P_ITEMS       => ''P50_TIPO,P50_ESPECIALIDADE,P50_CEP,P50_IBGE,P50_ESTADO,P50_CIDADE,P50_TIPOBUSCA,P50_MOBILE,P50_LONGITUDE,P50_LATITUDE,P50_RETORNO_QUERY,P50_TIPO_CATEGO'
||'RIA'',',
'                                                                                 P_VALUES      => ''1'')',
'            --''Agendamento de exames''',
'            WHEN APPLICATION_FILE_ID = 51986850087442785 THEN APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                                                                                 P_PAGE        => 50,',
'                                                                                 P_ITEMS       => ''P50_TIPO,P50_ESPECIALIDADE,P50_CEP,P50_IBGE,P50_ESTADO,P50_CIDADE,P50_TIPOBUSCA,P50_MOBILE,P50_LONGITUDE,P50_LATITUDE,P50_RETORNO_QUERY,P50_TIPO_CATEGO'
||'RIA'',',
'                                                                                 P_VALUES      => ''2'')',
'       END LINK,',
'       ',
'       APPLICATION_FILE_ID',
'  FROM apex_application_static_files',
' WHERE :GLOBAL_STA_REDECREDENCIADA = 1',
'   AND APPLICATION_FILE_ID IN (51984605781385601,51986850087442785)',
'',
'UNION ALL',
'',
'SELECT :APP_IMAGES || file_name as IMAGEM,',
'       ',
'       ''Telemedicina''              TEXTO,',
'',
'       APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                          P_PAGE        => 15,',
'                          P_ITEMS       => ''P15_LISTAR_FATURAS'',',
'                          P_VALUES      => '''') LINK,',
'                          ',
'       APPLICATION_FILE_ID',
'  FROM apex_application_static_files',
' WHERE :GLOBAL_STA_TELEMEDICINA = 1',
'   AND APPLICATION_FILE_ID = 51993501233492002',
'   ',
'UNION ALL',
'',
'SELECT :APP_IMAGES || file_name as IMAGEM,',
'       ',
'       ''Dependentes'' TEXTO,',
'',
'       APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                          P_PAGE        => 7) LINK,',
'                          ',
'       APPLICATION_FILE_ID',
'  FROM apex_application_static_files',
' WHERE :GLOBAL_STA_DEPENDENTE = 1',
'   AND :GLOBAL_ID_BENEFICIARIO_TIPO = 1',
'   AND APPLICATION_FILE_ID = 51999953898547450',
'   ',
'UNION ALL',
'',
'SELECT :APP_IMAGES || file_name as IMAGEM,',
'       ',
'       ''Meus agendamentos''         TEXTO,',
'',
'       APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                          P_PAGE        => 3,',
'                          P_ITEMS       => ''P3_NUM_PROTOCOLO'',',
'                          P_VALUES      => '''') LINK,',
'                          ',
'       APPLICATION_FILE_ID',
'  FROM apex_application_static_files',
' WHERE :GLOBAL_STA_AGENDAMENTO = 1',
'   AND APPLICATION_FILE_ID = 51999536596544327',
'',
'UNION ALL',
'',
'SELECT :APP_IMAGES || file_name as IMAGEM,',
'       ',
'       ''Agendamento de check-up''   TEXTO,',
'',
'       APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                          P_PAGE        => 60) LINK,',
'                          ',
'       APPLICATION_FILE_ID',
'  FROM apex_application_static_files',
' WHERE :GLOBAL_STA_CHECKUP = 1',
'   AND APPLICATION_FILE_ID = 51992254023455034',
'',
'UNION ALL',
'SELECT :APP_IMAGES || file_name as IMAGEM,',
'       ',
unistr('       ''Cesta B\00E1sica''        TEXTO,'),
'',
'       APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                          P_PAGE        => 79) LINK,',
'                          ',
'       APPLICATION_FILE_ID',
'  FROM apex_application_static_files',
' WHERE :GLOBAL_STA_IGS_CESTA = 1',
'   AND APPLICATION_FILE_ID   = 36906083051785879   ',
'UNION ALL',
'SELECT :APP_IMAGES || file_name as IMAGEM,',
'       ',
unistr('       ''Assist\00EAncia PET''        TEXTO,'),
'',
'       APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                          P_PAGE        => 78) LINK,',
'                          ',
'       APPLICATION_FILE_ID',
'  FROM apex_application_static_files',
' WHERE :GLOBAL_STA_IGS_COMBO = 1',
'   AND APPLICATION_FILE_ID   = 36906229153785911',
'/*UNION ALL',
'',
'SELECT :APP_IMAGES || file_name as IMAGEM,',
'       ',
'       ''Descontos e CashBack''      TEXTO,',
'',
'       --''javascript:apex.navigation.openInNewWindow(''''''|| APEX_UTIL.PREPARE_URL(''https://redetotalbeneficios.convenia.com.br/entrar?redirectTo=%2F'') ||'''''');'' LINK,',
'',
'       APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                          P_PAGE        => 9995,',
'                          p_request     =>''ACESSO'') LINK,',
'                          ',
'       APPLICATION_FILE_ID',
'  FROM apex_application_static_files',
' WHERE :GLOBAL_STA_DESCONTO_CASHBACK = 1',
'   AND APPLICATION_FILE_ID           = 13688809493763158 */',
'UNION ALL',
'  SELECT ''https://imagens-portais.s3.amazonaws.com/portal-rms/icon-desconto-cashback.svg'' IMAGEM,',
'         ''Descontos e CashBack'' TEXTO,',
'          APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                          P_PAGE        => 9995,',
'                          p_request     =>''ACESSO'')  LINK,',
'         15 APPLICATION_FILE_ID',
'  FROM DUAL',
' WHERE :GLOBAL_STA_DESCONTO_CASHBACK = 1',
'',
' UNION ALL',
'  SELECT ''#APP_FILES#icon-assist-nutri.svg'' IMAGEM,',
unistr('         ''Assist\00EAncia Nutricional'' TEXTO,'),
'          APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                          P_PAGE        => 81)  LINK,',
'         16 APPLICATION_FILE_ID',
'  FROM DUAL',
'    WHERE :GLOBAL_STA_ASSISTENCIA_NUTRICIONAL = 1',
'  )',
'ORDER BY 4',
'',
''))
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
 p_id=>wwv_flow_imp.id(139485525892290037)
,p_region_id=>wwv_flow_imp.id(224705298640221917)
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
 p_id=>wwv_flow_imp.id(139485948493290040)
,p_card_id=>wwv_flow_imp.id(139485525892290037)
,p_action_type=>'FULL_CARD'
,p_display_sequence=>10
,p_link_target_type=>'REDIRECT_URL'
,p_link_target=>'&LINK.'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(250195041993858806)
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
 p_id=>wwv_flow_imp.id(312683659143789124)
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
 p_id=>wwv_flow_imp.id(139493702955290055)
,p_branch_name=>'BTN_Teleconsulta'
,p_branch_action=>'f?p=&APP_ID.:15:&SESSION.::&DEBUG.:15::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_branch_condition_type=>'REQUEST_IN_CONDITION'
,p_branch_condition=>'Teleconsulta'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(139493309027290055)
,p_branch_name=>'BTN_WHATS'
,p_branch_action=>'javascript:BtnWhats();'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>20
,p_branch_condition_type=>'REQUEST_IN_CONDITION'
,p_branch_condition=>'HomeWhats'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(139487502283290044)
,p_name=>'P8888_MOBILE'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(312683659143789124)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(139487849125290047)
,p_name=>'8888_P0_ACEITE_TERMO'
,p_item_sequence=>130
,p_item_plug_id=>wwv_flow_imp.id(448419884746949256)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(139489098544290049)
,p_name=>'AD_CHECKMOBILE'
,p_event_sequence=>5
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
,p_display_when_type=>'NEVER'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(139489535057290051)
,p_event_id=>wwv_flow_imp.id(139489098544290049)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'checkMobile();'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(139489835751290052)
,p_name=>'AD_ESCONDE_BANNER'
,p_event_sequence=>10
,p_condition_element=>'P8888_MOBILE'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'0'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
,p_display_when_type=>'NEVER'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(139491388803290053)
,p_event_id=>wwv_flow_imp.id(139489835751290052)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(250195041993858806)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(139490846095290053)
,p_event_id=>wwv_flow_imp.id(139489835751290052)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(250195041993858806)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(139491843923290054)
,p_event_id=>wwv_flow_imp.id(139489835751290052)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(312683659143789124)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(139490386489290053)
,p_event_id=>wwv_flow_imp.id(139489835751290052)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(312683659143789124)
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(139492317999290054)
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
 p_id=>wwv_flow_imp.id(139492803496290054)
,p_event_id=>wwv_flow_imp.id(139492317999290054)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attribute_01=>'openModalLgpd();'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(139488240099290048)
,p_process_sequence=>10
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
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>20355806896247865
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(139488685480290048)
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
,p_internal_uid=>20356252277247865
);
wwv_flow_imp.component_end;
end;
/
