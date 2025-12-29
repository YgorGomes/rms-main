prompt --application/pages/page_00118
begin
--   Manifest
--     PAGE: 00118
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
 p_id=>118
,p_name=>'RMS-PORTAL-BENE-ESQUECI-SENHA'
,p_alias=>'RMS-PORTAL-BENE-ESQUECI-SENHA'
,p_page_mode=>'MODAL'
,p_step_title=>'Esqueci minha senha'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function fncTelefone(){',
'  Swal.fire({icon: ''warning'',',
unistr('             title: ''Solicite o Atendimento pelo n\00FAmero &P9998_TELEFONE_0800.'','),
'             showConfirmButton: false,',
'             timer: 5000',
'           })',
'};',
'',
'function BtnWhats(){',
unistr(' var URL = "https://wa.me/5511983500126?text=Produto: Rede Mais Sa\00FAde | Solicita\00E7\00E3o: N\00E3o consegui acessar.";'),
' var win = window.open(URL, "_blank");',
'};',
'',
'function BtnWhats1(){',
unistr(' var URL = "https://wa.me/&P9998_TELEFONE_WHATS.?text=Produto: Rede Mais Sa\00FAde | Solicita\00E7\00E3o: N\00E3o consegui acessar.";'),
' var win = window.open(URL, "_blank");',
'};',
'',
'function fncTelefone_2(){',
'    ',
'    Swal.fire({',
'      title: ''<strong>Central de atendimento</strong>'',',
'      icon: ''warning'',',
'      html: ''<strong><h1>&P9998_TELEFONE_0800.</h1></strong>'',',
'      showCloseButton: true,',
'      showCancelButton: false,',
'      focusConfirm: false,',
'      confirmButtonText: ''Clique para ligar'',',
'      confirmButtonColor: ''#dc0000''',
'      }).then((result) => { ',
'     ',
'       if (result.value) { ',
'                           window.open("tel:&P9998_TELEFONE_0800.");',
'                           }                        ',
'                         })',
'   };'))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.enviar {',
'    font-size: 12px;',
'    font-weight: bold;',
'    text-align: center;',
'}',
'',
'.numero {',
'    font-size: 14px;',
'    font-weight: bold;',
'    text-align: center;',
'}',
'',
'.nao-conheco {',
'    font-size: 12px;',
'    font-style: italic;',
'    text-align: center;',
'}',
'',
'#btn_enviar {',
'    display: block;',
'    margin: 0 auto;',
'}'))
,p_step_template=>wwv_flow_imp.id(401043125721715713)
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(227784261746236111)
,p_plug_name=>'Esqueci a senha'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--noBorder:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>70
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="enviar">',
unistr('    Ao clicar no bot\00E3o ''Enviar'', voc\00EA receber\00E1 um link para redefini\00E7\00E3o de senha no WhatsApp:'),
'</div>',
'<div class="numero">',
'    &P118_WHATSAPP.',
'</div><br>'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(227785275447236121)
,p_plug_name=>'Aviso'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--removeHeader:t-Region--noBorder:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>100
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="nao-conheco">',
unistr('    Se este n\00FAmero n\00E3o for reconhecido ou voc\00EA n\00E3o tiver acesso a ele, entre em contato com nossa central de atendimento.'),
'</div>',
'<br>'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(233832687439132128)
,p_plug_name=>unistr('Bot\00F5es')
,p_parent_plug_id=>wwv_flow_imp.id(227785275447236121)
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401048254937715723)
,p_plug_display_sequence=>10
,p_plug_grid_column_span=>4
,p_plug_display_column=>5
,p_plug_display_point=>'SUB_REGIONS'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(233832092178132122)
,p_plug_name=>unistr('Espa\00E7amento')
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--removeHeader:t-Region--noBorder:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>110
,p_location=>null
,p_plug_source=>'<br><br><br>'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(233832380054132125)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(233832687439132128)
,p_button_name=>'Telefone'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--iconLeft:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Telefone'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'LEFT'
,p_button_redirect_url=>'javascript:fncTelefone_2();'
,p_icon_css_classes=>'fa-volume-control-phone'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(233832591732132127)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(233832687439132128)
,p_button_name=>'WhatsApp'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--iconLeft:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Whatsapp'
,p_button_position=>'BELOW_BOX'
,p_button_alignment=>'RIGHT'
,p_button_redirect_url=>'javascript:BtnWhats();'
,p_icon_css_classes=>'fa-phone'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(227785044143236119)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(227784261746236111)
,p_button_name=>'BTN_ENVIAR'
,p_button_static_id=>'btn_enviar'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--iconLeft:t-Button--hoverIconPush'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Enviar'
,p_button_position=>'BOTTOM'
,p_button_alignment=>'RIGHT'
,p_icon_css_classes=>'fa-send'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(227785447547236123)
,p_branch_name=>'ENVIAR'
,p_branch_action=>'f?p=&APP_ID.:9998:&SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(227785044143236119)
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(227784785089236116)
,p_name=>'P118_ID_CONTRATO_PLANO'
,p_item_sequence=>30
,p_item_default=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT COALESCE(TO_NUMBER(:P9997_ID_CONTRATO_PLANO), ',
'                (SELECT ID_CONTRATO_PLANO',
'                   FROM VW_BENEFICIARIO_PORTAL',
'                  WHERE CPF = REPLACE(REPLACE(:P9996_USUARIO, ''-'', ''''), ''.'', '''')',
'                    AND ID_CLIENTE_CONTRATO IN (SELECT ID_CLIENTE_CONTRATO',
'                                                  FROM TABLE(PKG_AUTENTICACAO_PORTAL.FNC_RET_CONTRATOS_ACESSOS(:APP_ID)))',
'                  FETCH FIRST 1 ROWS ONLY)) AS VALOR',
'  FROM DUAL;',
''))
,p_item_default_type=>'SQL_QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(227784888511236117)
,p_name=>'P118_WHATSAPP'
,p_item_sequence=>50
,p_item_default=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''XX-XXXXX-'' || SUBSTR(REGEXP_REPLACE(whatsapp, ''\D'', ''''), -4)',
'FROM rms_cliente_beneficiario',
'WHERE CPF = REPLACE(REPLACE(:P9996_USUARIO, ''.'', ''''), ''-'', '''')',
'AND (',
'    (:P9997_ID_CONTRATO_PLANO IS NOT NULL AND ID = :P9997_ID_CONTRATO_PLANO)',
'    OR',
'    (:P9997_ID_CONTRATO_PLANO IS NULL AND ID_CONTRATO_PLANO = :P118_ID_CONTRATO_PLANO)',
');'))
,p_item_default_type=>'SQL_QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(233830481147132106)
,p_name=>'P118_ID_CLIENTE_BENEFICIARIO'
,p_item_sequence=>60
,p_item_default=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ID ',
'FROM RMS_CLIENTE_BENEFICIARIO',
'WHERE CPF = REPLACE(REPLACE(:P9996_USUARIO,''-''),''.'')',
'AND ID_CONTRATO_PLANO = :P118_ID_CONTRATO_PLANO'))
,p_item_default_type=>'SQL_QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(227785367283236122)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'ENVIAR_OLD'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'',
'    V_VALIDA_TOKEN NUMBER := 0;',
'    V_ID_CONTRATO_PLANO NUMBER;',
'',
'BEGIN',
'',
'    IF(:P9997_ID_CONTRATO_PLANO IS NOT NULL) THEN',
'        V_ID_CONTRATO_PLANO := :P9997_ID_CONTRATO_PLANO;',
'    ELSE',
'        V_ID_CONTRATO_PLANO := :P118_ID_CLIENTE_BENEFICIARIO;',
'    END IF;',
'',
unistr('    --VERIFICA SE J\00C1 EXISTE TOKEN PARA O BENEFICIARIO'),
'    SELECT ',
'        COUNT(*)',
'    INTO V_VALIDA_TOKEN',
'    FROM RMS_TOKEN_SENHA',
'    WHERE CPF_BENEFICIARIO = REPLACE(REPLACE(:P9996_USUARIO,''-''),''.'')',
'    AND UTILIZADO = 0;',
'',
'    --VALIDA O TOKEN',
'    IF(V_VALIDA_TOKEN >= 1) THEN',
'        ',
'        apex_error.add_error (',
unistr('        p_message          => ''J\00E1 existe um token ativo. Por favor, verifique o c\00F3digo enviado via WhatsApp. '''),
unistr('            || ''Se n\00E3o recebeu, entre em contato com nossa Central de Atendimento.'','),
'        p_display_location => apex_error.c_inline_in_notification );',
'',
'    ELSE',
'        ',
'        --RAISE_APPLICATION_ERROR(-20001, ''V_ID_CONTRATO_PLANO: '' || V_ID_CONTRATO_PLANO ||',
'        --    '' - CPF: '' || REPLACE(REPLACE(:P9996_USUARIO, ''.'', ''''), ''-'', '''') || '' - '' || :P9998_DSP_NOME);',
'        ',
'        PRC_RMS_TOKEN_SENHA(',
'            P_ID_CLIENTE_BENEFICIARIO => V_ID_CONTRATO_PLANO,',
'            P_CPF                     => REPLACE(REPLACE(:P9996_USUARIO, ''.'', ''''), ''-'', ''''),',
'            P_NOME                    => :P9998_DSP_NOME);',
'',
'    END IF;',
'',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_type=>'NEVER'
,p_internal_uid=>108652934080193939
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(233831585226132117)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'ENVIAR'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    V_VALIDA_TOKEN NUMBER := 0;',
'    V_ID_CONTRATO_PLANO NUMBER;',
'    V_TOKEN NUMBER;',
'    V_URL VARCHAR2(4000) := FNC_BUSCA_INSTANCIA;',
'    V_WHATSAPP VARCHAR2(15);',
'    V_NOME VARCHAR2(50);',
'    V_ID_WHATS VARCHAR2(15);',
'    V_WHATS_ENVIO VARCHAR2(50);',
'    V_TEMPLATE VARCHAR2(20);',
'    V_PARAMETRO VARCHAR2(4000);',
'BEGIN',
'',
'    IF(:P9997_ID_CONTRATO_PLANO IS NOT NULL) THEN',
'        V_ID_CONTRATO_PLANO := :P9997_ID_CONTRATO_PLANO;',
'    ELSE',
'        V_ID_CONTRATO_PLANO := :P118_ID_CLIENTE_BENEFICIARIO;',
'    END IF;',
'',
unistr('    --VERIFICA SE J\00C1 EXISTE TOKEN PARA O BENEFICIARIO'),
'    SELECT ',
'        COUNT(*)',
'    INTO V_VALIDA_TOKEN',
'    FROM RMS_TOKEN_SENHA',
'    WHERE CPF = REPLACE(REPLACE(:P9996_USUARIO,''-''),''.'')',
'    AND UTILIZADO = 0;',
'',
'    --DELETA OS TOKENS EXPIRADOS',
'    PRC_RMS_TOKEN_SENHA_EXCLUSAO;',
'    COMMIT;',
'    ',
'        --VALIDA O TOKEN',
'        IF(V_VALIDA_TOKEN >= 1) THEN',
'',
'            apex_error.add_error(',
unistr('                p_message          => ''J\00E1 existe um token ativo. Por favor, verifique o c\00F3digo enviado via WhatsApp. '''),
unistr('                                       || ''Se n\00E3o recebeu, entre em contato com nossa Central de Atendimento.'','),
'                p_display_location => apex_error.c_inline_in_notification',
'            );',
'        ',
'        ELSE',
unistr('            -- OBT\00C9M O WHATSAPP E O NOME DO BENEFICIARIO'),
'            SELECT ',
'                INITCAP(SUBSTR(nome, 1, INSTR(nome, '' '') - 1)) AS NOME,',
'                REGEXP_REPLACE(whatsapp, ''\D'', '''') AS WHATSAPP',
'              INTO V_NOME, V_WHATSAPP',
'              FROM rms_cliente_beneficiario',
'            WHERE CPF = REPLACE(REPLACE(:P9996_USUARIO, ''.'', ''''), ''-'', '''') ',
'              AND ID = V_ID_CONTRATO_PLANO;',
'',
unistr('            -- GERA O TOKEN ALEAT\00D3RIO'),
'            SELECT ROUND(DBMS_RANDOM.VALUE(1000, 9999))',
'              INTO V_TOKEN',
'              FROM DUAL;',
'',
'            V_ID_WHATS := TO_CHAR(''55'' || V_WHATSAPP);',
'            V_WHATS_ENVIO := TO_CHAR(''55'' || V_WHATSAPP || ''@wa.gw.msging.net'');',
'            V_PARAMETRO := V_NOME || '','' ||  TO_CHAR(V_TOKEN) || '','' || TO_CHAR(V_URL) ',
'                    || ''f?p=&APP_ID.:119:::::P119_HASHCODE:'' || TO_CHAR(V_ID_CONTRATO_PLANO);',
'            ',
'            PKG_INTEGRACOES_BLIP.PRC_ENVIA_MENSAGEM(P_ID  => V_ID_WHATS,',
'                                    P_ID_WHATSAPP         => V_WHATS_ENVIO,',
'                                    P_TEMPLATE            => ''reset_senha_portal'',',
'                                    P_PARAMETRO           => TO_CHAR(V_PARAMETRO),',
'                                    P_ID_CLIENTE_CONTRATO => '''');',
'            COMMIT;',
'',
'            -- INSERE O TOKEN GERADO NA TABELA RMS_TOKEN_SENHA',
'            INSERT INTO RMS_TOKEN_SENHA',
'            (',
'                ID_CLIENTE_BENEFICIARIO,',
'                CPF,',
'                TOKEN,',
'                UTILIZADO,',
'                DATA_CRIACAO',
'            )',
'            VALUES',
'            (',
'                V_ID_CONTRATO_PLANO,',
'                REPLACE(REPLACE(:P9996_USUARIO, ''.'', ''''), ''-'', ''''),',
'                V_TOKEN,',
'                0,',
'                SYSTIMESTAMP - INTERVAL ''3'' HOUR',
'            );',
'            COMMIT;',
'        END IF;',
'',
'        ',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_process_error_message=>'Erro.'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(227785044143236119)
,p_process_success_message=>'Mensagem enviada no WhatsApp com sucesso.'
,p_internal_uid=>114699152023089934
);
wwv_flow_imp.component_end;
end;
/
