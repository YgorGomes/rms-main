prompt --application/shared_components/web_sources/cobrancadiretaiugu
begin
--   Manifest
--     WEB SOURCE: cobrancaDiretaIugu
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.11'
,p_default_workspace_id=>14422258495952708
,p_default_application_id=>339
,p_default_id_offset=>119132433203042183
,p_default_owner=>'RMSOWN'
);
wwv_flow_imp_shared.create_web_source_module(
 p_id=>wwv_flow_imp.id(245156581121590860)
,p_name=>'cobrancaDiretaIugu'
,p_static_id=>'cobrancaDiretaIugu'
,p_web_source_type=>'NATIVE_HTTP'
,p_data_profile_id=>wwv_flow_imp.id(245155459487590853)
,p_remote_server_id=>wwv_flow_imp.id(69311739507377402)
,p_url_path_prefix=>'apidev/cobrancas/direta'
,p_pass_ecid=>true
,p_version_scn=>1
);
wwv_flow_imp_shared.create_web_source_operation(
 p_id=>wwv_flow_imp.id(245157167866590865)
,p_web_src_module_id=>wwv_flow_imp.id(245156581121590860)
,p_operation=>'POST'
,p_database_operation=>'FETCH_COLLECTION'
,p_url_pattern=>'.'
,p_request_body_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'{',
'    "idBeneficiario": #IDCLIENTEBENEFICIARIO#,',
'    "plataforma":     1,',
'    "itens": [{',
'            "descricao": "#DESCRICAOCOBRANCA#",',
'            "quantidade": #QUANTIDADECOBRANCA#,',
'            "precoCentavos": #VALORCOBRANCA#',
'        }',
'    ],',
'    "rua":                    "#LOGRADOURO#",',
'    "numero":                 "#NUMEROLOGRADOURO#",',
'    "bairro":                 "#BAIRRO#",',
'    "cidade":                 "#CIDADE#",',
'    "estado":                 "#ESTADO#",',
'    "cep":                    "#CEP#",',
'    "complemento":            "#COMPLEMENTO#",',
'    "cpf":                    "#CPF#",',
'    "nome":                   "#NOMEBENEFICIARIO#",',
'    "prefixoTelefone":        "#DDDTELEFONE#",',
'    "telefone":               "#TELEFONEBENEFICIARIO#",',
'    "idCartaoFormaPagamento": "#IDCARTAOFORMAPAGAMENTO#",',
'    "idBeneficiarioIugu":     "#IDBENEFICIARIOIUGU#",',
'    "email":                  "#EMAILBENEFICIARIO#",',
'    "parcelas":               #NUMEROPARCELA#,',
'    "codigoFatura":           "#CODIGOFATURA#",',
'    "descontoCentavos":       #DESCONTOCENTAVOS#',
'}'))
,p_force_error_for_http_404=>false
,p_allow_fetch_all_rows=>false
,p_operation_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'{',
'    "idBeneficiario": #IDCLIENTEBENEFICIARIO#,',
'    "itens": [{',
'                "descricao":     "#DESCRICAOCOBRANCA#",',
'                "quantidade":    #QUANTIDADECOBRANCA#,',
'                "precoCentavos": #VALORCOBRANCA#',
'              }],',
'    "rua":                    "#LOGRADOURO#",',
'    "numero":                 "#NUMEROLOGRADOURO#",',
'    "bairro":                 "#BAIRRO#",',
'    "cidade":                 "#CIDADE#",',
'    "estado":                 "#ESTADO#",',
'    "cep":                    "#CEP#",',
'    "complemento":            "#COMPLEMENTO#",',
'    "cpf":                    "#CPF#",',
'    "nome":                   "NOMEBENEFICIARIO",',
'    "prefixoTelefone":        "#DDDTELEFONE#",',
'    "telefone":               "#TELEFONEBENEFICIARIO#",',
'    "idCartaoFormaPagamento": "#IDCARTAOFORMAPAGAMENTO#",',
'    "idBeneficiarioIugu":     "#IDBENEFICIARIOIUGU#",',
'    "email":                  "#EMAILBENEFICIARIO#",',
'    "parcelas":               #NUMEROPARCELA#,',
'    "codigoFatura":           "#CODIGOFATURA#",',
'    "descontoCentavos":       #DESCONTOCENTAVOS#',
'}'))
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(245168921460643997)
,p_web_src_module_id=>wwv_flow_imp.id(245156581121590860)
,p_web_src_operation_id=>wwv_flow_imp.id(245157167866590865)
,p_name=>'IDCLIENTEBENEFICIARIO'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(245169322385655273)
,p_web_src_module_id=>wwv_flow_imp.id(245156581121590860)
,p_web_src_operation_id=>wwv_flow_imp.id(245157167866590865)
,p_name=>'DESCRICAOCOBRANCA'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(245169721828658668)
,p_web_src_module_id=>wwv_flow_imp.id(245156581121590860)
,p_web_src_operation_id=>wwv_flow_imp.id(245157167866590865)
,p_name=>'QUANTIDADECOBRANCA'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(245170142049659993)
,p_web_src_module_id=>wwv_flow_imp.id(245156581121590860)
,p_web_src_operation_id=>wwv_flow_imp.id(245157167866590865)
,p_name=>'VALORCOBRANCA'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(245170458346669000)
,p_web_src_module_id=>wwv_flow_imp.id(245156581121590860)
,p_web_src_operation_id=>wwv_flow_imp.id(245157167866590865)
,p_name=>'LOGRADOURO'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(245170879338676304)
,p_web_src_module_id=>wwv_flow_imp.id(245156581121590860)
,p_web_src_operation_id=>wwv_flow_imp.id(245157167866590865)
,p_name=>'NUMEROLOGRADOURO'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(245171289404678240)
,p_web_src_module_id=>wwv_flow_imp.id(245156581121590860)
,p_web_src_operation_id=>wwv_flow_imp.id(245157167866590865)
,p_name=>'BAIRRO'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(245171670080679627)
,p_web_src_module_id=>wwv_flow_imp.id(245156581121590860)
,p_web_src_operation_id=>wwv_flow_imp.id(245157167866590865)
,p_name=>'CIDADE'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(245172077124683879)
,p_web_src_module_id=>wwv_flow_imp.id(245156581121590860)
,p_web_src_operation_id=>wwv_flow_imp.id(245157167866590865)
,p_name=>'ESTADO'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(245172459709688537)
,p_web_src_module_id=>wwv_flow_imp.id(245156581121590860)
,p_web_src_operation_id=>wwv_flow_imp.id(245157167866590865)
,p_name=>'CEP'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(245172868098689793)
,p_web_src_module_id=>wwv_flow_imp.id(245156581121590860)
,p_web_src_operation_id=>wwv_flow_imp.id(245157167866590865)
,p_name=>'COMPLEMENTO'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(245173287596690876)
,p_web_src_module_id=>wwv_flow_imp.id(245156581121590860)
,p_web_src_operation_id=>wwv_flow_imp.id(245157167866590865)
,p_name=>'CPF'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(245173711509691981)
,p_web_src_module_id=>wwv_flow_imp.id(245156581121590860)
,p_web_src_operation_id=>wwv_flow_imp.id(245157167866590865)
,p_name=>'NOMEBENEFICIARIO'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(245174146798695221)
,p_web_src_module_id=>wwv_flow_imp.id(245156581121590860)
,p_web_src_operation_id=>wwv_flow_imp.id(245157167866590865)
,p_name=>'DDDTELEFONE'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(245174460239696307)
,p_web_src_module_id=>wwv_flow_imp.id(245156581121590860)
,p_web_src_operation_id=>wwv_flow_imp.id(245157167866590865)
,p_name=>'TELEFONEBENEFICIARIO'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(245174908171697530)
,p_web_src_module_id=>wwv_flow_imp.id(245156581121590860)
,p_web_src_operation_id=>wwv_flow_imp.id(245157167866590865)
,p_name=>'IDCARTAOFORMAPAGAMENTO'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(245175311261700896)
,p_web_src_module_id=>wwv_flow_imp.id(245156581121590860)
,p_web_src_operation_id=>wwv_flow_imp.id(245157167866590865)
,p_name=>'IDBENEFICIARIOIUGU'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(245175655125702303)
,p_web_src_module_id=>wwv_flow_imp.id(245156581121590860)
,p_web_src_operation_id=>wwv_flow_imp.id(245157167866590865)
,p_name=>'EMAILBENEFICIARIO'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(245176101708703338)
,p_web_src_module_id=>wwv_flow_imp.id(245156581121590860)
,p_web_src_operation_id=>wwv_flow_imp.id(245157167866590865)
,p_name=>'NUMEROPARCELA'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(245176502491704466)
,p_web_src_module_id=>wwv_flow_imp.id(245156581121590860)
,p_web_src_operation_id=>wwv_flow_imp.id(245157167866590865)
,p_name=>'CODIGOFATURA'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(245176924573705533)
,p_web_src_module_id=>wwv_flow_imp.id(245156581121590860)
,p_web_src_operation_id=>wwv_flow_imp.id(245157167866590865)
,p_name=>'DESCONTOCENTAVOS'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(245177348591706869)
,p_web_src_module_id=>wwv_flow_imp.id(245156581121590860)
,p_web_src_operation_id=>wwv_flow_imp.id(245157167866590865)
,p_name=>'RESPONSE'
,p_param_type=>'BODY'
,p_is_required=>false
,p_direction=>'OUT'
);
wwv_flow_imp.component_end;
end;
/
