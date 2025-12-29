prompt --application/shared_components/web_sources/adesaoepharma
begin
--   Manifest
--     WEB SOURCE: adesaoePharma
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
 p_id=>wwv_flow_imp.id(392403189117141367)
,p_name=>'adesaoePharma'
,p_static_id=>'adesaoePharma'
,p_web_source_type=>'NATIVE_HTTP'
,p_data_profile_id=>wwv_flow_imp.id(392402019295141361)
,p_remote_server_id=>wwv_flow_imp.id(34807443490847760)
,p_url_path_prefix=>'/apiprod/epharma/beneficiario'
,p_pass_ecid=>true
,p_version_scn=>1
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(392403776668141381)
,p_web_src_module_id=>wwv_flow_imp.id(392403189117141367)
,p_name=>'x-api-key'
,p_param_type=>'HEADER'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
,p_value=>'WFZxCLMipX5a1CwqbywRr4ey4GQvOhDi7nLxc6Kw'
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(393024163580399793)
,p_web_src_module_id=>wwv_flow_imp.id(392403189117141367)
,p_name=>'RESPONSE'
,p_param_type=>'BODY'
,p_is_required=>false
,p_direction=>'OUT'
);
wwv_flow_imp_shared.create_web_source_operation(
 p_id=>wwv_flow_imp.id(392404396257151905)
,p_web_src_module_id=>wwv_flow_imp.id(392403189117141367)
,p_operation=>'POST'
,p_database_operation=>'FETCH_COLLECTION'
,p_url_pattern=>'.'
,p_request_body_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'{',
'     "cartaoTitular":    "#CARTAOTITULAR#",',
'     "cartaoUsuario":    "#CARTAOUSUARIO#",',
'     "matricula":        "#MATRICULA#",',
'     "planoCodigo":      "#PLANOCODIGO#",',
'     "inicioVigencia":   "#INICIOVIGENCIA#",',
'     "fimVigencia":      "#FIMVIGENCIA#",',
'     "grauDependencia":  "#GRAUDEPENDENCIA#",',
'     "tipoBeneficiario": "#TIPOBENEFICIARIO#",',
'     "nomeBeneficiario": "#NOMEBENEFICIARIO#",',
'     "cpf":              "#CPF#",',
'     "rg":               "#RG#",',
'     "dataNascimento":   "#DATANASCIMENTO#",',
'     "sexo":             "#SEXO#",',
'     "email1":           "#EMAIL1#",',
'     "email2":           "#EMAIL2#",',
'     "cep":              "#CEP#",',
'     "logradouro":       "#LOGRADOURO#",',
'     "numero":           "#NUMERO#",',
'     "complemento":      "#COMPLEMENTO#",',
'     "bairro":           "#BAIRRO#",',
'     "cidade":           "#CIDADE#",',
'     "uf":               "#UF#",',
'     "tipoEndereco":     "#TIPOENDERECO#",',
'     "celular":          "#CELULAR#",',
'     "residencial":      "#RESIDENCIAL#",',
'     "comercial":        "#COMERCIAL#"',
'}'))
,p_force_error_for_http_404=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(392406818044171806)
,p_web_src_module_id=>wwv_flow_imp.id(392403189117141367)
,p_web_src_operation_id=>wwv_flow_imp.id(392404396257151905)
,p_name=>'CARTAOTITULAR'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(392407271707174259)
,p_web_src_module_id=>wwv_flow_imp.id(392403189117141367)
,p_web_src_operation_id=>wwv_flow_imp.id(392404396257151905)
,p_name=>'CARTAOUSUARIO'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(392407618215175742)
,p_web_src_module_id=>wwv_flow_imp.id(392403189117141367)
,p_web_src_operation_id=>wwv_flow_imp.id(392404396257151905)
,p_name=>'MATRICULA'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(392409474701218764)
,p_web_src_module_id=>wwv_flow_imp.id(392403189117141367)
,p_web_src_operation_id=>wwv_flow_imp.id(392404396257151905)
,p_name=>'INICIOVIGENCIA'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(392409885883220030)
,p_web_src_module_id=>wwv_flow_imp.id(392403189117141367)
,p_web_src_operation_id=>wwv_flow_imp.id(392404396257151905)
,p_name=>'FIMVIGENCIA'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(392410216738221634)
,p_web_src_module_id=>wwv_flow_imp.id(392403189117141367)
,p_web_src_operation_id=>wwv_flow_imp.id(392404396257151905)
,p_name=>'GRAUDEPENDENCIA'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(392410685884222802)
,p_web_src_module_id=>wwv_flow_imp.id(392403189117141367)
,p_web_src_operation_id=>wwv_flow_imp.id(392404396257151905)
,p_name=>'TIPOBENEFICIARIO'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(392411073813224177)
,p_web_src_module_id=>wwv_flow_imp.id(392403189117141367)
,p_web_src_operation_id=>wwv_flow_imp.id(392404396257151905)
,p_name=>'NOMEBENEFICIARIO'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(392411492203225429)
,p_web_src_module_id=>wwv_flow_imp.id(392403189117141367)
,p_web_src_operation_id=>wwv_flow_imp.id(392404396257151905)
,p_name=>'CPF'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(392411810414227176)
,p_web_src_module_id=>wwv_flow_imp.id(392403189117141367)
,p_web_src_operation_id=>wwv_flow_imp.id(392404396257151905)
,p_name=>'RG'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(392412391178228595)
,p_web_src_module_id=>wwv_flow_imp.id(392403189117141367)
,p_web_src_operation_id=>wwv_flow_imp.id(392404396257151905)
,p_name=>'DATANASCIMENTO'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(392412711469229875)
,p_web_src_module_id=>wwv_flow_imp.id(392403189117141367)
,p_web_src_operation_id=>wwv_flow_imp.id(392404396257151905)
,p_name=>'SEXO'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(392413174540232382)
,p_web_src_module_id=>wwv_flow_imp.id(392403189117141367)
,p_web_src_operation_id=>wwv_flow_imp.id(392404396257151905)
,p_name=>'EMAIL1'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(392413517331233737)
,p_web_src_module_id=>wwv_flow_imp.id(392403189117141367)
,p_web_src_operation_id=>wwv_flow_imp.id(392404396257151905)
,p_name=>'EMAIL2'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(392413947905235152)
,p_web_src_module_id=>wwv_flow_imp.id(392403189117141367)
,p_web_src_operation_id=>wwv_flow_imp.id(392404396257151905)
,p_name=>'CEP'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(392414364631236212)
,p_web_src_module_id=>wwv_flow_imp.id(392403189117141367)
,p_web_src_operation_id=>wwv_flow_imp.id(392404396257151905)
,p_name=>'LOGRADOURO'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(392414711212238264)
,p_web_src_module_id=>wwv_flow_imp.id(392403189117141367)
,p_web_src_operation_id=>wwv_flow_imp.id(392404396257151905)
,p_name=>'COMPLEMENTO'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(392415132922239615)
,p_web_src_module_id=>wwv_flow_imp.id(392403189117141367)
,p_web_src_operation_id=>wwv_flow_imp.id(392404396257151905)
,p_name=>'BAIRRO'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(392415555222240836)
,p_web_src_module_id=>wwv_flow_imp.id(392403189117141367)
,p_web_src_operation_id=>wwv_flow_imp.id(392404396257151905)
,p_name=>'CIDADE'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(392415930266241893)
,p_web_src_module_id=>wwv_flow_imp.id(392403189117141367)
,p_web_src_operation_id=>wwv_flow_imp.id(392404396257151905)
,p_name=>'UF'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(392416368527242864)
,p_web_src_module_id=>wwv_flow_imp.id(392403189117141367)
,p_web_src_operation_id=>wwv_flow_imp.id(392404396257151905)
,p_name=>'TIPOENDERECO'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(392416745755244003)
,p_web_src_module_id=>wwv_flow_imp.id(392403189117141367)
,p_web_src_operation_id=>wwv_flow_imp.id(392404396257151905)
,p_name=>'CELULAR'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(392417136344245028)
,p_web_src_module_id=>wwv_flow_imp.id(392403189117141367)
,p_web_src_operation_id=>wwv_flow_imp.id(392404396257151905)
,p_name=>'RESIDENCIAL'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(392417509121246080)
,p_web_src_module_id=>wwv_flow_imp.id(392403189117141367)
,p_web_src_operation_id=>wwv_flow_imp.id(392404396257151905)
,p_name=>'COMERCIAL'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(392446201060069687)
,p_web_src_module_id=>wwv_flow_imp.id(392403189117141367)
,p_web_src_operation_id=>wwv_flow_imp.id(392404396257151905)
,p_name=>'PLANOCODIGO'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp_shared.create_web_source_param(
 p_id=>wwv_flow_imp.id(392446660458101705)
,p_web_src_module_id=>wwv_flow_imp.id(392403189117141367)
,p_web_src_operation_id=>wwv_flow_imp.id(392404396257151905)
,p_name=>'NUMERO'
,p_param_type=>'BODY'
,p_data_type=>'VARCHAR2'
,p_is_required=>false
);
wwv_flow_imp.component_end;
end;
/
