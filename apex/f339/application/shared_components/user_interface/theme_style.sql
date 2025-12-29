prompt --application/shared_components/user_interface/theme_style
begin
--   Manifest
--     THEME STYLE: 339
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.11'
,p_default_workspace_id=>14422258495952708
,p_default_application_id=>339
,p_default_id_offset=>119132433203042183
,p_default_owner=>'RMSOWN'
);
wwv_flow_imp_shared.create_theme_style(
 p_id=>wwv_flow_imp.id(181774948904782519)
,p_theme_id=>42
,p_name=>'Portal BMG (copy_1)'
,p_is_public=>true
,p_is_accessible=>true
,p_theme_roller_input_file_urls=>'#THEME_IMAGES#less/theme/Vita.less'
,p_theme_roller_config=>'{"classes":[],"vars":{"@g_Accent-BG":"rgba(220, 0, 0, 1)","@l_Button-Hot-Text":"rgba(255, 255, 255, 1)","@g_Button-BG":"rgba(220, 0, 0, 1)","@l_Button-Primary-BG":"rgba(29, 60, 133, 1)","@g_Button-Text":"rgba(240, 240, 240, 1)","@l_Button-Primary-Tex'
||'t":"rgba(255, 255, 255, 1)","@g_NavBarMenu-Active-FG":"rgba(0, 0, 0, 1)","@g_NavBarMenu-FG":"rgba(0, 0, 0, 1)","@g_Nav-Badge-FG":"rgba(255, 255, 255, 1)","@g_Nav-Accent-FG":"rgba(255, 255, 255, 1)","@g_Nav-Active-BG":"rgba(255, 255, 255, 1)","@g_Nav-'
||'BG":"rgba(255, 255, 255, 1)","@g_Focus":"rgba(220, 0, 0, 1)","@g_Link-Base":"rgba(0, 0, 0, 1)","@g_NavBarMenu-Active-BG":"rgba(191, 191, 191, 0.27)","@l_Button-Danger-BG":"rgba(220, 0, 0, 1)","@g_Region-Header-BG":"rgba(246, 248, 250, 1)","@g_Region-'
||'BG":"rgba(255, 255, 255, 1)","@g_Region-Header-FG":"rgba(206, 29, 29, 1)","@g_Region-FG":"rgba(33, 33, 33, 1)","@g_Container-BorderRadius":"8px","@g_Button-BorderRadius":"8px","@g_Accent-OG":"rgba(255, 255, 255, 1)","@g_Body-Title-FG":"rgba(255, 255,'
||' 255, 1)","@g_Nav-FG":"rgba(255, 255, 255, 1)","@g_Nav-Icon-Active":"rgba(255, 255, 255, 1)","@g_Nav-Active-FG":"rgba(255, 255, 255, 1)","@g_Nav-Icon":"rgba(255, 255, 255, 1)","@g_Body-Text":"rgba(255, 255, 255, 1)","@g_Actions-Col-Text":"rgba(255, 2'
||'55, 255, 1)","@g_Form-Item-FG":"rgba(32, 32, 32, 1)"},"customCSS":"/*HEADER Texto ao lado do logo*/\n.t-Header-logo-link .apex-logo-img+.apex-logo-text {\n    margin-left: 30px;\n    font-size: 30px;\n    color: #CE1D1D;\n    font-weight: 700;\n}\n\n'
||'/*HEADER - LINK IMAGEM/TEXTO */\n.t-Header-logo-link {\n    padding: 75px 15px 75px 45px;\n    color: #212121;\n    transition: 2s;\n}\n\n.t-Header-logo-link:hover {\n    padding: 75px 15px 75px 45px;\n    color: #212121;\n    transform: scale(1.02);'
||'\n}\n\n/*HEADER - Tamanho do Logo*/\n.t-Header-logo-link img {\n    max-width: 212px;\n    max-height: inherit;\n    margin-bottom: 15px;\n    padding: 25px;\n    margin-top: 15px;\n}\n\n/*HEADER - Background do header*/\n.t-Header-branding {\n    he'
||unistr('ight: 100px;\005Cn    border-bottom: 5px solid #A80F0F;\005Cn    background-color: #FFFFFF;\005Cn}\005Cn\005Cn/* HEADER - Retira espa\00E7amento entre o Logo e o Texto */\005Cn.t-Header-logo {\005Cn    flex-grow: inherit;\005Cn}\005Cn\005Cn/* HEADER - Texto Portal do Benefici\00E1rio */\005Cn.t-Header')
||unistr('-Portal {\005Cn    font-size: 2.7rem;\005Cn    font-weight: 700;\005Cn    color: #CE1D1D;\005Cn    line-height: 2.5rem;\005Cn}\005Cn\005Cn/*HEADER - Texto Nome da P\00E1gina*/\005Cn.t-Header-nomePagina{\005Cn    color: #212121;\005Cn    font-size: 2rem;\005Cn    margin-top: 10px;    \005Cn}\005Cn\005Cn/*HEADE')
||unistr('R - Espa\00E7amento entre o Texto e o NavBar*/\005Cn.t-Header-Texto{\005Cn    flex-grow: 1;\005Cn}\005Cn\005Cn/*HEADER - NavBar espa\00E7amento a direita*/\005Cn.t-Header-branding .t-Button {\005Cn    /* background-color: transparent; */\005Cn    margin-right: 70px;\005Cn    color: #9E9E9E!imp')
||'ortant;\n    font-size: 30px!important;\n    font-weight: 600!important;\n    padding: 20px!important;\n    background-color: transparent;\n}\n\n/*HEADER - NavBar ativo*/\n.t-Button.t-Button--header:active, .t-Button.t-Button--header:focus:active {\n'
||'    font-size: 30px!important;\n    font-weight: 600!important;\n    padding: 20px!important;\n    background-color: transparent;\n}\n\n/*HEADER - NavBar active*/\n.t-Header-navBar .t-Button--header.is-active {\n    background-color: #FAFAFA;\n}\n\n/'
||'*HEADER - NavBar hover*/\n.t-Button.t-Button--header:hover {\n    background-color: transparent;\n}\n\n/*HEADER - NarBar hover*/\n.t-Form-fieldContainer--radioButtonGroup .apex-item-group--rc input + label:hover, .apex-button-group input + label:hove'
||'r, .t-Button:not(.t-Button--simple):hover, .ui-button:hover, .a-Button:hover, .a-Button.a-Button--popupLOV:hover, .a-IG-button.a-IG-button--controls:hover {\n    box-shadow: 0 0 0 0px #b01a1a inset !important;\n}\n\n.t-Button.t-Button--header:focus:b'
||'efore, .t-Button.t-Button--header:active:focus:before {\n    box-shadow: 0 0 0 0px #bdbdbd inset !important;\n}\n\n.t-Button:focus:before, .a-Button:focus:before, .ui-button:focus:before, .t-Button.is-active:focus:before, .a-Button.is-active:focus:be'
||'fore, .ui-button.is-active:focus:before {\n    box-shadow: 0 0 0 1px #bdbdbd inset !important;\n    opacity: 1;\n}\n\n.a-Button:focus:after, .t-Button:focus:after, .ui-button:focus:after {\n    transform: translateY(0);\n    box-shadow: 0px 2px 1px 1'
||unistr('px #f5f5f5;\005Cn}\005Cn\005Cn/*HEADER - \00C1rea do NavBar*/\005Cn.t-NavigationBar {\005Cn    border-left: 2px solid #E0E0E0;\005Cn}\005Cn\005Cn.t-NavigationBar-item {\005Cn    display: inline-block;\005Cn    vertical-align: top;\005Cn    margin-left: 1rem;\005Cn}\005Cn\005Cn/*HEADER - NavBar \00CDcone*/\005Cn.t-Ico')
||unistr('n iconUserNavBar {\005Cn    transition: inherit;\005Cn    margin-right: 20px;\005Cn    margin-left: 20px;\005Cn}\005Cn\005Cn/*HEADER - NavBar nome do usu\00E1rio*/\005Cn.t-NavigationBar-item.has-username .t-Button-label {\005Cn    text-transform: none;\005Cn}\005Cn\005Cn/*HEADER - NavBar simbolo d')
||unistr('e notifica\00E7\00E3o*/\005Cn#notification-menu{\005Cn    margin-right: -50%;\005Cn}\005Cn\005Cn/*HEADER - NavBar ao clicar na notifica\00E7\00E3o*/\005Cn.notifications {\005Cn    top: 83px;\005Cn}\005Cn\005Cn/*BODY - Title Region*/\005Cn.t-Region-title {\005Cn    display: inline-block;\005Cn    margin: 0;\005Cn    font-')
||'size: 23px;\n    font-weight: 700;\n    color: #ce1d1d;\n}\n\n/*BODY - Background*/\n.t-Body-mainContent {\n    background-color: #F6F8FA;\n}\n\n/*BODY - Header com Background do Body*/\n.t-Region-header, .t-Region .t-Region-body {\n    background-co'
||'lor: #F6F8FA;\n}\n\n/*BODY - Dialog com Background do Body*/\n.t-Dialog-bodyWrapperIn {\n    background-color: #F6F8FA;\n}\n\n/*HEADER RESPONSIVO*/\n@media (max-width: 900px){\n.t-Header-branding .t-Button {\n    margin-righ: 0px;\n}\n\n.t-Header-log'
||'o-link {\n    padding: 75px 0px 75px 0px;\n}\n\n.t-Header-logo-link img {\n    max-width: 100%;\n    padding: 10%;\n}\n\n.t-Header-Texto {\n    display: none;\n}\n\n.t-Header-branding .t-Button {\n     margin-right: 0px;\n}\n\n.t-NavigationBar-item {'
||unistr('\005Cn    margin-left: 0.5rem;\005Cn}\005Cn}\005Cn\005Cn/*ITENS da p\00E1gina com background branco*/\005Cn.apex-item-textarea, .apex-item-text, .apex-item-select, .apex-item-multi, select.listmanager, select.ui-datepicker-month, select.ui-datepicker-year {\005Cn    background-colo')
||unistr('r: #ffffff;\005Cn}\005Cn\005Cn#subTitle_heading{\005Cn    font-size: 18px;\005Cn    color: #424242;\005Cn}\005Cn\005Cn/*Customiza\00E7\00E3o das fontes */\005Cn.note-header {\005Cn    font-family: ''Ubuntu'', sans-serif;\005Cn}\005Cn\005Cn.t-Header-Portal {\005Cn    font-family: ''Ubuntu'', sans-serif;\005Cn}\005Cn\005Cn.t-Heade')
||'r-nomePagina{\n    font-family: ''Open Sans'', sans-serif;\n}\n\n.t-Region-title {\n    font-family: ''Ubuntu'', sans-serif;\n}\n\n.t-Card-title {\n    font-family: ''Ubuntu'', sans-serif;\n }\n\n.apex-item-group {\n    font-family: ''Open Sans'', sans-serif'
||';\n}\n\n.t-Form-fieldContainer {\n    font-family: ''Ubuntu'', sans-serif;\n}\n\n.t-Form-inputContainer{\n    font-family: ''Open Sans'', sans-serif;\n}\n\nbody {\n    font-family: ''Open Sans'', sans-serif;\n}\n.a-IRR-header{\n    font-family: ''Ubuntu'', s'
||'ans-serif;\n}\n\n.u-tC {\n    font-family: ''Open Sans'', sans-serif;\n}\n\n/*footer*/\n.t-Footer {\n    background-color: #850707;\n    color: #ffffff;    \n}\n\n.TitleBoxFooter{\n    width: calc((106% / 5));\n    margin-left: 12%;\n}\n\n.SubTitleBoxF'
||'ooter{\n    display: flex;\n    margin-top: 25px;\n}\n\n.BodyBoxFooterCenter{\n        margin-right: 10px;\n}\n\n@media (max-width: 900px){\n.t-Footer-body {\n    text-align: left;\n    width: 100%;\n    margin-right: 0;\n    margin-left: 0;\n}\n\n.T'
||'itleBoxFooter {\n    width: 100%;\n    margin-top: 40px;\n}\n}\n\n.apex-item-select:focus, .apex-item-text:focus, .apex-item-textarea:focus {\n    border: 1.1px solid #dfdfdf;\n}\n\n/*SWAAL ALERT TWO*/\n.swal2-icon.swal2-info {\n    border-color: #ce'
||'1d1d!important;\n    color: #ce1d1d!important;\n}\n\n.swal2-icon.swal2-question {\nborder-color: #ce1d1d!important;\ncolor: #ce1d1d!important;\n}\n\n.swal2-styled.swal2-confirm{\ncolor: #ffffff!important;\nbackground-color: #ce1d1d!important;\nfont-w'
||'eight: 600!important;\n}\n\n.swal2-icon.swal2-warning {\n    border-color: #ce1d1d!important;\n    color: #ce1d1d!important;\n}\n\n.a-CardView-items {\n    transition: 1s;\n}\n\na-CardView-items:hover{\n    transform: scale(1.6);\n}","useCustomLess":'
||'"N"}'
,p_theme_roller_output_file_url=>'#THEME_DB_FILES#62642515701740336.css'
,p_theme_roller_read_only=>false
);
wwv_flow_imp_shared.create_theme_style(
 p_id=>wwv_flow_imp.id(219315470715390530)
,p_theme_id=>42
,p_name=>'Portal BMG'
,p_is_public=>true
,p_is_accessible=>true
,p_theme_roller_input_file_urls=>'#THEME_IMAGES#less/theme/Vita.less'
,p_theme_roller_config=>'{"classes":[],"vars":{"@g_Accent-BG":"rgba(220, 0, 0, 1)","@l_Button-Hot-Text":"rgba(255, 255, 255, 1)","@g_Button-BG":"rgba(220, 0, 0, 1)","@l_Button-Primary-BG":"rgba(29, 60, 133, 1)","@g_Button-Text":"rgba(240, 240, 240, 1)","@l_Button-Primary-Tex'
||'t":"rgba(255, 255, 255, 1)","@g_NavBarMenu-Active-FG":"rgba(0, 0, 0, 1)","@g_NavBarMenu-FG":"rgba(0, 0, 0, 1)","@g_Nav-Badge-FG":"rgba(255, 255, 255, 1)","@g_Nav-Accent-FG":"rgba(255, 255, 255, 1)","@g_Nav-Active-BG":"rgba(255, 255, 255, 1)","@g_Nav-'
||'BG":"rgba(255, 255, 255, 1)","@g_Focus":"rgba(220, 0, 0, 1)","@g_Link-Base":"rgba(0, 0, 0, 1)","@g_NavBarMenu-Active-BG":"rgba(191, 191, 191, 0.27)","@l_Button-Danger-BG":"rgba(220, 0, 0, 1)","@g_Region-Header-BG":"rgba(246, 248, 250, 1)","@g_Region-'
||'BG":"rgba(255, 255, 255, 1)","@g_Region-Header-FG":"rgba(206, 29, 29, 1)","@g_Region-FG":"rgba(33, 33, 33, 1)","@g_Container-BorderRadius":"8px","@g_Button-BorderRadius":"8px","@g_Accent-OG":"rgba(255, 255, 255, 1)","@g_Body-Title-FG":"rgba(255, 255,'
||' 255, 1)","@g_Nav-FG":"rgba(255, 255, 255, 1)","@g_Nav-Icon-Active":"rgba(255, 255, 255, 1)","@g_Nav-Active-FG":"rgba(255, 255, 255, 1)","@g_Nav-Icon":"rgba(255, 255, 255, 1)","@g_Body-Text":"rgba(255, 255, 255, 1)","@g_Actions-Col-Text":"rgba(255, 2'
||'55, 255, 1)","@g_Form-Item-FG":"rgba(32, 32, 32, 1)"},"customCSS":"/*HEADER Texto ao lado do logo*/\n.t-Header-logo-link .apex-logo-img+.apex-logo-text {\n    margin-left: 30px;\n    font-size: 30px;\n    color: #CE1D1D;\n    font-weight: 700;\n}\n\n'
||'/*HEADER - LINK IMAGEM/TEXTO */\n.t-Header-logo-link {\n    padding: 75px 15px 75px 45px;\n    color: #212121;\n}\n\n/*HEADER - Tamanho do Logo*/\n.t-Header-logo-link img {\n    max-width: 212px;\n    max-height: inherit;\n    margin-bottom: 15px;\n '
||unistr('   padding: 25px;\005Cn    margin-top: 15px;\005Cn}\005Cn\005Cn/*HEADER - Background do header*/\005Cn.t-Header-branding {\005Cn    height: 100px;\005Cn    border-bottom: 5px solid #A80F0F;\005Cn    background-color: #FFFFFF;\005Cn}\005Cn\005Cn/* HEADER - Retira espa\00E7amento entre o Logo e o Te')
||unistr('xto */\005Cn.t-Header-logo {\005Cn    flex-grow: inherit;\005Cn}\005Cn\005Cn/* HEADER - Texto Portal do Benefici\00E1rio */\005Cn.t-Header-Portal {\005Cn    font-size: 2.7rem;\005Cn    font-weight: 700;\005Cn    color: #CE1D1D;\005Cn    line-height: 2.5rem;\005Cn}\005Cn\005Cn/*HEADER - Texto Nome da P\00E1gin')
||unistr('a*/\005Cn.t-Header-nomePagina{\005Cn    color: #212121;\005Cn    font-size: 2rem;\005Cn    margin-top: 10px;    \005Cn}\005Cn\005Cn/*HEADER - Espa\00E7amento entre o Texto e o NavBar*/\005Cn.t-Header-Texto{\005Cn    flex-grow: 1;\005Cn}\005Cn\005Cn/*HEADER - NavBar espa\00E7amento a direita*/\005Cn.t-Header-b')
||'randing .t-Button {\n    /* background-color: transparent; */\n    margin-right: 70px;\n    color: #9E9E9E!important;\n    font-size: 30px!important;\n    font-weight: 600!important;\n    padding: 20px!important;\n    background-color: transparent;\n'
||'}\n\n/*HEADER - NavBar ativo*/\n.t-Button.t-Button--header:active, .t-Button.t-Button--header:focus:active {\n    font-size: 30px!important;\n    font-weight: 600!important;\n    padding: 20px!important;\n    background-color: transparent;\n}\n\n/*HE'
||'ADER - NavBar active*/\n.t-Header-navBar .t-Button--header.is-active {\n    background-color: #FAFAFA;\n}\n\n/*HEADER - NavBar hover*/\n.t-Button.t-Button--header:hover {\n    background-color: transparent;\n}\n\n/*HEADER - NarBar hover*/\n.t-Form-fi'
||'eldContainer--radioButtonGroup .apex-item-group--rc input + label:hover, .apex-button-group input + label:hover, .t-Button:not(.t-Button--simple):hover, .ui-button:hover, .a-Button:hover, .a-Button.a-Button--popupLOV:hover, .a-IG-button.a-IG-button--'
||'controls:hover {\n    box-shadow: 0 0 0 0px #bdbdbd inset !important;\n}\n\n.t-Button.t-Button--header:focus:before, .t-Button.t-Button--header:active:focus:before {\n    box-shadow: 0 0 0 0px #bdbdbd inset !important;\n}\n\n.t-Button:focus:before, .'
||'a-Button:focus:before, .ui-button:focus:before, .t-Button.is-active:focus:before, .a-Button.is-active:focus:before, .ui-button.is-active:focus:before {\n    box-shadow: 0 0 0 1px #bdbdbd inset !important;\n    opacity: 1;\n}\n\n.a-Button:focus:after,'
||unistr(' .t-Button:focus:after, .ui-button:focus:after {\005Cn    transform: translateY(0);\005Cn    box-shadow: 0px 2px 1px 1px #f5f5f5;\005Cn}\005Cn\005Cn/*HEADER - \00C1rea do NavBar*/\005Cn.t-NavigationBar {\005Cn    border-left: 2px solid #E0E0E0;\005Cn}\005Cn\005Cn.t-NavigationBar-item {\005Cn    di')
||unistr('splay: inline-block;\005Cn    vertical-align: top;\005Cn    margin-left: 1rem;\005Cn}\005Cn\005Cn/*HEADER - NavBar \00CDcone*/\005Cn.t-Icon iconUserNavBar {\005Cn    transition: inherit;\005Cn    margin-right: 20px;\005Cn    margin-left: 20px;\005Cn}\005Cn\005Cn/*HEADER - NavBar nome do usu\00E1rio*/\005Cn.t-')
||unistr('NavigationBar-item.has-username .t-Button-label {\005Cn    text-transform: none;\005Cn}\005Cn\005Cn/*HEADER - NavBar simbolo de notifica\00E7\00E3o*/\005Cn#notification-menu{\005Cn    margin-right: -50%;\005Cn}\005Cn\005Cn/*HEADER - NavBar ao clicar na notifica\00E7\00E3o*/\005Cn.notifications {\005Cn    top:')
||' 83px;\n}\n\n/*BODY - Title Region*/\n.t-Region-title {\n    display: inline-block;\n    margin: 0;\n    font-size: 23px;\n    font-weight: 700;\n    color: #ce1d1d;\n}\n\n/*BODY - Background*/\n.t-Body-mainContent {\n    background-color: #F6F8FA;\n'
||'}\n\n/*BODY - Header com Background do Body*/\n.t-Region-header, .t-Region .t-Region-body {\n    background-color: #F6F8FA;\n}\n\n/*BODY - Dialog com Background do Body*/\n.t-Dialog-bodyWrapperIn {\n    background-color: #F6F8FA;\n}\n\n/*HEADER RESPO'
||'NSIVO*/\n@media (max-width: 900px){\n.t-Header-branding .t-Button {\n    margin-righ: 0px;\n}\n\n.t-Header-logo-link {\n    padding: 75px 0px 75px 0px;\n}\n\n.t-Header-logo-link img {\n    max-width: 100%;\n    padding: 10%;\n}\n\n.t-Header-Texto {\n'
||unistr('    display: none;\005Cn}\005Cn\005Cn.t-Header-branding .t-Button {\005Cn     margin-right: 0px;\005Cn}\005Cn\005Cn.t-NavigationBar-item {\005Cn    margin-left: 0.5rem;\005Cn}\005Cn}\005Cn\005Cn/*ITENS da p\00E1gina com background branco*/\005Cn.apex-item-textarea, .apex-item-text, .apex-item-select, .ape')
||unistr('x-item-multi, select.listmanager, select.ui-datepicker-month, select.ui-datepicker-year {\005Cn    background-color: #ffffff;\005Cn}\005Cn\005Cn#subTitle_heading{\005Cn    font-size: 18px;\005Cn    color: #424242;\005Cn}\005Cn\005Cn/*Customiza\00E7\00E3o das fontes */\005Cn.note-header {\005Cn    font')
||'-family: ''Ubuntu'', sans-serif;\n}\n\n.t-Header-Portal {\n    font-family: ''Ubuntu'', sans-serif;\n}\n\n.t-Header-nomePagina{\n    font-family: ''Open Sans'', sans-serif;\n}\n\n.t-Region-title {\n    font-family: ''Ubuntu'', sans-serif;\n}\n\n.t-Card-title'
||' {\n    font-family: ''Ubuntu'', sans-serif;\n }\n\n.apex-item-group {\n    font-family: ''Open Sans'', sans-serif;\n}\n\n.t-Form-fieldContainer {\n    font-family: ''Ubuntu'', sans-serif;\n}\n\n.t-Form-inputContainer{\n    font-family: ''Open Sans'', sans-s'
||'erif;\n}\n\nbody {\n    font-family: ''Open Sans'', sans-serif;\n}\n.a-IRR-header{\n    font-family: ''Ubuntu'', sans-serif;\n}\n\n.u-tC {\n    font-family: ''Open Sans'', sans-serif;\n}\n\n/*footer*/\n.t-Footer {\n    background-color: #850707;\n    color'
||': #ffffff;    \n}\n\n.TitleBoxFooter{\n    width: calc((106% / 5));\n    margin-left: 12%;\n}\n\n.SubTitleBoxFooter{\n    display: flex;\n    margin-top: 25px;\n}\n\n.BodyBoxFooterCenter{\n        margin-right: 10px;\n}\n\n@media (max-width: 900px){\'
||'n.t-Footer-body {\n    text-align: left;\n    width: 100%;\n    margin-right: 0;\n    margin-left: 0;\n}\n\n.TitleBoxFooter {\n    width: 100%;\n    margin-top: 40px;\n}\n}\n\n.apex-item-select:focus, .apex-item-text:focus, .apex-item-textarea:focus '
||'{\n    border: 1.1px solid #dfdfdf;\n}\n","useCustomLess":"N"}'
,p_theme_roller_output_file_url=>'#THEME_DB_IMAGES#51858242111137106.css'
,p_theme_roller_read_only=>true
);
wwv_flow_imp_shared.create_theme_style(
 p_id=>wwv_flow_imp.id(341188223858463853)
,p_theme_id=>42
,p_name=>'Portal RMS-Axa'
,p_is_public=>true
,p_is_accessible=>true
,p_theme_roller_input_file_urls=>'#THEME_IMAGES#less/theme/Vita.less'
,p_theme_roller_config=>'{"customCSS":"/*Itens borda*/\n.t-Form--large .apex-item-select, .t-Form--large .apex-item-text, .t-Form--large .apex-item-textarea, .t-Form-fieldContainer--large .apex-item-select, .t-Form-fieldContainer--large .apex-item-text, .t-Form-fieldContaine'
||'r--large .apex-item-textarea {\n    border-radius: 8px;\n}\n\n/*Itens borda radius textarea*/\n.t-Form-inputContainer .a-Button--calendar, .t-Form-inputContainer .a-Button--colorPicker, .t-Form-inputContainer .a-Button--popupLOV, .t-Form-inputContain'
||'er .apex-item-display-only, .t-Form-inputContainer .apex-item-multi, .t-Form-inputContainer input, .t-Form-inputContainer select, .t-Form-inputContainer textarea {\n    order: 3;\n    border-radius: 8px;\n}\n\n/*Itens borda SET UP*/\n.t-Form-fieldCon'
||'tainer--floatingLabel .apex-item-select, .t-Form-fieldContainer--floatingLabel .apex-item-text {\n    font-size: 1.4rem;\n    border-radius: 8px;\n}\n\n/*Set wizard azul*/\n.t-WizardSteps-step.is-complete .t-WizardSteps-marker {\n    background-color'
||': #EC0000;\n    color: #FFF;\n}\n\n/*Faixa no header*/\n.t-Header-branding {\n    height: 100px;\n    border-bottom: 5px solid #A80F0F;\n}\n\n/*Topo Branco*/\n.t-Header-branding {\n    background-color: #fdfdfd;\n}\n\n/*Nav Transparente*/\n.t-Body-na'
||'v {\n    background-color: transparent;\n}\n\n.t-TreeNav {\n    background-color: transparent;\n}\n\n/*Corpo do Nav Transparente*/\n.t-TreeNav .a-TreeView-node--topLevel .a-TreeView-row.is-current, .t-TreeNav .a-TreeView-node--topLevel .a-TreeView-ro'
||unistr('w.is-selected, .t-TreeNav .a-TreeView-node--topLevel .a-TreeView-row.is-current--top.is-selected {\005Cn    background-color: transparent;\005Cn}\005Cn\005Cn/*Texto e \00CDcones da Nav Azul*/\005Cn.t-TreeNav--styleA .a-TreeView-node--topLevel>.a-TreeView-content .a-TreeView')
||'-label, .t-TreeNav--styleB .a-TreeView-node--topLevel>.a-TreeView-content .a-TreeView-label {\n    line-height: 4.4rem;\n    font-size: 1.4rem;\n    color: #EC0000;\n}\n\n.t-TreeNav .a-TreeView-node--topLevel .a-TreeView-content .fa, .t-TreeNav .a-Tr'
||'eeView-node--topLevel .a-TreeView-content .a-Icon {\n    color: #EC0000!important;\n}\n\n.t-TreeNav .a-TreeView-node--topLevel .a-TreeView-content {\n    color: #333333;\n}\n\n.t-TreeNav .a-TreeView-node--topLevel .a-TreeView-content.is-current, .t-T'
||'reeNav .a-TreeView-node--topLevel .a-TreeView-content.is-selected, .t-TreeNav .a-TreeView-node--topLevel .a-TreeView-content.is-current--top {\n    color: #333333;\n}\n\n/*Nav sem borda*/\n.t-TreeNav--styleA .a-TreeView-node--topLevel {\n    border-b'
||'ottom: 0px;\n}\n\n/*Nav com hover branco*/\n.t-TreeNav .a-TreeView-node--topLevel .a-TreeView-content.is-hover{\n    background-color: #FFFFFF;\n    color: #EC0000!important;    \n}\n\n/*Retira collapse do header*/\n.t-Header-controls {\n    --displa'
||unistr('y: none;\005Cn}\005Cn\005Cn/*Espa\00E7amento entre a imagem do header*/\005Cn.t-Header-logo-link {\005Cn    padding: 75px;\005Cn}\005Cn\005Cn/*Tamanho do Logo*/\005Cn.t-Header-logo-link img {\005Cn    max-width: 212px;\005Cn    /* display: block; */\005Cn    max-height: inherit;\005Cn}\005Cn\005Cn/*Margem no logo')
||'*/\n.t-Header-branding {\n    height: 100px;\n}\n\n/*Margem na Nav*/\n.apex-side-nav .t-Body-nav, .apex-side-nav .t-Body-actions, .apex-side-nav .t-Body-title {\n    top: 100px;\n}\n\n/*Font-Family da Pernambucanas*/\nbody {\n    font-family: open sa'
||unistr('ns,helvetica neue,Helvetica,Arial,sans-serif;\005Cn}\005Cn\005Cn/*\00C1rea do Breadcrumbs*/\005Cn#L11654146957401084{\005Cn   font-size: 20px;\005Cn   font-weight: 600;\005Cn   color: #EC0000;\005Cn   margin-right: 80px;\005Cn}\005Cn\005Cn.t-Button--navBar .t-Icon.a-Icon, .t-Button--navBar .t-Icon')
||unistr('.fa {\005Cn    margin-right: 4px;\005Cn    font-size: 20px;\005Cn\005Ctfont-weight: 600;\005Cn}\005Cn\005Cn/*Espa\00E7amento entre header e body*/\005Cn.t-Body-main{\005Cn    margin-top: 115px!important;\005Cn}\005Cn\005Cn.t-Body-nav{\005Cn    margin-top: 40px!important;\005Cn}\005Cn\005Cn/*Centraliza\00E7\00E3o da Page*/\005Cn.')
||'t-Body {\n    margin-right: 30px;\n}\n\n.apex-side-nav .t-Body-nav, .apex-side-nav .t-Body-actions, .apex-side-nav .t-Body-title {\n    top: 100px;\n    margin-left: 75px;\n}\n\n.col-8 {\n    width: 66.66666666666666%;\n    margin-left: 80px;\n}\n\n/'
||'*Retirar o Footer*/\n.t-Footer {\n    display: none;\n}\n\n/*Scroll*/\n::-webkit-scrollbar {\n    width: 9px;\n}\n \n::-webkit-scrollbar-track {\n    -webkit-box-shadow: inset 10px 10px 10px rgb(145 145 145 / 50%);\n    border-radius: 10px;\n}\n \n::'
||unistr('-webkit-scrollbar-thumb {\005Cn    border-radius: 10px;\005Cn    -webkit-box-shadow: inset 10px 10px 10px rgb(145 145 145 / 50%);\005Cn}\005Cn\005Cn/*Regi\00E3o Body Alinhada*/\005Cn.t-Body-contentInner {\005Cn    /* margin: 0 auto; */\005Cn    /* max-width: 100%; */\005Cn    margin-left: ')
||'60px;\n    margin-right: 60px;\n}\n\n/*Body do tamanho da page*/\n.t-Body-content {\n    min-height: auto!important;\n    height: auto!important;\n}\n/* regiao logout label sair */\n.a-Menu .a-Menu-item a, .a-Menu .a-Menu-item a:active, .a-Menu .a-Me'
||unistr('nu-item a:hover, .a-Menu .a-Menu-item a:visited, .a-Menu .a-Menu-item label, .a-Menu .a-Menu-label {\005Cn  color: #EC0000;\005Cn}\005Cn/*Regi\00E3o logout sair alterar senha*/\005Cn.a-Menu .a-Menu-item {\005Cn    line-height: 36px;\005Cn    color: #EC0000;\005Cn}\005Cn\005Cn/* regiao logo')
||unistr('ut icone sair */\005Cn\005Cn\005Cn/*Botoes com borda*/\005Cn.a-Button, .t-Button, .ui-button {\005Cn    border: none;\005Cn    text-shadow: none;\005Cn    border-radius: 4px;\005Cn    transition: background-color .2s ease,box-shadow .2s ease,color .2s ease;\005Cn}\005Cn\005Cn/*Ajuste nos bot\00F5e')
||'s*/\n.t-Button {\n    font-weight: 600;\n}\n\n/*Breadcrumbs*/\n#L181878250075731465{\n    font-size: 20px!important;\n    margin-right: 120px;\n    color: #333333;\n    font-weight: 600!important; \n    padding: 15px!important;\n    background-color:'
||' transparent;\n}\n\n.t-Button--navBar .t-Icon.a-Icon, .t-Button--navBar .t-Icon.fa {\n    margin-right: 4px;\n    font-size: 25px;\n    font-weight: 600;\n}\n\n.a-Menu .a-Menu-item a, .a-Menu .a-Menu-item a:active, .a-Menu .a-Menu-item a:hover, .a-Me'
||'nu .a-Menu-item a:visited, .a-Menu .a-Menu-item label, .a-Menu .a-Menu-label {\n    color: #EC0000;\n}\n\n.t-NavigationBar-item.has-username .t-Button-label {\n    text-transform: none;\n}\n\n.a-Menu-item  .fa {\n  color: #EC00000;\n}\n\n/*regiao fil'
||'tros paagina medicos e clinicas*/\n.t-Form--large .t-Form-fieldContainer--floatingLabel .apex-item-icon, .t-Form-fieldContainer--floatingLabel.t-Form-fieldContainer--large .apex-item-icon {\n    position: absolute!important;\n}","vars":{"@g_Accent-BG'
||'":"rgba(220, 0, 0, 1)","@l_Button-Hot-Text":"rgba(255, 255, 255, 1)","@g_Button-BG":"rgba(220, 0, 0, 1)","@l_Button-Primary-BG":"rgba(29, 60, 133, 1)","@g_Button-Text":"rgba(240, 240, 240, 1)","@l_Button-Primary-Text":"rgba(255, 255, 255, 1)","@g_Nav'
||'BarMenu-Active-FG":"rgba(255, 255, 255, 1)","@g_NavBarMenu-FG":"rgba(255, 255, 255, 1)","@g_Nav-Badge-FG":"rgba(255, 255, 255, 1)","@g_Nav-Accent-FG":"rgba(255, 255, 255, 1)","@g_Nav-Active-BG":"rgba(255, 255, 255, 1)","@g_Nav-BG":"rgba(255, 255, 255'
||', 1)","@g_Focus":"rgba(220, 0, 0, 1)","@g_Link-Base":"rgba(133, 115, 27, 1)","@g_NavBarMenu-Active-BG":"rgba(191, 191, 191, 0.27)","@l_Button-Danger-BG":"rgba(220, 0, 0, 1)"}}'
,p_theme_roller_output_file_url=>'#THEME_DB_IMAGES#173730995254210429.css'
,p_theme_roller_read_only=>false
);
wwv_flow_imp_shared.create_theme_style(
 p_id=>wwv_flow_imp.id(389799151309382236)
,p_theme_id=>42
,p_name=>'PortalPernambucanas (Copiar)'
,p_is_public=>true
,p_is_accessible=>true
,p_theme_roller_input_file_urls=>'#THEME_IMAGES#less/theme/Vita.less'
,p_theme_roller_config=>'{"customCSS":"/*Itens borda*/\n.t-Form--large .apex-item-select, .t-Form--large .apex-item-text, .t-Form--large .apex-item-textarea, .t-Form-fieldContainer--large .apex-item-select, .t-Form-fieldContainer--large .apex-item-text, .t-Form-fieldContaine'
||'r--large .apex-item-textarea {\n    border-radius: 8px;\n}\n\n/*Itens borda radius textarea*/\n.t-Form-inputContainer .a-Button--calendar, .t-Form-inputContainer .a-Button--colorPicker, .t-Form-inputContainer .a-Button--popupLOV, .t-Form-inputContain'
||'er .apex-item-display-only, .t-Form-inputContainer .apex-item-multi, .t-Form-inputContainer input, .t-Form-inputContainer select, .t-Form-inputContainer textarea {\n    order: 3;\n    border-radius: 8px;\n}\n\n/*Itens borda SET UP*/\n.t-Form-fieldCon'
||'tainer--floatingLabel .apex-item-select, .t-Form-fieldContainer--floatingLabel .apex-item-text {\n    font-size: 1.4rem;\n    border-radius: 8px;\n}\n\n/*Set wizard azul*/\n.t-WizardSteps-step.is-complete .t-WizardSteps-marker {\n    background-color'
||': #EC0000;\n    color: #FFF;\n}\n\n/**/\n.t-HeaderFaixa{\n    height: 30px;\n    background-color: #EC0000;\n}\n\n/*Topo Branco*/\n.t-Header-branding {\n    background-color: #fdfdfd;\n}\n\n/*Nav Transparente*/\n.t-Body-nav {\n    background-color: t'
||'ransparent;\n}\n\n.t-TreeNav {\n    background-color: transparent;\n}\n\n/*Corpo do Nav Transparente*/\n.t-TreeNav .a-TreeView-node--topLevel .a-TreeView-row.is-current, .t-TreeNav .a-TreeView-node--topLevel .a-TreeView-row.is-selected, .t-TreeNav .a'
||unistr('-TreeView-node--topLevel .a-TreeView-row.is-current--top.is-selected {\005Cn    background-color: transparent;\005Cn}\005Cn\005Cn/*Texto e \00CDcones da Nav Azul*/\005Cn.t-TreeNav--styleA .a-TreeView-node--topLevel>.a-TreeView-content .a-TreeView-label, .t-TreeNav--styleB .')
||'a-TreeView-node--topLevel>.a-TreeView-content .a-TreeView-label {\n    line-height: 4.4rem;\n    font-size: 1.4rem;\n    color: #EC0000;\n}\n\n.t-TreeNav .a-TreeView-node--topLevel .a-TreeView-content .fa, .t-TreeNav .a-TreeView-node--topLevel .a-Tre'
||'eView-content .a-Icon {\n    color: #EC0000!important;\n}\n\n.t-TreeNav .a-TreeView-node--topLevel .a-TreeView-content {\n    color: #333333;\n}\n\n.t-TreeNav .a-TreeView-node--topLevel .a-TreeView-content.is-current, .t-TreeNav .a-TreeView-node--top'
||'Level .a-TreeView-content.is-selected, .t-TreeNav .a-TreeView-node--topLevel .a-TreeView-content.is-current--top {\n    color: #333333;\n}\n\n/*Nav sem borda*/\n.t-TreeNav--styleA .a-TreeView-node--topLevel {\n    border-bottom: 0px;\n}\n\n/*Nav com '
||unistr('hover branco*/\005Cn.t-TreeNav .a-TreeView-node--topLevel .a-TreeView-content.is-hover{\005Cn    background-color: #FFFFFF;\005Cn    color: #EC0000!important;    \005Cn}\005Cn\005Cn/*Retira collapse do header*/\005Cn.t-Header-controls {\005Cn    --display: none;\005Cn}\005Cn\005Cn/*Espa\00E7amento')
||' entre a imagem do header*/\n.t-Header-logo-link {\n    padding: 75px;\n}\n\n/*Tamanho do Logo*/\n.t-Header-logo-link img {\n    max-width: 280px;\n    /* display: block; */\n    max-height: inherit;\n}\n\n/*Margem no logo*/\n.t-Header-branding {\n  '
||'  height: 100px;\n}\n\n/*Margem na Nav*/\n.apex-side-nav .t-Body-nav, .apex-side-nav .t-Body-actions, .apex-side-nav .t-Body-title {\n    top: 100px;\n}\n\n/*Font-Family da Pernambucanas*/\nbody {\n    font-family: open sans,helvetica neue,Helvetica,'
||unistr('Arial,sans-serif;\005Cn}\005Cn\005Cn/*\00C1rea do Breadcrumbs*/\005Cn#L11654146957401084{\005Cn   font-size: 20px;\005Cn   font-weight: 600;\005Cn   color: #EC0000;\005Cn   margin-right: 80px;\005Cn}\005Cn\005Cn.t-Button--navBar .t-Icon.a-Icon, .t-Button--navBar .t-Icon.fa {\005Cn    margin-right: 4px')
||unistr(';\005Cn    font-size: 20px;\005Cn\005Ctfont-weight: 600;\005Cn}\005Cn\005Cn/*Espa\00E7amento entre header e body*/\005Cn.t-Body-main{\005Cn    margin-top: 115px!important;\005Cn}\005Cn\005Cn.t-Body-nav{\005Cn    margin-top: 40px!important;\005Cn}\005Cn\005Cn/*Centraliza\00E7\00E3o da Page*/\005Cn.t-Body {\005Cn    margin-right: ')
||'30px;\n}\n\n.apex-side-nav .t-Body-nav, .apex-side-nav .t-Body-actions, .apex-side-nav .t-Body-title {\n    top: 100px;\n    margin-left: 75px;\n}\n\n.col-8 {\n    width: 66.66666666666666%;\n    margin-left: 80px;\n}\n\n/*Retirar o Footer*/\n.t-Foot'
||'er {\n    display: none;\n}\n\n/*Scroll*/\n::-webkit-scrollbar {\n    width: 9px;\n}\n \n::-webkit-scrollbar-track {\n    -webkit-box-shadow: inset 10px 10px 10px rgb(145 145 145 / 50%);\n    border-radius: 10px;\n}\n \n::-webkit-scrollbar-thumb {\n '
||'   border-radius: 10px;\n    -webkit-box-shadow: inset 10px 10px 10px rgb(145 145 145 / 50%);\n}\n\n/*SwetAlert2Confirm*/\n.swal2-styled.swal2-confirm {\n    border: 0;\n    border-radius: .25em;\n    background: initial;\n    background-color: #3085'
||unistr('d6;\005Cn    color: #EC0000!important;\005Cn    font-size: 1.0625em;\005Cn}\005Cn\005Cn/*Regi\00E3o Body Alinhada*/\005Cn.t-Body-contentInner {\005Cn    /* margin: 0 auto; */\005Cn    /* max-width: 100%; */\005Cn    margin-left: 60px;\005Cn    margin-right: 60px;\005Cn}\005Cn\005Cn/*Body do tamanho da pag')
||'e*/\n.t-Body-content {\n    min-height: auto!important;\n    height: auto!important;\n}\n/* regiao logout label sair */\n.a-Menu .a-Menu-item a, .a-Menu .a-Menu-item a:active, .a-Menu .a-Menu-item a:hover, .a-Menu .a-Menu-item a:visited, .a-Menu .a-M'
||unistr('enu-item label, .a-Menu .a-Menu-label {\005Cn  color: #EC0000;\005Cn}\005Cn/*Regi\00E3o logout sair alterar senha*/\005Cn.a-Menu .a-Menu-item {\005Cn    line-height: 36px;\005Cn    color: #EC0000;\005Cn}\005Cn\005Cn/* regiao logout icone sair */\005Cn.fa, .fa.fa-sm, .force-fa-lg .fa.fa-sm {\005Cn ')
||'   color: #EC0000;\n}\n\n/*Botoes com borda*/\n.a-Button, .t-Button, .ui-button {\n    border: none;\n    text-shadow: none;\n    border-radius: 4px;\n    transition: background-color .2s ease,box-shadow .2s ease,color .2s ease;\n}\n\n/*Ajuste nos bo'
||unistr('t\00F5es*/\005Cn.t-Button {\005Cn    font-weight: 600;\005Cn}\005Cn\005Cn/*Breadcrumbs*/\005Cn#L98435422886221402{\005Cn    font-size: 20px!important;\005Cn    margin-right: 120px;\005Cn    color: #333333;\005Cn    font-weight: 600!important; \005Cn    padding: 15px!important;\005Cn    background-colo')
||'r: transparent;\n}\n\n.t-Button--navBar .t-Icon.a-Icon, .t-Button--navBar .t-Icon.fa {\n    margin-right: 4px;\n    font-size: 25px;\n    font-weight: 600;\n}\n\n.a-Menu .a-Menu-item a, .a-Menu .a-Menu-item a:active, .a-Menu .a-Menu-item a:hover, .a-'
||'Menu .a-Menu-item a:visited, .a-Menu .a-Menu-item label, .a-Menu .a-Menu-label {\n    color: #EC0000;\n}\n\n.t-NavigationBar-item.has-username .t-Button-label {\n    text-transform: none;\n}\n\n.a-Menu-item  .fa {\n  color: #EC00000;\n}\n","vars":{"@'
||'g_Accent-BG":"rgba(27, 61, 133, 1)","@l_Button-Hot-Text":"rgba(255, 255, 255, 1)","@g_Button-BG":"rgba(253, 220, 4, 1)","@l_Button-Primary-BG":"rgba(29, 60, 133, 1)","@g_Button-Text":"rgba(27, 61, 133, 1)","@l_Button-Primary-Text":"rgba(255, 255, 255'
||', 1)","@g_NavBarMenu-Active-FG":"rgba(255, 255, 255, 1)","@g_NavBarMenu-FG":"rgba(255, 255, 255, 1)","@g_Nav-Badge-FG":"rgba(255, 255, 255, 1)","@g_Nav-Accent-FG":"rgba(255, 255, 255, 1)","@g_Nav-Active-BG":"rgba(255, 255, 255, 1)","@g_Nav-BG":"rgba('
||'255, 255, 255, 1)","@g_Focus":"rgba(27, 61, 133, 1)","@g_Link-Base":"rgba(133, 115, 27, 1)","@g_NavBarMenu-Active-BG":"rgba(191, 191, 191, 0.27)"}}'
,p_theme_roller_output_file_url=>'#THEME_DB_IMAGES#87062874563887644.css'
,p_theme_roller_read_only=>false
);
wwv_flow_imp_shared.create_theme_style(
 p_id=>wwv_flow_imp.id(401139603256715795)
,p_theme_id=>42
,p_name=>'Vita - Red'
,p_is_public=>true
,p_is_accessible=>false
,p_theme_roller_input_file_urls=>'#THEME_IMAGES#less/theme/Vita-Red.less'
,p_theme_roller_output_file_url=>'#THEME_IMAGES#css/Vita-Red#MIN#.css?v=#APEX_VERSION#'
,p_theme_roller_read_only=>true
,p_reference_id=>1938457712423918173
);
wwv_flow_imp_shared.create_theme_style(
 p_id=>wwv_flow_imp.id(401139758783715795)
,p_theme_id=>42
,p_name=>'Vita'
,p_is_public=>true
,p_is_accessible=>true
,p_theme_roller_input_file_urls=>'#THEME_IMAGES#less/theme/Vita.less'
,p_theme_roller_output_file_url=>'#THEME_IMAGES#css/Vita#MIN#.css?v=#APEX_VERSION#'
,p_theme_roller_read_only=>true
,p_reference_id=>2719875314571594493
);
wwv_flow_imp_shared.create_theme_style(
 p_id=>wwv_flow_imp.id(401140034189715795)
,p_theme_id=>42
,p_name=>'Vita - Slate'
,p_is_public=>true
,p_is_accessible=>false
,p_theme_roller_input_file_urls=>'#THEME_IMAGES#less/theme/Vita-Slate.less'
,p_theme_roller_output_file_url=>'#THEME_IMAGES#css/Vita-Slate#MIN#.css?v=#APEX_VERSION#'
,p_theme_roller_read_only=>true
,p_reference_id=>3291983347983194966
);
wwv_flow_imp_shared.create_theme_style(
 p_id=>wwv_flow_imp.id(401140202632715796)
,p_theme_id=>42
,p_name=>'Vita - Dark'
,p_is_public=>true
,p_is_accessible=>false
,p_theme_roller_input_file_urls=>'#THEME_IMAGES#less/theme/Vita-Dark.less'
,p_theme_roller_output_file_url=>'#THEME_IMAGES#css/Vita-Dark#MIN#.css?v=#APEX_VERSION#'
,p_theme_roller_read_only=>true
,p_reference_id=>3543348412015319650
);
wwv_flow_imp_shared.create_theme_style(
 p_id=>wwv_flow_imp.id(401140368987715796)
,p_theme_id=>42
,p_name=>'Vista'
,p_css_file_urls=>'#THEME_IMAGES#css/Vista#MIN#.css?v=#APEX_VERSION#'
,p_is_public=>false
,p_is_accessible=>false
,p_theme_roller_read_only=>true
,p_reference_id=>4007676303523989775
);
wwv_flow_imp_shared.create_theme_style(
 p_id=>wwv_flow_imp.id(401178622750862915)
,p_theme_id=>42
,p_name=>'PortalPernambucanas'
,p_is_public=>true
,p_is_accessible=>true
,p_theme_roller_input_file_urls=>'#THEME_IMAGES#less/theme/Vita.less'
,p_theme_roller_config=>'{"customCSS":"/*Set wizard azul*/\n.t-WizardSteps-step.is-complete .t-WizardSteps-marker {\n    background-color: #1d3c85;\n    color: #FFF;\n}\n\n/**/\n.t-HeaderFaixa{\n    height: 30px;\n    background-color: #1d3c85;\n}\n\n/*Topo Branco*/\n.t-Head'
||'er-branding {\n    background-color: #fdfdfd;\n}\n\n/*Nav Transparente*/\n.t-Body-nav {\n    background-color: transparent;\n}\n\n.t-TreeNav {\n    background-color: transparent;\n}\n\n/*Corpo do Nav Transparente*/\n.t-TreeNav .a-TreeView-node--topLe'
||unistr('vel .a-TreeView-row.is-current, .t-TreeNav .a-TreeView-node--topLevel .a-TreeView-row.is-selected, .t-TreeNav .a-TreeView-node--topLevel .a-TreeView-row.is-current--top.is-selected {\005Cn    background-color: transparent;\005Cn}\005Cn\005Cn/*Texto e \00CDcones da Nav A')
||'zul*/\n.t-TreeNav--styleA .a-TreeView-node--topLevel>.a-TreeView-content .a-TreeView-label, .t-TreeNav--styleB .a-TreeView-node--topLevel>.a-TreeView-content .a-TreeView-label {\n    line-height: 4.4rem;\n    font-size: 1.4rem;\n    color: #1d3c85;\n'
||'}\n\n.t-TreeNav .a-TreeView-node--topLevel .a-TreeView-content .fa, .t-TreeNav .a-TreeView-node--topLevel .a-TreeView-content .a-Icon {\n    color: #1d3c85!important;\n}\n\n.t-TreeNav .a-TreeView-node--topLevel .a-TreeView-content {\n    color: #1d3c'
||'85;\n}\n\n.t-TreeNav .a-TreeView-node--topLevel .a-TreeView-content.is-current, .t-TreeNav .a-TreeView-node--topLevel .a-TreeView-content.is-selected, .t-TreeNav .a-TreeView-node--topLevel .a-TreeView-content.is-current--top {\n    color: #1d3c85;\n}'
||'\n\n/*Nav sem borda*/\n.t-TreeNav--styleA .a-TreeView-node--topLevel {\n    border-bottom: 0px;\n}\n\n/*Nav com hover Amarelo*/\n.t-TreeNav .a-TreeView-node--topLevel .a-TreeView-content.is-hover{\n    background-color: #fddd04;\n    color: #1d3c85!i'
||unistr('mportant;    \005Cn}\005Cn\005Cn/*Retira collapse do header*/\005Cn.t-Header-controls {\005Cn    --display: none;\005Cn}\005Cn\005Cn/*Espa\00E7amento entre a imagem do header*/\005Cn.t-Header-logo-link {\005Cn    padding: 75px;\005Cn}\005Cn\005Cn/*Tamanho do Logo*/\005Cn.t-Header-logo-link img {\005Cn    max-widt')
||'h: 280px;\n    /* display: block; */\n    max-height: inherit;\n}\n\n/*Margem no logo*/\n.t-Header-branding {\n    height: 100px;\n}\n\n/*Margem na Nav*/\n.apex-side-nav .t-Body-nav, .apex-side-nav .t-Body-actions, .apex-side-nav .t-Body-title {\n   '
||unistr(' top: 100px;\005Cn}\005Cn\005Cn/*Font-Family da Pernambucanas*/\005Cnbody {\005Cn    font-family: open sans,helvetica neue,Helvetica,Arial,sans-serif;\005Cn}\005Cn\005Cn/*\00C1rea do Breadcrumbs*/\005Cn#L11654146957401084{\005Cn   font-size: 20px;\005Cn   font-weight: 600;\005Cn   color: #1d3c85;\005Cn   ')
||unistr('margin-right: 80px;\005Cn}\005Cn\005Cn.t-Button--navBar .t-Icon.a-Icon, .t-Button--navBar .t-Icon.fa {\005Cn    margin-right: 4px;\005Cn    font-size: 20px;\005Cn\005Ctfont-weight: 600;\005Cn}\005Cn\005Cn/*Espa\00E7amento entre header e body*/\005Cn.t-Body-main{\005Cn    margin-top: 115px!important;\005Cn')
||unistr('}\005Cn\005Cn.t-Body-nav{\005Cn    margin-top: 40px!important;\005Cn}\005Cn\005Cn/*Centraliza\00E7\00E3o da Page*/\005Cn.t-Body {\005Cn    margin-right: 30px;\005Cn}\005Cn\005Cn.apex-side-nav .t-Body-nav, .apex-side-nav .t-Body-actions, .apex-side-nav .t-Body-title {\005Cn    top: 100px;\005Cn    margin-left:')
||' 75px;\n}\n\n.col-8 {\n    width: 66.66666666666666%;\n    margin-left: 80px;\n}\n\n/*Retirar o Footer*/\n.t-Footer {\n    display: none;\n}\n\n/*Scroll*/\n::-webkit-scrollbar {\n    width: 9px;\n}\n \n::-webkit-scrollbar-track {\n    -webkit-box-sha'
||'dow: inset 10px 10px 10px rgb(145 145 145 / 50%);\n    border-radius: 10px;\n}\n \n::-webkit-scrollbar-thumb {\n    border-radius: 10px;\n    -webkit-box-shadow: inset 10px 10px 10px rgb(145 145 145 / 50%);\n}\n\n/*SwetAlert2Confirm*/\n.swal2-styled.'
||unistr('swal2-confirm {\005Cn    border: 0;\005Cn    border-radius: .25em;\005Cn    background: initial;\005Cn    background-color: #3085d6;\005Cn    color: #1d3c85!important;\005Cn    font-size: 1.0625em;\005Cn}\005Cn\005Cn/*Regi\00E3o Body Alinhada*/\005Cn.t-Body-contentInner {\005Cn    /* margin: 0 aut')
||'o; */\n    /* max-width: 100%; */\n    margin-left: 60px;\n    margin-right: 60px;\n}\n\n/*Body do tamanho da page*/\n.t-Body-content {\n    min-height: auto!important;\n    height: auto!important;\n}\n/* regiao logout label sair */\n.a-Menu .a-Menu-'
||'item a, .a-Menu .a-Menu-item a:active, .a-Menu .a-Menu-item a:hover, .a-Menu .a-Menu-item a:visited, .a-Menu .a-Menu-item label, .a-Menu .a-Menu-label {\n  color: #1d3c85;\n}\n/* regiao logout icone sair */\n.fa, .fa.fa-sm, .force-fa-lg .fa.fa-sm {\n'
||'    color: #1d3c85;\n}\n\n/*Botoes com borda*/\n.a-Button, .t-Button, .ui-button {\n    border: none;\n    text-shadow: none;\n    border-radius: 4px;\n    transition: background-color .2s ease,box-shadow .2s ease,color .2s ease;\n}\n\n/*Ajuste nos b'
||unistr('ot\00F5es*/\005Cn.t-Button {\005Cn    font-weight: 600;\005Cn}\005Cn\005Cn/*Breadcrumbs*/\005Cn#L33726799943162881{\005Cn    font-size: 30px!important;\005Cn    margin-right: 120px;\005Cn    color: #1b3c85;\005Cn    font-weight: 600!important; \005Cn    padding: 15px!important;\005Cn}\005Cn\005Cn.t-Button--na')
||'vBar .t-Icon.a-Icon, .t-Button--navBar .t-Icon.fa {\n    margin-right: 4px;\n    font-size: 25px;\n    font-weight: 600;\n}","vars":{"@g_Accent-BG":"rgba(253, 220, 4, 1)","@l_Button-Hot-Text":"rgba(29, 60, 133, 1)","@g_Button-BG":"rgba(253, 220, 4, 1'
||')","@l_Button-Primary-BG":"rgba(29, 60, 133, 1)","@g_Button-Text":"rgba(27, 61, 133, 1)","@l_Button-Primary-Text":"rgba(255, 255, 255, 1)","@g_NavBarMenu-Active-FG":"rgba(255, 255, 255, 1)","@g_NavBarMenu-FG":"rgba(255, 255, 255, 1)","@g_Nav-Badge-FG'
||'":"rgba(255, 255, 255, 1)","@g_Nav-Accent-FG":"rgba(255, 255, 255, 1)","@g_Nav-Active-BG":"rgba(255, 255, 255, 1)","@g_Nav-BG":"rgba(255, 255, 255, 1)"}}'
,p_theme_roller_output_file_url=>'#THEME_DB_IMAGES#33733723062309802.css'
,p_theme_roller_read_only=>false
);
wwv_flow_imp.component_end;
end;
/
