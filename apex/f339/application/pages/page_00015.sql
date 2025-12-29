prompt --application/pages/page_00015
begin
--   Manifest
--     PAGE: 00015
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
 p_id=>15
,p_name=>unistr('Consult\00F3rio Digital')
,p_alias=>unistr('CONSULT\00D3RIO-DIGITAL')
,p_page_mode=>'MODAL'
,p_step_title=>unistr('Consult\00F3rio Digital')
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function fncTelefone(){',
'  Swal.fire({icon: ''warning'',',
unistr('             title: ''Solicite o Atendimento pelo n\00FAmero &GLOBAL_TELEFONE_CENTRAL.'','),
'             showConfirmButton: false,',
'             timer: 5000',
'           })',
'};',
'',
'function BtnWhats(){',
unistr(' var URL = "http://wppredirect.tk/go/?p=5511983500126&m=Produto: Rede Mais Sa\00FAde  | Nome: &GLOBAL_NOME_USUARIO. | CPF: &GLOBAL_CPF_MASCARA. | Solicita\00E7\00E3o: Telemedicina.";'),
' var win = window.open(URL, "_blank");',
'};',
'',
'function fncTelefone_2(){',
'    ',
'    Swal.fire({',
'      title: ''<strong>Central de atendimento</strong>'',',
'      icon: ''warning'',',
'      html: ''<strong><h1&GLOBAL_TELEFONE_CENTRAL./h1></strong>'',',
'      showCloseButton: true,',
'      showCancelButton: false,',
'      focusConfirm: false,',
'      confirmButtonText: ''Clique para ligar'',',
'      confirmButtonColor: ''#dc0000''',
'      }).then((result) => { ',
'     ',
'       if (result.value) { ',
'                           window.open("tel:&GLOBAL_TELEFONE_CENTRAL.");',
'                           }                        ',
'                         })',
'   };',
'',
'function validateBrowser(){',
'    let userAgent = navigator.userAgent;',
'    let browserName;',
'',
'if (userAgent.match(/chrome|chromium|crios/i) && !userAgent.match(/edg|opr/i)) {',
'        browserName = "chrome";',
'    } else if (userAgent.match(/firefox|fxios/i)) {',
'        browserName = "firefox";',
'    } else if (userAgent.match(/safari/i) && !userAgent.match(/chrome|chromium|crios/i)) {',
'        browserName = "safari";',
'    } else if (userAgent.match(/opr/i)) {',
'        browserName = "opera";',
'    } else if (userAgent.match(/edg/i)) {',
'        browserName = "edge";',
'    } else {',
'        browserName = "No browser detection";',
'    }',
'',
'    return browserName;',
'}',
'   ',
'    if( navigator.userAgent.match(/Android/i)',
'     || navigator.userAgent.match(/webOS/i)',
'     || navigator.userAgent.match(/iPhone/i)',
'     || navigator.userAgent.match(/iPad/i)',
'     || navigator.userAgent.match(/iPod/i)',
'     || navigator.userAgent.match(/BlackBerry/i)',
'     || navigator.userAgent.match(/Windows Phone/i)',
'    ){      ',
'        ',
'            Swal.fire({',
unistr('                title: ''Navegador incomp\00E1tivel. Utilize o navegador Google Chrome para uma melhor experi\00EAncia. <br>'','),
'                icon: ''info'',',
'                showCloseButton: true,',
'                showCancelButton: false,',
'                focusConfirm: false,',
'                confirmButtonText: ''Baixar Chrome'',',
'                confirmButtonColor: ''#3BAA2C''',
'                }).then((result) => { ',
'                    if (result.value) {',
'                        if( navigator.userAgent.match(/Android/i)',
'                            || navigator.userAgent.match(/webOS/i)',
'                            || navigator.userAgent.match(/BlackBerry/i)',
'                            || navigator.userAgent.match(/Windows Phone/i)',
'                          ){',
'                                window.open("https://play.google.com/store/search?q=Chrome&c=apps");',
'                           }else if (navigator.userAgent.match(/webOS/i)',
'                                    || navigator.userAgent.match(/iPhone/i)',
'                                    || navigator.userAgent.match(/iPad/i)',
'                                    || navigator.userAgent.match(/iPod/i)',
'                                    || navigator.userAgent.match(/BlackBerry/i) ',
'                                    )',
'                           {',
'                                window.open("https://apps.apple.com/br/app/google-chrome/id535886823"); ',
'                           }',
'                    }',
'                    ',
'                })',
'        }',
'};',
''))
,p_javascript_code_onload=>'validateBrowser();'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
' ',
unistr('/* Bot\00E3o Telefone */'),
' #btnTelefone, #BtnWhatsApp, #BtnVideoChamada {',
'     margin-right: 8%;',
'     margin-top: 3%;',
'     width: 100%;',
'     max-width: 200px;',
unistr('    /* Limita a largura m\00E1xima para bot\00F5es */'),
'     height: auto;',
'}',
unistr('/* SubT\00EDtulo Responsivo */'),
'#subTitle_heading {',
'    text-align: center;',
'    padding: 1.2rem;',
'     width: 100%; /* Garante que o elemento ocupe toda a largura */',
'    margin: 0 auto; /* Centraliza o elemento na tela */',
'}',
'',
'.t-Region-headerItems--title {',
'    flex-grow: 1;',
'    /* flex-shrink: 0; */',
'    flex-basis: auto;',
'    text-align: left;',
'    padding: 1.2rem;',
'    display: flex;',
'    align-items: center;',
'}',
'/* Texto centralizado */',
'  .centered-text {',
'     text-align: center;',
'} ',
'',
'.t-Region-body {',
'    text-align: center;',
'}',
'',
'.t-Region-title {',
'    text-align: center;',
'}',
unistr('/* Bot\00E3o "N\00E3o" */'),
' #btn_nao, #btn_sim {',
'     width: 100%;',
unistr('    /* Ocupa toda a largura dispon\00EDvel */'),
'     max-width: 16rem;',
'     height: 4rem;',
'     font-size: 20px;',
'     margin-left: auto;',
'     margin-right: auto;',
'     display: block;',
'}',
'',
'@media (max-width: 768px) {',
'    #btn_nao, #btn_sim {',
'        max-width: 100%; /* Ocupa toda a largura */',
unistr('        margin-bottom: 1rem; /* Espa\00E7amento entre os bot\00F5es */'),
'    }',
'}',
'/* Estilos para o CardView */',
' .a-CardView-fullLink, .a-CardView {',
'     border-radius: 10px !important;',
'}',
'/* Estilos do texto no Card */',
' .t-texto-card {',
'     color: #ce1d1d !important;',
'     font-family: ''Ubuntu'', sans-serif !important;',
'     font-weight: 700 !important;',
'}',
unistr('/* Tamanho do t\00EDtulo em telas maiores */'),
' @media (min-width: 930px) {',
'     h3 {',
'         font-family: ''Montserrat'', sans-serif;',
'         font-size: 16px;',
'         font-weight: 700;',
'         text-align: left;',
'         margin-left: 35%;',
'         margin-right: 30%;',
'    }',
'}',
unistr('/* Tamanho do t\00EDtulo em telas menores */'),
' @media (max-width: 929px) {',
'     h3 {',
'         font-family: ''Montserrat'', sans-serif;',
'         font-size: 16px;',
'         font-weight: 700;',
'         text-align: left;',
'         margin-left: 10%;',
'         margin-right: 10%;',
'        /* Garante margem em ambos os lados */',
'    }',
'}',
'/* Tamanho de texto ajustado */',
' h4, h5 {',
'     font-family: ''Montserrat'', sans-serif;',
'     font-size: 16px;',
'     margin-bottom: -10px;',
'     margin-top: 20px;',
'     margin-left: 10%;',
'     text-decoration: underline black;',
'}',
' h5 {',
'     font-size: 15px;',
'     margin-left: 10%;',
'}',
'/* Ajustes do modal */',
' .modal-dialog {',
'     max-width: 90%;',
'     margin: 1.75rem auto;',
'}',
' .modal-content {',
'     padding: 15px;',
'     border-radius: 8px;',
'}',
'/* Responsividade para telas menores */',
' @media (max-width: 768px) {',
'     #btnTelefone, #BtnWhatsApp, #BtnVideoChamada {',
'         width: 90%;',
'         margin: 10px auto;',
'    }',
'     #subTitle_heading {',
'        width: 228px;',
'        text-align: center',
'    }',
'',
'     h3 {',
'         margin-left: 5%;',
'         margin-right: 5%;',
'    }',
'     h4, h5 {',
'         margin-left: 5%;',
'    }',
'     .modal-dialog {',
'         max-width: 95%;',
'    }',
'     .modal-content {',
'         padding: 10px;',
'    }',
'}',
'',
'',
'/* .t-Region-headerItems--title {',
'    flex-grow: 1;',
'    /* flex-shrink: 0; */',
'    /* flex-basis: auto;',
'    text-align: left;',
'    padding: 1.2rem;',
'    display: flex;',
'    align-items: center;',
'} */ ',
'',
'',
unistr('/* ``` ### Principais altera\00E7\00F5es: 1. **Bot\00F5es (`#btnTelefone`, `#BtnWhatsApp`, `#BtnVideoChamada`)** *')))
,p_step_template=>wwv_flow_imp.id(251255879017003865)
,p_page_template_options=>'#DEFAULT#'
,p_dialog_height=>'900'
,p_dialog_width=>'1200'
,p_page_component_map=>'23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(305594784278270798)
,p_plug_name=>unistr('N\00E3o dispon\00EDvel')
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--noBorder:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>140
,p_include_in_reg_disp_sel_yn=>'Y'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div align="center">',
'<script src="https://cdn.lordicon.com/xdjxvujz.js"></script>',
'<lord-icon',
'    src="https://cdn.lordicon.com/opcbeisv.json"',
'    trigger="hover"',
'    colors="primary:#CE1D1D,secondary:#121331"',
'    style="width:250px;height:250px">',
'</lord-icon>',
'</div>',
unistr('<h1 align="center">&P15_TIPO_SERVICO. n\00E3o dispon\00EDvel</h1>'),
unistr('<p align="center">&P15_TIPO_SERVICO. n\00E3o dispon\00EDvel no hor\00E1rio solicitado para o plano contratado.</p>')))
,p_plug_display_condition_type=>'FUNCTION_BODY'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    V_AUX NUMBER;',
'BEGIN',
unistr('    IF :P15_TIPO_SERVICO = ''Orienta\00E7\00E3o de Sa\00FAde Online'' THEN'),
'        SELECT COUNT(1)',
'          INTO V_AUX',
'          FROM VW_CONTRATO_TELEMEDICINA',
'         WHERE ID_CONTRATO_PLANO = :GLOBAL_ID_CONTRATO_PLANO;',
'',
'        IF V_AUX > 0 THEN',
'            RETURN FALSE;',
'        ELSE',
'            RETURN TRUE;',
'        END IF;',
'',
'    ELSIF :P15_TIPO_SERVICO = ''Psicologia On-line'' THEN -- alterado nome demanda_38233	',
'        SELECT COUNT(1)',
'          INTO V_AUX',
'          FROM VW_CONTRATO_TELEPSICOLOGIA',
'         WHERE ID_CONTRATO_PLANO = :GLOBAL_ID_CONTRATO_PLANO;',
'',
'        IF V_AUX > 0 THEN',
'            RETURN FALSE;',
'        ELSE',
'            RETURN TRUE;',
'        END IF;',
'',
'    ELSIF :P15_TIPO_SERVICO = ''Apoio Emocional'' THEN -- demanda_38233',
'        SELECT COUNT(1)',
'          INTO V_AUX',
'          FROM VW_CONTRATO_APOIO_EMOCIONAL',
'         WHERE ID_CONTRATO_PLANO = :GLOBAL_ID_CONTRATO_PLANO;',
'',
'        IF V_AUX > 0 THEN',
'            RETURN FALSE;',
'        ELSE',
'            RETURN TRUE;',
'        END IF;   ',
'    END IF;',
'END;'))
,p_plug_display_when_cond2=>'PLSQL'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(593404273646361312)
,p_plug_name=>'&P15_TIPO_SERVICO.'
,p_region_name=>'RegionOrientacaoSaude'
,p_region_template_options=>'#DEFAULT#:t-Region--stacked:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_location=>null
,p_plug_display_condition_type=>'FUNCTION_BODY'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    V_AUX NUMBER;',
'BEGIN',
unistr('    IF :P15_TIPO_SERVICO = ''Orienta\00E7\00E3o de Sa\00FAde Online'' THEN'),
'        SELECT COUNT(1)',
'          INTO V_AUX',
'          FROM VW_CONTRATO_TELEMEDICINA',
'         WHERE ID_CONTRATO_PLANO = :GLOBAL_ID_CONTRATO_PLANO;',
'',
'        IF V_AUX > 0 THEN',
'            RETURN TRUE;',
'        ELSE',
'            RETURN FALSE;',
'        END IF;',
'',
unistr('-- NECESSARIO ACRESCENTAR O TIPO DE SERVI\00C7O Psicologia On-line. DEMANDA 41693 MATHEUS MACEDO'),
unistr('    ELSIF :P15_TIPO_SERVICO IN (''Orienta\00E7\00E3o de Sa\00FAde Online e Apoio Emocional'', ''Psicologia On-line'') THEN -- alterado nome demanda_38233'),
'        SELECT COUNT(1)',
'          INTO V_AUX',
'          FROM VW_CONTRATO_TELEPSICOLOGIA',
'         WHERE ID_CONTRATO_PLANO = :GLOBAL_ID_CONTRATO_PLANO;',
'',
'        IF V_AUX > 0 THEN',
'            RETURN TRUE;',
'        ELSE',
'            RETURN FALSE;',
'        END IF;',
'',
'    ELSIF :P15_TIPO_SERVICO = ''Apoio Emocional'' THEN -- DEMANDA_38233',
'        SELECT COUNT(1)',
'          INTO V_AUX',
'          FROM VW_CONTRATO_APOIO_EMOCIONAL',
'         WHERE ID_CONTRATO_PLANO = :GLOBAL_ID_CONTRATO_PLANO;',
'',
'        IF V_AUX > 0 THEN',
'            RETURN TRUE;',
'        ELSE',
'            RETURN FALSE;',
'        END IF;  ',
'    ELSIF :P15_TIPO_SERVICO = ''Apoio Nutri Online'' THEN -- DEMANDA_38233',
'        SELECT COUNT(1)',
'          INTO V_AUX',
'          FROM VW_CONTRATO_APOIO_NUTRI',
'         WHERE ID_CONTRATO_PLANO = :GLOBAL_ID_CONTRATO_PLANO;',
'',
'        IF V_AUX > 0 THEN',
'            RETURN TRUE;',
'        ELSE',
'            RETURN FALSE;',
'        END IF;          ',
'    END IF;',
'END;'))
,p_plug_display_when_cond2=>'PLSQL'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'TEXT',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(231770687057476921)
,p_plug_name=>'buttons'
,p_parent_plug_id=>wwv_flow_imp.id(593404273646361312)
,p_plug_display_sequence=>40
,p_plug_display_point=>'SUB_REGIONS'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(591947737403520146)
,p_plug_name=>unistr('Para melhor atend\00EA-lo,<br>precisamos de algumas informa\00E7\00F5es.')
,p_region_name=>'subTitle'
,p_parent_plug_id=>wwv_flow_imp.id(593404273646361312)
,p_region_template_options=>'#DEFAULT#:t-Region--textContent:t-Region--scrollBody:margin-top-md'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_plug_display_point=>'SUB_REGIONS'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="centered-text">',
'    <br><br>',
unistr('    <h2><b>Podemos come\00E7ar?</b></h2>'),
'    <br><br>',
'</div>'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(238712892689298221)
,p_plug_name=>'card'
,p_parent_plug_id=>wwv_flow_imp.id(591947737403520146)
,p_region_template_options=>'#DEFAULT#'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401048498139715723)
,p_plug_display_sequence=>20
,p_plug_display_point=>'SUB_REGIONS'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''<div align="center"> ',
'            <img src="#APP_FILES#icone-telefone.svg" height="auto" width="60px">',
'            <h2 class="t-texto-card"> Atendimento por telefone </h2>',
'        </div>'' AS "BODY",',
'       ''javascript:fncTelefone_2();'' AS "ACTION"',
'  FROM DUAL',
'UNION ALL  ',
'SELECT ''<div align="center"> ',
'            <img src="#APP_FILES#icone-videochamada.svg" height="auto" width="60px">',
unistr('            <h2 class="t-texto-card"> Atendimento por v\00EDdeochamada </h2>'),
'        </div>'' AS "BODY",',
'       :P15_URL_98 AS "ACTION"',
'  FROM DUAL'))
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_CARDS'
,p_plug_query_num_rows_type=>'SCROLL'
,p_show_total_row_count=>false
,p_plug_display_condition_type=>'NEVER'
);
wwv_flow_imp_page.create_card(
 p_id=>wwv_flow_imp.id(200014768904750931)
,p_region_id=>wwv_flow_imp.id(238712892689298221)
,p_layout_type=>'GRID'
,p_grid_column_count=>2
,p_title_adv_formatting=>false
,p_sub_title_adv_formatting=>false
,p_body_adv_formatting=>true
,p_body_html_expr=>'&BODY!RAW.'
,p_second_body_adv_formatting=>false
,p_media_adv_formatting=>false
);
wwv_flow_imp_page.create_card_action(
 p_id=>wwv_flow_imp.id(200015249038750932)
,p_card_id=>wwv_flow_imp.id(200014768904750931)
,p_action_type=>'FULL_CARD'
,p_display_sequence=>10
,p_link_target_type=>'REDIRECT_URL'
,p_link_target=>'&ACTION.'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(231770915758476923)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(231770687057476921)
,p_button_name=>'BTN_NAO'
,p_button_static_id=>'btn_nao'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(401137767114715783)
,p_button_image_alt=>unistr('N\00C3O')
,p_grid_new_row=>'Y'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(231770821533476922)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(231770687057476921)
,p_button_name=>'BTN_SIM'
,p_button_static_id=>'btn_sim'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(401137767114715783)
,p_button_image_alt=>'SIM'
,p_grid_new_row=>'N'
,p_grid_new_column=>'Y'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(231770957424476924)
,p_branch_name=>'Go to page 98'
,p_branch_action=>'f?p=&APP_ID.:98:&SESSION.::&DEBUG.:98:P98_TIPO_SERVICO:&P15_TIPO_SERVICO.'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(231770821533476922)
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(231767336374476888)
,p_name=>'P15_TIPO_SERVICO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(593404273646361312)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(238716183247298266)
,p_name=>'P15_URL_98'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(238712892689298221)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(200016403055750941)
,p_process_sequence=>20
,p_process_point=>'AFTER_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_GERAR_URL'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
':P15_URL_98 := APEX_PAGE.GET_URL (P_APPLICATION => :APP_ID,',
'                                  P_PAGE        => 98,',
'                                  P_ITEMS       => ''P98_TIPO_SERVICO'',',
'                                  P_VALUES      => ''&P15_TIPO_SERVICO.'');'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>80883969852708758
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(231771073800476925)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close dialog'
,p_attribute_02=>'N'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(231770915758476923)
,p_internal_uid=>112638640597434742
);
wwv_flow_imp.component_end;
end;
/
