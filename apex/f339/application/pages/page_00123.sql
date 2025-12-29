prompt --application/pages/page_00123
begin
--   Manifest
--     PAGE: 00123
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
 p_id=>123
,p_name=>'Cancelamento do Plano'
,p_alias=>'CANCELAMENTO-DO-PLANO'
,p_page_mode=>'MODAL'
,p_step_title=>'Cancelamento do Plano'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function confirmCancel(){',
'       Swal.fire({',
unistr('        title: "Solicita\00E7\00E3o de cancelamento",'),
'         html: `',
'            <p>',
'                Por favor, <strong>antes de continuar</strong> ',
unistr('                com o cancelamento leia as seguintes orienta\00E7\00F5es:'),
'            </p>',
'            <br>',
'            <p> ',
unistr('                Se o cancelamento for <strong> at\00E9 7 dias ap\00F3s a compra</strong>, ser\00E1 estornado o valor pago e o cancelamento ser\00E1 imediato.'),
'            </p>',
'            <br>',
'            <p> ',
unistr('                Se o cancelamneto for <strong> ap\00F3s 7 dias da compra</strong>, seu acesso ficar\00E1 dispon\00EDvel <strong> at\00E9 a data '),
unistr('                de anivers\00E1rio de cobran\00E7a mensal do seu plano</strong>'),
'            </p>',
'        `,',
unistr('        // text: "Por favor, antes de continuar com o cancelmento leia as seguintes orienta\00E7\00F5es: se voc\00EA",'),
'        icon: "warning",',
'        confirmButtonColor: ''#991414'',',
'        confirmButtonText: ''<i fa fa-thumbs-up"></i> Continuar'',',
'        showCancelButton: true,',
'        cancelButtonColor: ''#cccccc'',',
'        cancelButtonText: ''Retomar'',',
'        cancelButtonAriaLabel: ''Thumbs down''}).then((result) => { if (result.value) { ',
'                                                                                      apex.submit(''CANCELAMENTO'');',
'                                                                                    }',
'                                                                }',
'                                                    );',
'',
'}',
'',
'// Swal.fire({',
'//         title: ''Deseja realmente Salvar?'',',
'//         icon: ''question'',',
'//         confirmButtonColor: ''#991414'',',
'//         confirmButtonText: ''<i fa fa-thumbs-up"></i> Sim'',',
'//         showCancelButton: true,',
'//         cancelButtonColor: ''#cccccc'',',
unistr('//         cancelButtonText: ''N\00E3o'','),
'//         cancelButtonAriaLabel: ''Thumbs down''}).then((result) => { if (result.value) { ',
'//                                                                                       apex.submit(''SALVAR_BENEFICIARIO'');',
'//                                                                                     }',
'//                                                                 }',
'//                                                     );',
'//     }',
'        '))
,p_step_template=>wwv_flow_imp.id(251255879017003865)
,p_page_template_options=>'#DEFAULT#'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(186639919670547317)
,p_plug_name=>'Cancelar'
,p_plug_display_sequence=>20
,p_location=>null
,p_ai_enabled=>false
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(204160680771991384)
,p_plug_name=>'NEW'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(401049327609715723)
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_03'
,p_location=>null
,p_ai_enabled=>false
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(170058981427182168)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(204160680771991384)
,p_button_name=>'VOLTAR'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Voltar'
,p_button_position=>'CLOSE'
,p_button_redirect_url=>'f?p=&APP_ID.:1:&SESSION.::&DEBUG.:::'
,p_icon_css_classes=>'fa-arrow-left'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(170059362885182171)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(204160680771991384)
,p_button_name=>'CANCELAR'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--iconRight'
,p_button_template_id=>wwv_flow_imp.id(401137910700715784)
,p_button_image_alt=>'Cancelar Plano'
,p_button_position=>'NEXT'
,p_button_redirect_url=>'javascript:confirmCancel();'
,p_icon_css_classes=>'fa-remove'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(170062060415182214)
,p_branch_name=>'Go To Page 107'
,p_branch_action=>'f?p=&APP_ID.:1:&SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_branch_condition_type=>'REQUEST_EQUALS_CONDITION'
,p_branch_condition=>'CANCELAMENTO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(186640653902547395)
,p_name=>'P123_MOTIVO_CANCELAMENTO_LABEL'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(186639919670547317)
,p_prompt=>'<h3>Qual o motivo do cancelamento?</h3>'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(401136623207715780)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(186640793462547396)
,p_name=>'P123_MOTIVOS'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(186639919670547317)
,p_prompt=>'Motivos'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select nome_cancelamento_motivo, id_cancelamento_motivo',
'  from crm_cancelamento_motivo',
'where tipo_cancelamento = ''PORTAL''',
'  and status = 1',
'order by 1'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'-Selecione-'
,p_cHeight=>1
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(204160256949991450)
,p_name=>'P123_OUTROS'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(186639919670547317)
,p_prompt=>unistr('Descri\00E7\00E3o do Motivo')
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cHeight=>5
,p_display_when=>'P123_MOTIVOS'
,p_display_when2=>'37'
,p_display_when_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_field_template=>wwv_flow_imp.id(401136664349715780)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(204161522368991463)
,p_name=>'P123_ID_PROTOCOLO'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(186639919670547317)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(204161755288991465)
,p_name=>'P123_ID_PROTOCOLO_TRANSACAO'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(186639919670547317)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(204162350891991471)
,p_name=>'P123_ERROR_MSGG'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(186639919670547317)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(204162895886991476)
,p_name=>'P123_NUMPROTOCOLO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(186639919670547317)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(170060047288182197)
,p_validation_name=>'VLD_CAMPOS'
,p_validation_sequence=>10
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF :P123_MOTIVOS IS NULL THEN',
'    RETURN ''Selecione um motivo'';',
'ELSIF :P123_MOTIVOS = 37 AND :P123_OUTROS IS NULL THEN',
'    RETURN ''Todos os campos devem ser preenchidos'';',
'END IF;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_ERR_TEXT'
,p_validation_condition=>'CANCELAMENTO'
,p_validation_condition_type=>'REQUEST_EQUALS_CONDITION'
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(170060402012182199)
,p_validation_name=>'VLD_PROTOCOLO'
,p_validation_sequence=>20
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    V_COUNT NUMBER;',
'    V_NUMPROTOCOLO VARCHAR2(100);',
'BEGIN',
'',
'    SELECT MAX(NUMERO_PROTOCOLO)',
'    INTO :P123_NUMPROTOCOLO',
'    FROM CRM_PROTOCOLO',
'    WHERE ID_BENEFICIARIO = :GLOBAL_ID_CLIENTE_BENEFICIARIO',
'    AND ID_TIPO_SOLICITACAO = 3;',
'',
'',
'    SELECT COUNT(1)',
'    INTO V_COUNT',
'    FROM CRM_PROTOCOLO',
'    WHERE ID_BENEFICIARIO = :GLOBAL_ID_CLIENTE_BENEFICIARIO',
'      AND ID_TIPO_SOLICITACAO = 3;',
'',
'    RETURN V_COUNT < 1; -- Retorna TRUE se pode continuar, FALSE se deve parar',
'END;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>unistr('Voc\00EA j\00E1 possui um protocolo aberto. &P123_NUMPROTOCOLO.')
,p_validation_condition=>'CANCELAMENTO'
,p_validation_condition_type=>'REQUEST_EQUALS_CONDITION'
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
,p_validation_comment=>'CANCELAMENTO'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(170061111836182205)
,p_name=>'msg_alert'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P123_MOTIVOS'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(170061561328182210)
,p_event_id=>wwv_flow_imp.id(170061111836182205)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attribute_02=>'Y'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(170060656366182199)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'PRC_INSERE_PROTOCOLO'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    PKG_RMS_PORTAL.PRC_CRIAR_PROTOCOLO_COMPLETO(P_ID_CANAL_CONTATO               => 3,',
'                                                P_ID_TIPO_SOLICITACAO            => 3,',
'                                                P_ID_EMPRESA                     => 1,',
'                                                P_ID_CLIENTE_BENEFICIARIO        => :GLOBAL_ID_CLIENTE_BENEFICIARIO,',
'                                                P_COMENTARIO                     => :P123_OUTROS,',
'                                                P_ID_CRM_STATUS                  => 9,',
'                                                P_APP_USER                       => :APP_USER,',
'                                                P_ID_PROTOCOLO                   => :P123_ID_PROTOCOLO,',
'                                                P_UF_SOLICITADO                  => UPPER(:P1_UF),',
'                                                P_CIDADE_SOLICITADO              => UPPER(:P1_CIDADE),',
'                                                P_BAIRRO_SOLICITADO              => UPPER(:P1_BAIRRO),',
'                                                P_COMENTARIO_PACIENTE            => :P123_OUTROS,',
'                                                P_ID_CANCELAMENTO_MOTIVO         => :P123_MOTIVOS,',
'                                                P_DATA_CRIACAO                   => LOCALTIMESTAMP,',
'                                                P_USUARIO_CRIACAO                => :APP_USER,',
'                                                PO_NUMERO_PROTOCOLO              => :P123_NUMPROTOCOLO,',
'                                                PO_ID_PROTOCOLO                  => :P123_ID_PROTOCOLO,',
'                                                PO_ID_PROTOCOLO_TRANSACAO        => :P123_ID_PROTOCOLO_TRANSACAO',
'                                               );',
'EXCEPTION WHEN OTHERS THEN',
'       apex_error.add_error(p_message => SQLERRM, p_display_location => apex_error.c_inline_in_notification);',
'END;',
'',
'',
'--     BEGIN',
'--         PKG_CRM_PROTOCOLO.PRC_CRIA_PROTOCOLO_V2(P_ID_CANAL_CONTATO               => 3,',
'--                                                   P_ID_TIPO_SOLICITACAO          => 3,',
'--                                                   P_ID_EMPRESA                   => 1,',
'--                                                   P_ID_CLIENTE_BENEFICIARIO      => :GLOBAL_ID_CLIENTE_BENEFICIARIO,',
'--                                                   P_COMENTARIO                   => :P123_OUTROS,',
'--                                                   P_ID_CANAL_CONTATO_RETORNO     => NULL,',
'--                                                   P_PREFERENCIA_HORARIO_RETORNO  => NULL,',
'--                                                   P_PREFERENCIA_DIA_RETORNO      => NULL,',
'--                                                   P_ID_CRM_STATUS                => 9,',
'--                                                   P_USUARIO_CRIACAO              => :APP_USER,',
'--                                                   P_ID_ESPECIALIDADE             => NULL,',
'--                                                   P_ID_ESPECIALIDADE_CATEGORIA   => NULL,',
'--                                                   P_PROFISSIONAL_SEXO_SOLICITADO => NULL,',
'--                                                   P_ID_AGENDAMENTO_TELECONSULTA  => NULL,',
'--                                                   P_MOTIVO_DUVIDA_INFORMACAO     => NULL,',
'--                                                   P_SUBMOTIVOS                   => NULL,',
'--                                                   PO_ID_PROTOCOLO                => :P123_ID_PROTOCOLO',
'--                                                 );',
'--     EXCEPTION WHEN OTHERS THEN',
'--        apex_error.add_error(p_message => SQLERRM, p_display_location => apex_error.c_inline_in_notification);',
'--     END;',
'--     BEGIN',
'--         PKG_CRM_PROTOCOLO.PRC_CRIA_TRANSACAO_V2(P_ID_TIPO_SOLICITACAO           => 3,',
'--                                                 P_ID_PROTOCOLO                  => :P123_ID_PROTOCOLO,',
'--                                                 P_SINTOMAS                      => NULL,',
'--                                                 P_UF_SOLICITADO                 => UPPER(:P1_UF),',
'--                                                 P_CIDADE_SOLICITADO             => UPPER(:P1_CIDADE),',
'--                                                 P_BAIRRO_SOLICITADO             => UPPER(:P1_BAIRRO),',
'--                                                 P_AREA_AFETADA_RECLAMACAO       => NULL,',
'--                                                 P_COMENTARIO_PACIENTE           => :P123_OUTROS,',
'--                                                 P_COMENTARIO_INTERNO            => NULL,',
'--                                                 P_TEMPO_ATENDIMENTO             => NULL,',
'--                                                 P_ID_CANCELAMENTO_MOTIVO        => :P123_MOTIVOS,',
'--                                                 P_ID_RECLAMACAO_MOTIVO          => NULL,',
'--                                                 P_ID_CRM_STATUS                 => 9,',
'--                                                 P_DATA_CRIACAO                  => LOCALTIMESTAMP,',
'--                                                 P_USUARIO_CRIACAO               => :APP_USER,',
'--                                                 P_EXAMES_SOLICITADOS            => NULL, ',
'--                                                 P_ID_SUB_CANCELAMENTO_MOTIVO    => NULL,',
'--                                                 PO_ID_PROTOCOLO_TRANSACAO       => :P123_ID_PROTOCOLO_TRANSACAO);',
'--     EXCEPTION WHEN OTHERS THEN',
unistr('--         RAISE_APPLICATION_ERROR(-20001, ''N\00E3o foi poss\00EDvel criar a movimenta\00E7\00E3o, por favor verifique o erro ''|| SQLERRM);'),
'--     END;',
'    ',
'--     IF :P123_ID_PROTOCOLO IS NOT NULL THEN',
'--     SELECT NUMERO_PROTOCOLO',
'--       INTO :P123_NUMPROTOCOLO',
'--       FROM CRM_PROTOCOLO',
'--      WHERE ID_PROTOCOLO = :P123_ID_PROTOCOLO;',
'--    END IF;',
'-- END;',
'',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CANCELAMENTO'
,p_process_when_type=>'REQUEST_EQUALS_CONDITION'
,p_process_success_message=>unistr('Cancelamento est\00E1 em processamento. Protocolo &P123_NUMPROTOCOLO.')
,p_internal_uid=>50928223163140016
);
wwv_flow_imp.component_end;
end;
/
