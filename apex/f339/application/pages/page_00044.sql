prompt --application/pages/page_00044
begin
--   Manifest
--     PAGE: 00044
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
 p_id=>44
,p_name=>'CHECKOUT'
,p_alias=>'CHECKOUT'
,p_page_mode=>'MODAL'
,p_step_title=>unistr('Meus Cart\00F5es')
,p_autocomplete_on_off=>'OFF'
,p_javascript_file_urls=>wwv_flow_string.join(wwv_flow_t_varchar2(
'https://code.jquery.com/jquery-1.9.1.js',
'https://js.iugu.com/v2',
'https://cdnjs.cloudflare.com/ajax/libs/formatter.js/0.1.5/formatter.min.js',
'https://kaptcha.iugu.com/collect/sdk?m=100164'))
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'Iugu.setAccountID("7B2FD00C6AAF196CBB6CEFF177B5FB04");',
'Iugu.setTestMode(true);',
'',
unistr('/*Valida N\00FAmero Cartao*/'),
'cartaoNumeroCheck = function(el, field) {',
'',
unistr('    /*Atribui valor a vari\00E1vel*/'),
'    var cartaoNumero = document.getElementById(field).value;',
unistr('    /*Valida\00E7\00E3o da Iugu sobre o n\00FAmero do cart\00E3o*/'),
'    var validaCartao = Iugu.utils.validateCreditCardNumber(cartaoNumero);',
'',
'    if (!validaCartao) {',
'        Swal.fire({',
'            icon: ''error'',',
unistr('            title: ''N\00FAmero do Cart\00E3o Inv\00E1lido, favor verificar.'','),
'            showConfirmButton: false,',
'            timer: 3000',
'        });',
'',
'        document.getElementById(field).value = null;',
'    }',
'}',
'',
'/*Valida CVV do Cartao*/',
'cartaoCVVCheck = function(el, field, field2) {',
'',
unistr('    /*Atribui valor a vari\00E1vel*/'),
'    var cartaoCVV    = document.getElementById(field).value;',
'    var cartaoNumero = document.getElementById(field2).value;',
unistr('    /*Valida\00E7\00E3o da Iugu sobre o CVV*/'),
'    var bandeira = Iugu.utils.getBrandByCreditCardNumber(cartaoNumero);',
'    var validaCVV = Iugu.utils.validateCVV(cartaoCVV, bandeira);',
'',
'    if (!validaCVV) {',
'        Swal.fire({',
'            icon: ''error'',',
unistr('            title: ''CVV Inv\00E1lido, favor verificar.'','),
'            showConfirmButton: false,',
'            timer: 3000',
'        });',
'',
'        document.getElementById(field).value = null;',
'    }',
'}',
'',
'/*Valida Validade do Cartao*/',
'cartaoValidadeCheck = function(el, field) {',
'',
unistr('    /*Atribui valor a vari\00E1vel*/'),
'    var cartaoVencimento = document.getElementById(field).value;',
unistr('    /*Valida\00E7\00E3o da Iugu sobre a Validade*/'),
'    var validaValidade = Iugu.utils.validateExpirationString(cartaoVencimento);',
'',
'    if (!validaValidade) {',
'        Swal.fire({',
'            icon: ''error'',',
unistr('            title: ''Data de Vencimento Inv\00E1lida, favor verificar.'','),
'            showConfirmButton: false,',
'            timer: 3000',
'        });',
'',
'        document.getElementById(field).value = null;',
'    }',
'}',
'',
'function createButton() {',
'',
'    Swal.fire({',
'        title: ''Confirma os dados preenchidos?'',',
'        icon: ''question'',',
'        cancelButtonColor: ''#cccccc'',',
'        confirmButtonColor: ''#991414'',',
'        confirmButtonText: ''Sim'',',
'        showCancelButton: true,',
unistr('        cancelButtonText: ''N\00E3o'','),
'		reverseButtons: true,',
'    }).then((result) => {',
'        if (result.value) {',
'            javascript: fncGerarToken();',
'        }',
'    });',
'}',
'',
'function fncGerarToken() {',
'',
'    var nome             = document.getElementById("P10_NOME").value;',
'    var sobrenome        = document.getElementById("P10_SOBRENOME").value;',
'    //var cartao    =  document.getElementById("P10_NUMERO_CARTAO").value;',
'    //var cartaoNumero = cartao.replace(/ /g, ""); ',
'    var cartaoNumero     = document.getElementById("P10_NUMERO_CARTAO").value;',
'    var cartaoCVV        = document.getElementById("P10_CVV").value;',
'    var cartaoVencimento = document.getElementById("P10_DATA_VALIDADE").value;',
'    var bandeira         = Iugu.utils.getBrandByCreditCardNumber(cartaoNumero);',
'    var mes              = cartaoVencimento.substr(0, 2);',
'    var ano              = cartaoVencimento.substr(3, 4);',
'',
'    var tokenResponseHandler = function(data) {',
'        if (data.errors) {',
'            //log das variaveis',
'            console.log(nome);',
'            console.log(sobrenome);',
'            console.log(cartaoNumero);',
'            console.log(cartaoCVV);',
'            console.log(cartaoVencimento);',
'            console.log(bandeira);',
'            console.log(mes);',
'            console.log(ano);',
'            ',
unistr('            alert("Erro salvando cart\00E3o: " + JSON.stringify(data.errors));'),
'        } else {',
'            document.getElementById(''P10_TOKEN'').value = data.id;',
'        }',
'    }',
'',
'    cc = Iugu.CreditCard(cartaoNumero,',
'        mes,',
'        ano,',
'        nome,',
'        sobrenome,',
'        cartaoCVV);',
'',
'    Iugu.createPaymentToken(cc, tokenResponseHandler);',
'',
'    setTimeout(function() {',
'        document.getElementById(''P10_ATUALIZA'').value = ''1'';',
'        apex.submit(''ATUALIZA'');',
'    }, 2000);',
'',
'}'))
,p_step_template=>wwv_flow_imp.id(401043125721715713)
,p_page_template_options=>'#DEFAULT#'
,p_page_component_map=>'23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(610857154893135843)
,p_plug_name=>unistr('Cart\00F5es Cadastrados')
,p_region_name=>'RegionCartoes'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--textContent:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(401075721993715737)
,p_plug_display_sequence=>10
,p_plug_grid_column_span=>10
,p_plug_display_column=>2
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT *',
'  FROM TABLE(PKG_INTEGRACOES_IUGU_V2.FNC_LISTAR_FORMA_PAGAMENTO(P_ID_EMPRESA           => 10,',
'                                                                P_ID_BENEFICIARIO_IUGU => :GLOBAL_ID_BENEFICIARIO_IUGU));',
''))
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_CARDS'
,p_plug_query_num_rows_type=>'SCROLL'
,p_plug_query_no_data_found=>unistr('Nenhum cart\00E3o cadastrado')
,p_show_total_row_count=>false
);
wwv_flow_imp_page.create_card(
 p_id=>wwv_flow_imp.id(145798625022310702)
,p_region_id=>wwv_flow_imp.id(610857154893135843)
,p_layout_type=>'ROW'
,p_title_adv_formatting=>false
,p_title_column_name=>'NUMERO_EXIBICAO'
,p_sub_title_adv_formatting=>false
,p_sub_title_column_name=>'NOME_TITULAR'
,p_body_adv_formatting=>false
,p_second_body_adv_formatting=>false
,p_icon_source_type=>'URL'
,p_icon_image_url=>'#WORKSPACE_FILES#&BANDEIRA..png'
,p_icon_css_classes=>'iconeCartao'
,p_icon_position=>'START'
,p_media_adv_formatting=>false
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(145799113311310704)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(610857154893135843)
,p_button_name=>'BTN_NOVO_CARTAO'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--primary:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_is_hot=>'Y'
,p_button_image_alt=>unistr('Novo Cart\00E3o')
,p_button_position=>'COPY'
,p_button_condition_type=>'NEVER'
,p_icon_css_classes=>'fa-plus'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(145811214151310721)
,p_branch_name=>'BTN_ATUALIZA'
,p_branch_action=>'f?p=&APP_ID.:10:&SESSION.::&DEBUG.:10:P10_ATUALIZA,P10_TOKEN,P10_ID_CLIENTE_BENEFICIARIO,P10_ID:&P10_ATUALIZA.,&P10_TOKEN.,&P10_ID_CLIENTE_BENEFICIARIO.,&P10_ID.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_branch_condition_type=>'REQUEST_IN_CONDITION'
,p_branch_condition=>'ATUALIZA'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(145810413781310721)
,p_branch_name=>'Go To Page 12'
,p_branch_action=>'f?p=&APP_ID.:12:&SESSION.::&DEBUG.:12:P12_ID_FORMA_PAGAMENTO,P12_ID_CLIENTE_BENEFICIARIO,P12_ID,P12_RETORNO:&P10_ID_FORMA_PAGAMENTO.,&P10_ID_CLIENTE_BENEFICIARIO.,&P10_ID.,&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>20
,p_branch_condition_type=>'REQUEST_IN_CONDITION'
,p_branch_condition=>'GERA_FORMAPGTO, NEXT'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(145811546421310722)
,p_branch_name=>'BTN_NOVO_CARTAO'
,p_branch_action=>'f?p=&APP_ID.:13:&SESSION.::&DEBUG.:13:P13_ID_CLIENTE_BENEFICIARIO:&P10_ID_CLIENTE_BENEFICIARIO.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(145799113311310704)
,p_branch_sequence=>30
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(145810830356310721)
,p_branch_name=>'GERA_TOKEN'
,p_branch_action=>'javascript:createButton();'
,p_branch_point=>'BEFORE_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_branch_condition_type=>'REQUEST_IN_CONDITION'
,p_branch_condition=>'BTN_PAGAMENTO'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(145807019339310714)
,p_validation_name=>'VLD_TOKEN'
,p_validation_sequence=>60
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF :P44_TOKEN IS NULL THEN',
' RETURN FALSE;',
'END IF;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>unistr('N\00E3o foi poss\00EDvel cadastrar seu Cart\00E3o, tente novamente.')
,p_validation_condition=>'GERA_FORMAPGTO'
,p_validation_condition_type=>'REQUEST_IN_CONDITION'
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(145808437995310718)
,p_name=>'AD_FOCUS'
,p_event_sequence=>10
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(145808949005310720)
,p_event_id=>wwv_flow_imp.id(145808437995310718)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_action=>'NATIVE_SET_FOCUS'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P44_NOME'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(145807327739310714)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_INCLUSAO_CLIENTE_BENEFICIARIO'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'CURSOR DADOS IS',
'SELECT *',
'  FROM RMS_CLIENTE_BENEFICIARIO_TEMP',
' WHERE ID = :P44_ID;',
'',
'V_MSG VARCHAR2(255);',
' ',
'BEGIN',
'',
' FOR X IN DADOS LOOP',
'',
'  PKG_RMS_CLIENTE.PRC_RMS_CLI_BENEFICIARIO_INCLUSAO(P_ID_CLIENTE                          => X.ID_CLIENTE, ',
'                                                    P_ID_CLIENTE_CONTRATO                 => X.ID_CLIENTE_CONTRATO,',
'                                                    P_ID_CONTRATO_PLANO                   => X.ID_CONTRATO_PLANO, ',
'                                                    P_ID_BENEFICIARIO_TIPO                => X.ID_BENEFICIARIO_TIPO, ',
'                                                   ',
'                                                    P_NOME                                => UPPER(X.NOME), ',
'                                                    P_EMAIL                               => UPPER(X.EMAIL), ',
'                                                    P_CPF                                 => X.CPF, ',
'                                                    P_CPF_TITULAR                         => X.CPF_TITULAR, ',
'                                                    P_RG                                  => X.RG,',
'                                                    P_COD_EXTERNO                         => NULL,',
'                                                    P_CELULAR                             => X.CELULAR,',
'                                                    P_TELEFONE_FIXO                       => X.TELEFONE_FIXO,',
'                                                    P_TELEFONE_COMERCIAL                  => X.TELEFONE_COMERCIAL, ',
'                                                    P_DATA_NASCIMENTO                     => X.DATA_NASCIMENTO, ',
'                                                    P_SEXO                                => X.SEXO,',
'                                                    P_ESTADO_CIVIL                        => X.ESTADO_CIVIL, ',
'                                                    P_NOME_MAE                            => UPPER(X.NOME_MAE), ',
'                                                    P_CEP                                 => X.CEP,',
'                                                    P_LOGRADOURO                          => UPPER(X.LOGRADOURO), ',
'                                                    P_COMPLEMENTO                         => UPPER(X.COMPLEMENTO), ',
'                                                    P_NUMERO                              => NVL(X.NUMERO, ''S/N''), ',
'                                                    P_BAIRRO                              => UPPER(X.BAIRRO), ',
'                                                    P_CIDADE                              => UPPER(X.CIDADE), ',
'                                                    P_IBGE_CIDADE                         => NULL, ',
'                                                    P_UF                                  => UPPER(X.UF), ',
'                                                    P_IBGE_UF                             => NULL, ',
'                                                    P_TIPO_PLANO                          => X.TIPO_PLANO,',
'                                                    P_STATUS                              => 4,',
'                                                    P_DATA_ADESAO                         => SYSDATE, ',
'                                                    P_DATA_CRIACAO                        => SYSDATE, ',
'                                                    P_USUARIO_CRIACAO                     => X.CPF, ',
unistr('                                                    P_NOME_SERVICO_API                    => ''MAR ABERTO - ADES\00C3O BENEFICI\00C1RIO'', '),
'                                                    P0_ID                                 => :P44_ID_CLIENTE_BENEFICIARIO, ',
'                                                    P0_MENSAGEM                           => V_MSG);',
'',
' UPDATE RMS_CLIENTE_BENEFICIARIO_TEMP',
'    SET ID_CLIENTE_BENEFICIARIO = :P44_ID_CLIENTE_BENEFICIARIO',
'  WHERE ID = :P44_ID;',
'',
' END LOOP;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'GERA_FORMAPGTO'
,p_process_when_type=>'REQUEST_EQUALS_CONDITION'
,p_internal_uid=>26674894536268531
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(145807707755310717)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_IUGU'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'',
' V_RETORNO           NUMBER;',
' V_BENEFICIARIO_IUGU VARCHAR2(55);',
'',
'BEGIN',
'',
' V_RETORNO           := NULL;',
' V_BENEFICIARIO_IUGU := NULL;',
'',
' PKG_INTEGRACOES_IUGU_V2.PRC_INCLUSAO_BENEFICIARIO_IUGU(P_ID_CLIENTE_BENEFICIARIO => :P44_ID_CLIENTE_BENEFICIARIO, ',
'                                                        PO_ID_BENEFICIARIO_IUGU   => V_BENEFICIARIO_IUGU);',
'',
unistr(' --===== Caso retorne o TOKEN do Hash do Cart\00E3o, realiza o vinculo =====--'),
' IF :P44_TOKEN IS NOT NULL THEN',
'  PKG_INTEGRACOES_IUGU_V2.PRC_INCLUSAO_FORMAPAGAMENTO_IUGU(P_ID_CLIENTE_BENEFICIARIO => :P44_ID_CLIENTE_BENEFICIARIO,',
'                                                          P_ID_BENEFICIARIO_IUGU    => V_BENEFICIARIO_IUGU,',
unistr('                                                          P_DESCRICAO_CARTAO        => ''CART\00C3O'','),
'                                                          P_TOKEN_CARTAO            => :P44_TOKEN, ',
'                                                          P_CARTAO_PADRAO           => ''true'',',
'                                                          PO_FORMA_PAGAMENTO        => :P44_ID_FORMA_PAGAMENTO,',
'                                                          PO_RETORNO                => V_RETORNO);',
' END IF;',
'',
'   /*IF V_RETORNO = 0 THEN',
unistr('    RAISE_APPLICATION_ERROR(-20000, ''OCORREU UM ERRO AO CADASTRAR O CART\00C3O, TENTE NOVAMENTE!'');'),
'   END IF;*/',
'',
'   :P44_ID_IUGU := V_BENEFICIARIO_IUGU;',
'',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'GERA_FORMAPGTO'
,p_process_when_type=>'REQUEST_EQUALS_CONDITION'
,p_internal_uid=>26675274552268534
);
wwv_flow_imp.component_end;
end;
/
