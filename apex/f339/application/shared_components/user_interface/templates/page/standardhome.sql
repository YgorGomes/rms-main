prompt --application/shared_components/user_interface/templates/page/standardhome
begin
--   Manifest
--     TEMPLATE: STANDARDHOME
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.11'
,p_default_workspace_id=>14422258495952708
,p_default_application_id=>339
,p_default_id_offset=>119132433203042183
,p_default_owner=>'RMSOWN'
);
wwv_flow_imp_shared.create_template(
 p_id=>wwv_flow_imp.id(403879592100264662)
,p_theme_id=>42
,p_name=>'StandardHome'
,p_internal_name=>'STANDARDHOME'
,p_is_popup=>false
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'var lojaApple  = "&GLOBAL_LOJA_APPLE."; ',
'var lojaGoogle = "&GLOBAL_LOJA_GOOGLE."; ',
'var facebook   = "&GLOBAL_FACEBOOK.";',
'var instagram  = "&GLOBAL_INSTAGRAM.";',
'var linkedin   = "&GLOBAL_LINKEDIN.";',
'',
'document.getElementById(''semAplicativo'').style.display = "none";',
'',
'if (lojaApple == 0) { ',
'  document.getElementById(''apple'').style.display = "none";  ',
'} ',
'',
'if (lojaGoogle == 0) { ',
'  document.getElementById(''google'').style.display = "none";  ',
'} ',
'',
'if (lojaApple == 0 && lojaGoogle == 0) { ',
'  document.getElementById(''aplicativo'').style.display = "none";  ',
'  document.getElementById(''semAplicativo'').style.display = "flex";',
'} ',
'',
'if (facebook == 0) { ',
'  document.getElementById(''facebook'').style.display = "none";  ',
'} ',
'',
'if (instagram == 0) { ',
'  document.getElementById(''instagram'').style.display = "none";  ',
'} ',
'',
'if (linkedin == 0) { ',
'  document.getElementById(''linkedin'').style.display = "none";  ',
'} ',
'',
'if (linkedin == 0 && instagram == 0 && facebook == 0) { ',
'  document.getElementById(''redesSociais'').style.display = "none";  ',
'} '))
,p_javascript_code_onload=>'apex.theme42.initializePage.noSideCol();'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'/*Icones Nav*/',
'.iconUserNavBar {',
'    background-image: url(#APP_IMAGES#iconUserNavBar.svg);',
'    width: 50px!important;',
'    height: 50px!important;',
'    background-size: 50px 50px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'.IconHome {',
'    background-image: url(#APP_IMAGES#home.svg);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'.IconTeleconsulta {',
'    background-image: url(#APP_IMAGES#orientacao.svg);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'.IconConsultas {',
'    background-image: url(#APP_IMAGES#medicosclinicas.svg);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'.IconExames {',
'    background-image: url(#APP_IMAGES#exames.svg);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'.IconAgendamentos {',
'    background-image: url(#APP_IMAGES#agendamentos.svg);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'.IconNotificacoes {',
'    background-image: url(#APP_IMAGES#notificacoes.svg);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'.IconCarteirinha {',
'    background-image: url(#APP_IMAGES#carteirinha.svg);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'.IconPerfil {',
'    background-image: url(#APP_IMAGES#meuperfil.svg);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'.IconDependentes {',
'    background-image: url(#APP_IMAGES#dependentes.svg);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'.IconAjuda {',
'    background-image: url(#APP_IMAGES#ajuda.svg);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'.IconMedicamentosFarmacias {',
'    background-image: url(#APP_IMAGES#medicamentos.svg);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'.IconfaleConosco {',
'    background-image: url(#APP_IMAGES#faleconosco.svg);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'.IconPromocoes {',
'    background-image: url(#APP_IMAGES#promocoes.svg);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'.IconCartoes {',
'    background-image: url(#APP_IMAGES#cartoes.svg);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'.IconHistoricoPagto {',
'    background-image: url(#APP_IMAGES#historicopagto.svg);',
'    width: 27px!important;',
'    height: 27px!important;',
'    background-size: 25px 25px;',
'    background-repeat: no-repeat;',
'    background-position: center;',
'}',
'',
'',
''))
,p_header_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<!DOCTYPE html>',
'<html class="no-js #RTL_CLASS# page-&APP_PAGE_ID. app-&APP_ALIAS." lang="&BROWSER_LANGUAGE." #TEXT_DIRECTION#>',
'<head>',
'  <meta http-equiv="x-ua-compatible" content="IE=edge" />',
'  <meta charset="utf-8">',
'  <title>#TITLE#</title>',
'  #APEX_CSS#',
'  #THEME_CSS#',
'  #TEMPLATE_CSS#',
'  #THEME_STYLE_CSS#',
'  #APPLICATION_CSS#',
'  #PAGE_CSS#',
'  ',
'',
'  #FAVICONS#',
'  #HEAD#',
'  <meta name="viewport" content="width=device-width, initial-scale=1.0" />',
'</head>',
'<body class="t-PageBody t-PageBody--hideLeft t-PageBody--hideActions no-anim #PAGE_CSS_CLASSES#" #TEXT_DIRECTION# #ONLOAD# id="t_PageBody">',
'<a href="#main" id="t_Body_skipToContent">&APP_TEXT$UI_PAGE_SKIP_TO_CONTENT.</a>',
'#FORM_OPEN#',
'<header class="t-Header" id="t_Header" role="banner">',
'  #REGION_POSITION_07#',
'  <div class="t-Header-branding">',
'    <div class="t-Header-controls">',
'      <!-- <button class="t-Button t-Button--icon t-Button--header t-Button--headerTree" aria-label="#EXPAND_COLLAPSE_NAV_LABEL#" title="#EXPAND_COLLAPSE_NAV_LABEL#" id="t_Button_navControl" type="button"><span class="t-Header-controlsIcon" aria-hidd'
||'en="true"></span></button>  -->',
'    </div>',
'    <div class="t-Header-logo">',
'      <a href="#HOME_LINK#" class="t-Header-logo-link">#LOGO#</a>',
'    </div>',
'',
'    <div class="t-Header-Texto">',
unistr('     <div class="t-Header-Portal"> Portal do usu\00E1rio </div>'),
unistr('     <div class="t-Header-nomePagina"> P\00E1gina Inicial </div>'),
'    </div>',
'',
'    <div class="t-Header-navBar">#NAVIGATION_BAR#</div>',
'  </div>',
'  <div class="t-Header-nav">#TOP_GLOBAL_NAVIGATION_LIST##REGION_POSITION_06#</div>',
'</header>',
''))
,p_box=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Body">',
'  #SIDE_GLOBAL_NAVIGATION_LIST#',
'  <div class="t-Body-main">',
'    <div class="t-Body-title" id="t_Body_title">#REGION_POSITION_01#</div>',
'    <div class="t-Body-content" id="t_Body_content">',
'      <main id="main" class="t-Body-mainContent">',
'        #SUCCESS_MESSAGE##NOTIFICATION_MESSAGE##GLOBAL_NOTIFICATION#',
'        <div class="t-Body-fullContent">#REGION_POSITION_08#</div>',
'        <div class="t-Body-contentInner">#BODY#</div>',
'      </main>',
'',
'<footer class="t-Footer" role="contentinfo">',
'    <!--div class="container"-->',
'     <div class="t-Footer-body">',
'      <div class="t-Footer-content"></div>',
'',
'      <div class="InfoFooter" style="    display: flex; flex-wrap: wrap;">          ',
'     ',
'        <div class="TitleBoxFooter" style="font-size: 22px;"> Fale Conosco ',
'          <div class="BodyBoxFooter" style="font-size: 16px; margin-top: 10px;">',
'            <a href="tel:&GLOBAL_TELEFONE_CENTRAL." style="color: #ffffff;"> <img class="SACFOOTER" src="#APP_IMAGES#Vector.svg" alt="SAC" style="width: 20px; margin-top: -4px;">   SAC - &GLOBAL_TELEFONE_CENTRAL. </a>',
'          </div>        ',
'          <div class="BodyBoxFooter" style="font-size: 16px; margin-top: 10px;">',
unistr('           <a href="https://wa.me/55&GLOBAL_TELEFONE_WHATSAPP.?text=Ol\00E1, meu nome \00E9 &GLOBAL_NOME_USUARIO. possuo o plano &GLOBAL_NOME_PLANO. e tenho algumas d\00FAvidas." target="_blank" style="color: #ffffff;"><img class="imgWhatsFooter" src="#APP_IMAGE')
||'S#WhatsFooter.svg" alt="Whats" style="width: 20px; margin-top: -4px;"> Whatsapp - &GLOBAL_TELEFONE_WHATSAPP. </a>',
'          </div>',
'          <div class="BodyBoxFooter" style="font-size: 16px; margin-top: 10px;">',
'           <img class="imgEmailFooter" src="#APP_IMAGES#emailFooter.svg" alt="Email" style="width: 20px; margin-top: -4px;"> <a href="mailto:contato@redemaisaude.com.br" target="_blank" style="color: #ffffff;" >contato@redemaisaude.com.br </a>',
'          </div>',
'        </div>',
'',
'        <div class="TitleBoxFooter" style="font-size: 22px;" id="aplicativo"> Baixe nosso aplicativo',
'         <div class="SubTitleBoxFooter">',
'          <div class="BodyBoxFooterCenter" id="apple">',
'           <a href="&GLOBAL_LOJA_APPLE."><img class="imgAppleFooter" src="#APP_IMAGES#appleStore.svg" alt="AppeFooter" style="width: 100%"></a>',
'          </div>',
'          <div class="BodyBoxFooterCenter" id="google">',
'           <a href="&GLOBAL_LOJA_GOOGLE."><img class="imgGoogleFooter" src="#APP_IMAGES#googlePlay.svg" alt="GoogleFooter" style="width: 100%;     margin-top: -8px;"></a>',
'          </div>',
'         </div>',
'        </div>',
'',
'        <div class="TitleBoxFooter" style="font-size: 22px;" id="semAplicativo">',
'        </div>    ',
'',
'        <div class="TitleBoxFooter" style="font-size: 22px;" id="redesSociais"> Redes sociais ',
'         <div class="SubTitleBoxFooter">',
'          <div class="BodyBoxFooterCenter" id="instagram">',
'           <a href="&GLOBAL_INSTAGRAM."; target="_blank"> <img class="imgInstagramFooter" src="#APP_IMAGES#insta.svg" alt="InstaFooter" style="width: 100%"> </a>',
'          </div>',
'          <div class="BodyBoxFooterCenter" id="facebook">',
'           <a href="&GLOBAL_FACEBOOK."; target="_blank"> <img class="imgFacebookFooter" src="#APP_IMAGES#face.svg" alt="FaceFooter" style="width: 100%;"> </a>',
'          </div>',
'          <div class="BodyBoxFooterCenter" id="linkedin">',
'           <a href="https://linkedin.com/company/rede-mais-saude/"; target="_blank"> <img class="imgLinkedinFooter" src="#APP_IMAGES#linkedin.svg" alt="LinkedinFooter" style="width: 100%;"> </a>',
'          </div>',
'         </div>',
'        </div>',
'      </div>',
'     </div>',
'    <!--/div-->',
'',
'       <div class="t-Footer-top">',
unistr('        <a href="#top" class="t-Footer-topButton" id="t_Footer_topButton" title="In\00EDcio da p\00E1gina"><span class="a-Icon icon-up-chevron"></span></a>'),
'       </div>',
'',
'</footer>',
'',
'      <div class="InfoFooter" style="background-color: #CE1D1D;color: #ffffff; display: flex;     flex-wrap: wrap;"> ',
unistr('        <div class="TitleBoxFooter" style="font-size: 13px; margin-top: 20px; margin-bottom: 20px;"> Rede Mais Sa\00FAde \00A9 2024 - RapidSSL site seal</div>'),
'        <div class="TitleBoxFooter">',
'        </div>',
'        <div class="TitleBoxFooter">',
'            <div class="BodyBoxFooter" style="font-size: 16px; margin-top: 10px;">',
'                <a href="javascript:apex.navigation.dialog(''f?p=&APP_ID.:110:&APP_SESSION.::::::'',{title:'''',height:''600'',width:''1000'',modal:true,resizable:true,dialog:null});" class="TitleBoxFooter" style="font-size: 13px; margin-top: 20px; margin-le'
||'ft: -30px; margin-bottom: 20px; text-decoration: underline; color: #ffffff;"> Precisa de ajuda? </a>',
'            </div>',
'            <div class="BodyBoxFooter" style="font-size: 16px; margin-top: 10px;">',
unistr('                <a href="javascript:apex.navigation.dialog(''f?p=&APP_ID.:96:&APP_SESSION.::::::'',{title:''Condi\00E7\00F5es Gerais'',height:''830'',width:''1200'',modal:true,resizable:true,dialog:null});" class="TitleBoxFooter" style="font-size: 13px; margin-top: ')
||unistr('20px; margin-left: -30px; margin-bottom: 20px; text-decoration: underline; color: #ffffff;"> Condi\00E7\00F5es Gerais </a>'),
'            </div>',
'        </div>',
'      </div>',
'',
'',
'      <!--footer class="t-Footer" role="contentinfo">',
'        <div class="t-Footer-body">',
'          <div class="t-Footer-content">#REGION_POSITION_05#</div>',
'          <div class="t-Footer-apex">',
'            <div class="t-Footer-version">#APP_VERSION#</div>',
'            <div class="t-Footer-customize">#CUSTOMIZE#</div>',
'            #BUILT_WITH_LOVE_USING_APEX#',
'          </div>',
'        </div>',
'        <div class="t-Footer-top">',
'          <a href="#top" class="t-Footer-topButton" id="t_Footer_topButton"><span class="a-Icon icon-up-chevron"></span></a>',
'        </div>',
'      </footer-->',
'',
'    </div>',
'  </div>',
'</div>',
'<div class="t-Body-inlineDialogs">#REGION_POSITION_04#</div>'))
,p_footer_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#FORM_CLOSE#',
'#DEVELOPER_TOOLBAR#',
'#APEX_JAVASCRIPT#',
'#GENERATED_CSS#',
'#THEME_JAVASCRIPT#',
'#TEMPLATE_JAVASCRIPT#',
'#APPLICATION_JAVASCRIPT#',
'#PAGE_JAVASCRIPT#  ',
'#GENERATED_JAVASCRIPT#',
'</body>',
'</html>',
''))
,p_success_message=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="swal2-container swal2-center swal2-backdrop-show" style="overflow-y: auto;" id="t_Alert_Success"><div aria-labelledby="swal2-title" aria-describedby="swal2-content" class="swal2-popup swal2-modal swal2-icon-success swal2-show" tabindex="-'
||'1" role="dialog" aria-live="assertive" aria-modal="true" style="display: flex;"><div class="swal2-header"><ul class="swal2-progress-steps" style="display: none;"></ul><div class="swal2-icon swal2-error" style="display: none;"></div><div class="swal2-'
||'icon swal2-question" style="display: none;"></div><div class="swal2-icon swal2-warning" style="display: none;"></div><div class="swal2-icon swal2-info" style="display: none;"></div><div class="swal2-icon swal2-success swal2-icon-show" style="display:'
||' flex;"><div class="swal2-success-circular-line-left" style="background-color: rgb(255, 255, 255);"></div>',
'      <span class="swal2-success-line-tip"></span> <span class="swal2-success-line-long"></span>',
'      <div class="swal2-success-ring"></div> <div class="swal2-success-fix" style="background-color: rgb(255, 255, 255);"></div>',
'      <div class="swal2-success-circular-line-right" style="background-color: rgb(255, 255, 255);"></div>',
unistr('    </div><img class="swal2-image" style="display: none;"><h2 class="swal2-title" id="swal2-title" style="display: flex;">#SUCCESS_MESSAGE#</h2><button type="button" class="swal2-close" aria-label="Close this dialog" style="display: none;">\00D7</button>')
||'</div><div class="swal2-content"><div id="swal2-content" class="swal2-html-container" style="display: none;"></div><input class="swal2-input" style="display: none;"><input type="file" class="swal2-file" style="display: none;"><div class="swal2-range"'
||' style="display: none;"><input type="range"><output></output></div><select class="swal2-select" style="display: none;"></select><div class="swal2-radio" style="display: none;"></div><label for="swal2-checkbox" class="swal2-checkbox" style="display: n'
||'one;"><input type="checkbox"><span class="swal2-label"></span></label><textarea class="swal2-textarea" style="display: none;"></textarea><div class="swal2-validation-message" id="swal2-validation-message"></div></div><div class="swal2-actions" style='
||'"display: none;"><button type="button" class="swal2-confirm swal2-styled" aria-label="" style="display: none; border-left-color: rgb(48, 133, 214); border-right-color: rgb(48, 133, 214);">OK</button><button type="button" class="swal2-cancel swal2-sty'
||'led" aria-label="" style="display: none;">Cancel</button></div><div class="swal2-footer" style="display: none;"></div><div class="swal2-timer-progress-bar-container"><div class="swal2-timer-progress-bar" style="display: none;"></div></div></div></div'
||'>'))
,p_notification_message=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Body-alert">',
'  <div class="t-Alert t-Alert--defaultIcons t-Alert--warning t-Alert--horizontal t-Alert--page t-Alert--colorBG" id="t_Alert_Notification" role="alert">',
'    <div class="t-Alert-wrap">',
'      <div class="t-Alert-icon">',
'        <span class="t-Icon"></span>',
'      </div>',
'      <div class="t-Alert-content">',
'        <div class="t-Alert-body">#MESSAGE#</div>',
'      </div>',
'      <div class="t-Alert-buttons">',
'        <button class="t-Button t-Button--noUI t-Button--icon t-Button--closeAlert" type="button" title="#CLOSE_NOTIFICATION#"><span class="t-Icon icon-close"></span></button>',
'      </div>',
'    </div>',
'  </div>',
'</div>'))
,p_navigation_bar=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<ul class="t-NavigationBar t-NavigationBar--classic" data-mode="classic">',
'  <li class="t-NavigationBar-item">',
'    <span class="t-Button t-Button--icon t-Button--noUI t-Button--header t-Button--navBar t-Button--headerUser">',
'      <span class="t-Icon a-Icon icon-user"></span>',
'      <span class="t-Button-label">&GLOBAL_NOME_USUARIO.</span>',
'    </span>',
'  </li>#BAR_BODY#',
'</ul>'))
,p_navbar_entry=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-NavigationBar-item">',
'  <a href="#LINK#">',
'    <span class="t-Button-label">#TEXT#</span>',
'    <span class="t-Icon #IMAGE#"></span>    ',
'  </a>',
'</li>'))
,p_region_table_cattributes=>' summary="" cellpadding="0" border="0" cellspacing="0" width="100%"'
,p_breadcrumb_def_reg_pos=>'REGION_POSITION_01'
,p_theme_class_id=>1
,p_error_page_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Alert t-Alert--danger t-Alert--wizard t-Alert--defaultIcons">',
'  <div class="t-Alert-wrap">',
'    <div class="t-Alert-icon">',
'      <span class="t-Icon"></span>',
'    </div>',
'    <div class="t-Alert-content">',
'      <div class="t-Alert-body">',
'        <h3>#MESSAGE#</h3>',
'        <p>#ADDITIONAL_INFO#</p>',
'        <div class="t-Alert-inset">#TECHNICAL_INFO#</div>',
'      </div>',
'    </div>',
'    <div class="t-Alert-buttons">',
'      <button onclick="#BACK_LINK#" class="t-Button t-Button--hot w50p t-Button--large" type="button">#OK#</button>',
'    </div>',
'  </div>',
'</div>'))
,p_grid_type=>'FIXED'
,p_grid_max_columns=>12
,p_grid_always_use_max_columns=>true
,p_grid_has_column_span=>true
,p_grid_always_emit=>true
,p_grid_emit_empty_leading_cols=>true
,p_grid_emit_empty_trail_cols=>false
,p_grid_default_label_col_span=>2
,p_grid_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="container">',
'#ROWS#',
'</div>'))
,p_grid_row_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="row">',
'#COLUMNS#',
'</div>'))
,p_grid_column_template=>'<div class="col col-#COLUMN_SPAN_NUMBER# #CSS_CLASSES#" #ATTRIBUTES#>#CONTENT#</div>'
,p_grid_first_column_attributes=>'alpha'
,p_grid_last_column_attributes=>'omega'
,p_dialog_js_init_code=>'apex.navigation.dialog(#PAGE_URL#,{title:#TITLE#,height:#DIALOG_HEIGHT#,width:#DIALOG_WIDTH#,maxWidth:#DIALOG_MAX_WIDTH#,modal:#IS_MODAL#,dialog:#DIALOG#,#DIALOG_ATTRIBUTES#},#DIALOG_CSS_CLASSES#,#TRIGGERING_ELEMENT#);'
,p_dialog_js_close_code=>'apex.navigation.dialog.close(#IS_MODAL#,#TARGET#);'
,p_dialog_js_cancel_code=>'apex.navigation.dialog.cancel(#IS_MODAL#);'
,p_dialog_browser_frame=>'MODAL'
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(403879974484264679)
,p_page_template_id=>wwv_flow_imp.id(403879592100264662)
,p_name=>'Content Body'
,p_placeholder=>'BODY'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>12
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(403880505652264679)
,p_page_template_id=>wwv_flow_imp.id(403879592100264662)
,p_name=>'Breadcrumb Bar'
,p_placeholder=>'REGION_POSITION_01'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(403880984733264680)
,p_page_template_id=>wwv_flow_imp.id(403879592100264662)
,p_name=>'Inline Dialogs'
,p_placeholder=>'REGION_POSITION_04'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>12
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(403881510427264680)
,p_page_template_id=>wwv_flow_imp.id(403879592100264662)
,p_name=>'Footer'
,p_placeholder=>'REGION_POSITION_05'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>12
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(403881957593264680)
,p_page_template_id=>wwv_flow_imp.id(403879592100264662)
,p_name=>'Page Navigation'
,p_placeholder=>'REGION_POSITION_06'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(403882475058264680)
,p_page_template_id=>wwv_flow_imp.id(403879592100264662)
,p_name=>'Page Header'
,p_placeholder=>'REGION_POSITION_07'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(403883033637264681)
,p_page_template_id=>wwv_flow_imp.id(403879592100264662)
,p_name=>'Before Content Body'
,p_placeholder=>'REGION_POSITION_08'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>12
);
wwv_flow_imp.component_end;
end;
/
