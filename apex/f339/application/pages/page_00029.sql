prompt --application/pages/page_00029
begin
--   Manifest
--     PAGE: 00029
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
 p_id=>29
,p_name=>'copia pagina 9'
,p_alias=>'COPIA-PAGINA-9'
,p_page_mode=>'MODAL'
,p_step_title=>'copia pagina 9'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function fncReturnValue(){',
'    ',
' Swal.fire({',
'  title: ''<div class="valorRedeMais"> Valor PNB &P9_DSP_VALOR_REDEMAIS.</div> <p> <div class="valorPrecoComum"> Valor Comum &nbsp;&nbsp; <strike>&P9_DSP_VALOR_COMUM.</strike></div>'',',
'  icon: ''success'',',
'  html: ''<div class="infoCentralLabel" id="infoCentralLabel"> Central de Atendimento</div>'' +',
'        ''<div class="infoCentralValor" id="infoCentralValor"> &GLOBAL_TELEFONE_CENTRAL.</div>'',',
'  showCloseButton: true,',
'  showCancelButton: true,',
'  cancelButtonText: ''Solicitar Agendamento'',',
'  focusConfirm: false,',
'  confirmButtonText: ''Fale pelo WhatsApp'',',
'  confirmButtonColor: ''#3BAA2C''',
'    }).then((result) => { ',
'     ',
'     if (result.value) {',
'                        window.open("http://wppredirect.tk/go/?p=5511976920714&m=Ol%C3%A1,%20meu%20nome%20%C3%A9%20&GLOBAL_NOME_USUARIO.%20e%20gostaria%20de%20solicitar%20um%20agendamento%20de%20&P9_DSP_CATEGORIA_ESPECIALIDADE.%20para%20a%20especiali'
||'dade%20&P9_DSP_ESPECIALIDADE.%20no%20credenciado(a)%20&P9_DSP_RAZAO_SOCIAL..");',
'                       }  else if (result.dismiss === Swal.DismissReason.cancel) {',
'                                                                                   apex.submit(''requestSolicitacao'');',
'                                                                                  }',
'                         ',
'                         })',
'',
'    ',
'}'))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.t-Form-fieldContainer--floatingLabel .t-Form-inputContainer .apex-item-display-only {',
'    border-style: dashed;',
'    color: #1b3c85;',
'    border-color: transparent;',
'    background-color: transparent;',
'    font-weight: 700;',
'    line-height: 24px;',
'}'))
,p_step_template=>wwv_flow_imp.id(401043125721715713)
,p_page_template_options=>'#DEFAULT#'
,p_dialog_height=>'500'
,p_dialog_width=>'1000'
,p_page_component_map=>'17'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(439061534534390161)
,p_plug_name=>unistr('Informa\00E7\00F5es do Local')
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--stacked:t-Region--scrollBody:t-Form--xlarge:t-Form--stretchInputs'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(439064445335390190)
,p_plug_name=>'LinkAcesso'
,p_parent_plug_id=>wwv_flow_imp.id(439061534534390161)
,p_region_template_options=>'#DEFAULT#:t-Region--showIcon:t-Region--removeHeader:t-Region--textContent:t-Region--scrollBody:margin-top-md'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>40
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<!doctype html>',
'<html lang="pt-BR">',
'  <body>  ',
'    <p id="BotaoWhatss" style"width:200px; text-align:center;">    ',
'	  <a href=''http://wppredirect.tk/go/?p=5511976920714&m=Ol%C3%A1,%20meu%20nome%20%C3%A9%20&GLOBAL_NOME_USUARIO.%20e%20gostaria%20de%20marcar%20o%20exame/especialidade%20&P29_DSP_ESPECIALIDADE.%20no%20local%20&P29_DSP_RAZAO_SOCIAL.'' target=_blank">',
'          <img src="#APP_IMAGES#botao-zap.png">',
'      </a>',
'	</p>',
' </body>',
'</html>'))
,p_plug_display_condition_type=>'NEVER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_plug_comment=>unistr('<a href=''https://api.whatsapp.com/send?phone=5513997091177&text=Ol\00E1, meu nome \00E9 &GLOBAL_NOME_USUARIO. e gostaria de marcar o procedimento &P9_DSP_ESPECIALIDADE. no local &P9_DSP_RAZAO_SOCIAL.''>')
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(439065046174390196)
,p_plug_name=>'Card'
,p_region_name=>'RegionVisualizarPreco'
,p_parent_plug_id=>wwv_flow_imp.id(439061534534390161)
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--textContent:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>20
,p_plug_display_point=>'SUB_REGIONS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_plug_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<html lang="pt-BR">',
'  <head>',
'    <title>ValoresCard</title>',
'',
'    <style>',
'#DIVButton {',
'    display: inline-block;',
'    background-color: #0065b7;',
'    border: transparent;',
'    color: #FFFFFF;',
'    font-size: 14px;',
'    vertical-align: middle;',
'    width: 150px;',
'    height: 50px;',
'    border-radius: 50px;',
'}',
'',
'#DIVValor {',
'    text-align: center;',
'    margin-top: 20px;',
'    margin-bottom: 15px;',
'    font-size: 20px;',
'    font-weight: 700;',
'}',
'',
'      .tabela1 #cardMais1 {             ',
'        border-collapse: unset;',
'        border: transparent;',
'        padding: 70px;',
'        padding-top: 0;',
'        padding-bottom: 0;',
'      } ',
'',
'      .tabela1 #cardMais2 {             ',
'        border-collapse: unset;',
'        border: transparent;',
'      } ',
'',
'',
'      .tabela1 hr{',
'        border: transparent;',
'      }',
'     ',
'.ImgRedeMais {',
'    border: 0;',
'    margin-bottom: 7%;',
'    margin-left: -3%;',
'}',
'',
'',
'    </style>',
' </head>',
'  ',
'<body>',
'   ',
'        <table style="height:15%; width:100%; padding: 100px; padding-top: 0px; padding-bottom: 0px; magin-bottom: 5px; ">',
'            <tr class="tabela1">',
'                <td id="cardMais1"  style="width: 25%; text-align:center; border-style:groove; border-width: 2px; border-radius: 8px;   font-family: ''Segoe UI'', Tahoma, Geneva, Verdana, sans-serif;">',
unistr('                  <div class="dspLabelPrecoRedeMais" style="text-align: center; color: #0065b7; margin-top:20px; margin-bottom:15px; font-size: 20px; font-weight: 500;"> Mais Sa\00FAde'),
'                  </div>  ',
'                  <!-- <img class="ImgRedeMais" src="#APP_IMAGES#log-laranja1.png"> -->',
'                    <hr>                ',
'                    ',
'                    <!-- <button id="DIVButton" class="visualizarPreco" type="button" onclick="visualizarPreco()">',
'                        Visualizar',
'                    </button>     -->',
'                    <div id="DIVValor" class="ValorRedeMais" style="color: #0065b7;">&P9_DSP_VALOR_REDEMAIS.</div>',
'                </td>',
'                <td id="cardMais2" style="width: 25%; text-align:center; border-style:groove; border-width: 2px; border-radius: 8px; color:#000000; font-family: ''Segoe UI'', Tahoma, Geneva, Verdana, sans-serif;">',
unistr('                    <div class="dspLabelPrecoComum" style="text-align: center; margin-top:20px; margin-bottom:25px; font-size: 20px; font-weight: 500;"> Pre\00E7o Comum'),
'                    </div>',
'                    <hr>',
'',
'                    <div class="dspValorPrecoComum" style="text-align: center; margin-top:20px; margin-bottom:15px; font-size: 14px; font-weight: 700;">',
'                        &P9_DSP_VALOR_COMUM.',
'                    </div>',
'                </td>',
'            </tr>',
'        </table>',
'',
'<script>',
'  function visualizarPreco(){',
'    ',
'    var divDado = document.getElementById("DIVValor");',
'    var divBotao = document.getElementById("DIVButton");',
'    divDado.style.display = "block";',
'    divBotao.style.display = "none";',
'    ',
'    //apex.submit(''capturarLEAD'');',
'     ',
'  }',
'  </script>',
' </body>',
'</html>'))
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(439511262368651166)
,p_plug_name=>unistr('Especifica\00E7\00F5es do Local')
,p_region_name=>'Especificacao'
,p_parent_plug_id=>wwv_flow_imp.id(439061534534390161)
,p_region_template_options=>'#DEFAULT#:t-Region--stacked:t-Region--scrollBody:margin-bottom-none'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_display_condition_type=>'NEVER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(479877026911971913)
,p_plug_name=>'Botton'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401049327609715723)
,p_plug_display_sequence=>40
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_display_condition_type=>'NEVER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(390467852857350209)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(439065046174390196)
,p_button_name=>'btnVisualizarPreco'
,p_button_static_id=>'btnVisualizarPreco'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--large'
,p_button_template_id=>wwv_flow_imp.id(401137767114715783)
,p_button_is_hot=>'Y'
,p_button_image_alt=>unistr('Visualizar Pre\00E7o')
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'LEFT'
,p_button_redirect_url=>'javascript:fncReturnValue();'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(390471275075350213)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(479877026911971913)
,p_button_name=>'Voltar'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--iconLeft:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Voltar'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'LEFT'
,p_warn_on_unsaved_changes=>null
,p_icon_css_classes=>'fa-arrow-left'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(390472666147350221)
,p_branch_name=>'BTN_NOVA_SOLICITACAO'
,p_branch_action=>'f?p=&APP_ID.:4:&SESSION.::&DEBUG.:RP,4:P4_ID_PRESTADOR,P4_ID_PRESTADOR_ESPECIALIDADE:&P29_ID_PRESTADOR.,&P29_ID_PRESTADOR_ESPECIALIDADE.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_branch_condition_type=>'REQUEST_EQUALS_CONDITION'
,p_branch_condition=>'requestSolicitacao'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(390464458256350200)
,p_name=>'P29_DSP_RAZAO_SOCIAL'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(439061534534390161)
,p_prompt=>unistr('Raz\00E3o Social')
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT PRSE.DESCRICAO||'' ''||NVL(PRES.NOME_FANTASIA,PRES.RAZAO_SOCIAL) RAZAO_SOCIAL',
'  FROM RMS_PRESTADOR          PRES,',
'       RMS_PRESTADOR_SEGMENTO PRSE',
' WHERE PRSE.ID = PRES.ID_PRESTADOR_SEGMENTO',
'   AND PRES.ID = :P29_ID_PRESTADOR;'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--stretchInputs:t-Form-fieldContainer--xlarge'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(390464897307350202)
,p_name=>'P29_DSP_ESPECIALIDADE'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(439061534534390161)
,p_prompt=>'Especialidade'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT NOME',
'  FROM RMS_ESPECIALIDADE',
' WHERE ID = :P29_ID_ESPECIALIDADE'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(390465211944350202)
,p_name=>'P29_FORMA_PAGTO'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(439061534534390161)
,p_prompt=>'Forma de Pagamento aceita pelo Local'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT FORMA_PAGAMENTO',
'  FROM RMS_PRESTADOR',
' WHERE ID = :P29_ID_PRESTADOR;'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_CHECKBOX'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT DESCRICAO, ID',
'  FROM RMS_FORMA_PAGAMENTO',
' WHERE STATUS = ''A'''))
,p_read_only_when_type=>'ALWAYS'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--xlarge'
,p_lov_display_extra=>'YES'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '3')).to_clob
,p_multi_value_type=>'SEPARATED'
,p_multi_value_separator=>':'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(390465632918350203)
,p_name=>'P29_ACESSIBILIDADE'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(439061534534390161)
,p_prompt=>'Acessibilidade?'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT CASE WHEN ACESSIBILIDADE = ''S'' THEN ''Sim''',
unistr('                                      ELSE ''N\00E3o'''),
'        END',
'  FROM RMS_PRESTADOR',
' WHERE ID = :P29_ID_PRESTADOR;'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--xlarge'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(390466044396350203)
,p_name=>'P29_ESTACIONAMENTO'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(439061534534390161)
,p_prompt=>'Estacionamento?'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT CASE WHEN ESTACIONAMENTO = ''S'' THEN ''Sim''',
unistr('                                      ELSE ''N\00E3o'''),
'        END',
'  FROM RMS_PRESTADOR',
' WHERE ID = :P29_ID_PRESTADOR;'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--xlarge'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'N',
  'show_line_breaks', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(390466448510350204)
,p_name=>'P29_REALIZA_EXAME'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(439061534534390161)
,p_prompt=>'Realiza Exames no Local?'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT CASE WHEN REALIZA_EXAME = ''S'' THEN ''Sim''',
unistr('                                     ELSE ''N\00E3o'''),
'        END',
'  FROM RMS_PRESTADOR',
' WHERE ID = :P29_ID_PRESTADOR;'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--xlarge'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(390466820088350204)
,p_name=>'P29_DSP_CATEGORIA_ESPECIALIDADE'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(439061534534390161)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ESCA.DESCRICAO',
'  FROM RMS_ESPECIALIDADE           ESPE,',
'       RMS_ESPECIALIDADE_CATEGORIA ESCA',
' WHERE ESCA.ID = ESPE.ID_ESPECIALIDADE_CATEGORIA',
'   AND ESPE.ID = :P29_ID_ESPECIALIDADE'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(390468235494350210)
,p_name=>'P29_DSP_VALOR_REDEMAIS'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(439065046174390196)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''R$ ''||FNC_MASCARA_MONETARIA(VLR_CLINICA_REDEMAIS)',
'  FROM RMS_PRESTADOR_ESPECIALIDADE',
' WHERE ID_ESPECIALIDADE = :P29_ID_ESPECIALIDADE',
'   AND ID_PRESTADOR     = :P29_ID_PRESTADOR'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(390468606382350211)
,p_name=>'P29_DSP_VALOR_COMUM'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(439065046174390196)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''R$ ''||FNC_MASCARA_MONETARIA(VLR_CLINICA)',
'  FROM RMS_PRESTADOR_ESPECIALIDADE',
' WHERE ID_ESPECIALIDADE = :P29_ID_ESPECIALIDADE',
'   AND ID_PRESTADOR     = :P29_ID_PRESTADOR;'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(390469045131350211)
,p_name=>'P29_ID_PRESTADOR_ESPECIALIDADE'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(439065046174390196)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(390469445838350211)
,p_name=>'P29_ID_PRESTADOR'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(439065046174390196)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(390469888937350212)
,p_name=>'P29_ID_ESPECIALIDADE'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(439065046174390196)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(390470250615350212)
,p_name=>'P29_TIPO_SOLICITACAO'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(439065046174390196)
,p_display_as=>'NATIVE_HIDDEN'
,p_encrypt_session_state_yn=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(390471688532350218)
,p_name=>'AD_VOLTAR'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(390471275075350213)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(390472141528350219)
,p_event_id=>wwv_flow_imp.id(390471688532350218)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_DIALOG_CANCEL'
);
wwv_flow_imp.component_end;
end;
/
