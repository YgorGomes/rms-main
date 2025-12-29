prompt --application/pages/page_00108
begin
--   Manifest
--     PAGE: 00108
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
 p_id=>108
,p_name=>'Telemedicina24H'
,p_alias=>'TELEMEDICINA24H'
,p_page_mode=>'MODAL'
,p_step_title=>unistr('Consulta M\00E9dica Online 24H')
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
'    if(userAgent.match(/chrome|chromium|crios/i)){',
'            browserName = "chrome";',
'    }else if(userAgent.match(/firefox|fxios/i)){',
'            browserName = "firefox";',
'    }  else if(userAgent.match(/safari/i)){',
'            browserName = "safari";',
'    }else if(userAgent.match(/opr//i)){',
'            browserName = "opera";',
'    } else if(userAgent.match(/edg/i)){',
'            browserName = "edge";',
'    }else{',
'            browserName="No browser detection";',
'    }',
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
'#subTitle_heading {',
'    width: 60%;',
'    display: flex;',
'    flex-direction: column;',
'    margin-left: 28rem;',
'}',
'',
'.centered-text {',
'  text-align: center;',
'}',
'',
'#tituloPagina{',
'    text-align: center;',
'}',
'',
'#btn_clinico, #btn_pediatria, #btn_clinico_doc24, #btn_pediatria_doc24{',
'    width: 21rem;',
'    height: 4rem;',
'    font-size: 20px;',
'}',
'',
'.buttons-region, .buttons-region-doc24{',
'    display: flex;',
'    flex-direction: column;',
'    align-items: center;',
'}',
'',
'/*',
'.a-CardView-fullLink {',
'     border-radius: 10px !important;',
'}',
'',
'.a-CardView {',
'     border-radius: 10px !important;',
'}',
'',
'.t-texto-card {',
'    color: #2fb12b !important;',
'    font-family: ''Ubuntu'', sans-serif !important;',
'    font-weight: 700 !important;',
'}*/'))
,p_step_template=>wwv_flow_imp.id(251255879017003865)
,p_page_template_options=>'#DEFAULT#'
,p_dialog_height=>'800'
,p_dialog_width=>'1200'
,p_page_component_map=>'17'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(832070784162918083)
,p_plug_name=>'Atendimento - Telemedicina24H'
,p_region_name=>'tituloPagina'
,p_plug_display_sequence=>20
,p_location=>null
,p_ai_enabled=>false
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'TEXT',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(830614247920076917)
,p_plug_name=>'Escolha o atendimento'
,p_region_name=>'subTitle'
,p_parent_plug_id=>wwv_flow_imp.id(832070784162918083)
,p_plug_display_sequence=>1
,p_plug_display_point=>'SUB_REGIONS'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="centered-text">',
'    <h1><b>Escolha um tipo de atendimento.</b></h1>',
'    <br><br>',
unistr('    <h2><b>Podemos come\00E7ar?</b></h2>'),
'    <br><br>',
'</div>'))
,p_ai_enabled=>false
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(158512263537174486)
,p_plug_name=>'buttons-doc24'
,p_parent_plug_id=>wwv_flow_imp.id(830614247920076917)
,p_plug_display_sequence=>30
,p_plug_grid_column_css_classes=>'buttons-region-doc24'
,p_plug_display_point=>'SUB_REGIONS'
,p_location=>null
,p_plug_display_condition_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_plug_display_when_condition=>'GLOBAL_FORNECEDOR_TELE24H'
,p_plug_display_when_cond2=>'DOC24'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(403777586698060542)
,p_plug_name=>'buttons'
,p_parent_plug_id=>wwv_flow_imp.id(830614247920076917)
,p_plug_display_sequence=>20
,p_plug_grid_column_css_classes=>'buttons-region'
,p_plug_display_point=>'SUB_REGIONS'
,p_location=>null
,p_plug_display_condition_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_plug_display_when_condition=>'GLOBAL_FORNECEDOR_TELE24H'
,p_plug_display_when_cond2=>'BRTELE'
,p_ai_enabled=>false
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(158294377199310688)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(403777586698060542)
,p_button_name=>'BTN_PLANTAO_MEDICO'
,p_button_static_id=>'btn_clinico'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(401137767114715783)
,p_button_image_alt=>unistr('Plant\00E3o M\00E9dico 24h')
,p_button_redirect_url=>'f?p=&APP_ID.:6:&SESSION.::&DEBUG.:6:P6_REQUEST,P6_TIPO_ATENDIMENTO:TELEMEDICINA24H,C'
,p_grid_new_row=>'Y'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(158512423492174487)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(158512263537174486)
,p_button_name=>'BTN_CLINICO_DOC24'
,p_button_static_id=>'btn_clinico_doc24'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(401137767114715783)
,p_button_image_alt=>'Clinico Geral'
,p_button_redirect_url=>'f?p=&APP_ID.:6:&SESSION.::&DEBUG.:6:P6_REQUEST,P6_TIPO_ATENDIMENTO:TELEMEDICINA24H,C'
,p_grid_new_row=>'Y'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(158512515994174488)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(158512263537174486)
,p_button_name=>'BTN_PEDIATRIA_DOC24'
,p_button_static_id=>'btn_pediatria_doc24'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(401137767114715783)
,p_button_image_alt=>'Pediatria'
,p_button_redirect_url=>'f?p=&APP_ID.:6:&SESSION.::&DEBUG.:6:P6_REQUEST,P6_TIPO_ATENDIMENTO:TELEMEDICINA24H,P'
,p_grid_new_row=>'N'
,p_grid_new_column=>'Y'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(158293974903310690)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(403777586698060542)
,p_button_name=>'BTN_PLANTAO_PEDIATRIA'
,p_button_static_id=>'btn_pediatria'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(401137767114715783)
,p_button_image_alt=>unistr('Plant\00E3o Pediatria')
,p_button_redirect_url=>'f?p=&APP_ID.:6:&SESSION.::&DEBUG.:6:P6_REQUEST,P6_TIPO_ATENDIMENTO:TELEMEDICINA24H,P'
,p_grid_new_row=>'N'
,p_grid_new_column=>'Y'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(158512744871174491)
,p_name=>'P108_ID_MODALIDADE'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(832070784162918083)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(158514020961174503)
,p_name=>'P108_TIPO_ATENDIMENTO'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(832070784162918083)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(302424988115914628)
,p_name=>'P108_ID_BENEFICIARIO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(832070784162918083)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
,p_ai_enabled=>false
);
wwv_flow_imp.component_end;
end;
/
