prompt --application/pages/page_00107
begin
--   Manifest
--     PAGE: 00107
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
 p_id=>107
,p_name=>unistr('Telemedicina - Podemos come\00E7ar')
,p_alias=>unistr('TELEMEDICINA-PODEMOS-COME\00C7AR')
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
,p_javascript_code_onload=>wwv_flow_string.join(wwv_flow_t_varchar2(
'validateBrowser();',
'$(''.ui-button'').hide();'))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#btn_no{',
'    display: inline-block;',
'    margin: 10px;',
unistr('    font-size: 18px; /* Aumentar tamanho do texto dos bot\00F5es */'),
'    background-color: #000000;',
'}',
'#btn_yes {',
'    display: inline-block;',
'    margin: 10px;',
unistr('    font-size: 18px; /* Aumentar tamanho do texto dos bot\00F5es */'),
'}',
'',
'.t-Dialog-body {',
'    text-align: center;',
'    display: flex;',
'    justify-content: center;',
'    align-items: center;',
'    height: 100%;',
'}',
'',
'.t-Dialog-region {',
'    max-width: 600px; ',
'    width: 100%;',
'}',
''))
,p_step_template=>wwv_flow_imp.id(251255879017003865)
,p_page_template_options=>'#DEFAULT#'
,p_dialog_height=>'800'
,p_dialog_width=>'1200'
,p_dialog_chained=>'N'
,p_page_component_map=>'17'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(709256602744736833)
,p_plug_name=>'body'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>20
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'TEXT',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(218182567680490015)
,p_plug_name=>'Texto'
,p_parent_plug_id=>wwv_flow_imp.id(709256602744736833)
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>30
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div style="text-align: center; font-weight: bold; font-size: 15px; margin-top: 30px;">',
unistr('    Para um melhor atendimento precisamos de algumas informa\00E7\00F5es'),
'</div>',
'<div style="text-align: center; font-size: 28px; font-weight: bold; margin-top: 20px;">',
unistr('    Podemos come\00E7ar?'),
'</div>',
'',
''))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(218182912963490018)
,p_plug_name=>unistr('Bot\00F5es')
,p_parent_plug_id=>wwv_flow_imp.id(218182567680490015)
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_location=>null
,p_plug_header=>'<br><br><br><br>'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(218182685779490016)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(218182912963490018)
,p_button_name=>unistr('N\00C3O')
,p_button_static_id=>'btn_no'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(401137767114715783)
,p_button_image_alt=>unistr('N\00E3o')
,p_warn_on_unsaved_changes=>null
,p_button_css_classes=>'<div style="text-align: center; margin-top: 20px;"> </div>'
,p_grid_new_row=>'Y'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(218182794993490017)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(218182912963490018)
,p_button_name=>'SIM'
,p_button_static_id=>'btn_yes'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(401137767114715783)
,p_button_image_alt=>'Sim'
,p_button_redirect_url=>'f?p=&APP_ID.:15:&SESSION.::&DEBUG.:15:P15_TIPO_SERVICO:&P107_TIPO_SERVICO.'
,p_button_css_classes=>'<div style="text-align: center; margin-top: 20px;"> </div>'
,p_grid_new_row=>'N'
,p_grid_new_column=>'Y'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(218183223821490021)
,p_name=>'P107_TIPO_SERVICO'
,p_item_sequence=>30
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(218182946069490019)
,p_name=>'close_dialog'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(218182685779490016)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(218183097012490020)
,p_event_id=>wwv_flow_imp.id(218182946069490019)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_DIALOG_CLOSE'
);
wwv_flow_imp.component_end;
end;
/
