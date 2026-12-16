Feature: TEST BUG FIX FOR PAG-110

    Background:
        Given systems up

#IMPLEMENTAZINE step.py MANCANTE
#    @ALL @PAG_110 @PAG_110_1 @after
#    Scenario: NMU flow KO, FLOW con PA Old e PSP vp2 PPAL, FLOW: checkPosition con 1 nav, activateV2 -> paaAttivaRPT, nodoInviaRPT, closeV2 -> pspNotifyPaymentV2 con paypalPayment in timeout, mod3CancelV1 -> SPRv2+ SPRv2 con outcome KO
#        Given generic update through the query param_update_generic_where_condition of the table STAZIONI the parameter INVIO_RT_ISTANTANEO = 'Y', with where condition OBJ_ID = '16635' under macro update_query on db nodo_cfg
#        And generic update through the query param_update_generic_where_condition of the table CANALI_NODO the parameter VERSIONE_PRIMITIVE = '2', with where condition OBJ_ID = '16649' under macro update_query on db nodo_cfg
#        And nodo-dei-pagamenti has config parameter default_durata_estensione_token_IO set to 1000
#        And nodo-dei-pagamenti has config parameter closePaymentV2DenyListTipoVersamento set to empty
#        And waiting after triggered refresh job ALL
#        And from body with datatable horizontal checkPositionBody initial JSON checkPosition
#            | fiscalCode                  | noticeNumber |
#            | #creditor_institution_code# | 312#iuv#     |
#        When WISP sends rest POST checkPosition_json to nodo-dei-pagamenti
#        Then verify the HTTP status code of checkPosition response is 200
#        And check outcome is OK of checkPosition response
#        Given from body with datatable horizontal activatePaymentNoticeV2Body_noOptional initial XML activatePaymentNoticeV2
#            | idPSP          | idBrokerPSP       | idChannel         | password   | fiscalCode                  | noticeNumber | amount |
#            | #pspEcommerce# | #brokerEcommerce# | #canaleEcommerce# | #password# | #creditor_institution_code# | 312$iuv      | 10.00  |
#        And from body with datatable horizontal paaAttivaRPT_noOptional initial XML paaAttivaRPT
#            | esito | importoSingoloVersamento |
#            | OK    | 10.00                    |
#        And EC replies to nodo-dei-pagamenti with the paaAttivaRPT
#        When psp sends SOAP activatePaymentNoticeV2 to nodo-dei-pagamenti
#        Then check outcome is OK of activatePaymentNoticeV2 response
#        Given RPT generation RPT_generation with datatable vertical
#            | identificativoDominio             | #creditor_institution_code_old#               |
#            | identificativoStazioneRichiedente | #id_station_old#                              |
#            | dataOraMessaggioRichiesta         | 2016-09-16T11:24:10                           |
#            | dataEsecuzionePagamento           | 2016-09-16                                    |
#            | importoTotaleDaVersare            | $activatePaymentNoticeV2.amount               |
#            | identificativoUnivocoVersamento   | 12$iuv                                        |
#            | codiceContestoPagamento           | $activatePaymentNoticeV2Response.paymentToken |
#            | importoSingoloVersamento          | $activatePaymentNoticeV2.amount               |
#        And from body with datatable vertical nodoInviaRPTBody_noOptional initial XML nodoInviaRPT
#            | identificativoIntermediarioPA         | #id_broker_old#                               |
#            | identificativoStazioneIntermediarioPA | #id_station_old#                              |
#            | identificativoDominio                 | #creditor_institution_code#                   |
#            | identificativoUnivocoVersamento       | 12$iuv                                        |
#            | codiceContestoPagamento               | $activatePaymentNoticeV2Response.paymentToken |
#            | password                              | #password#                                    |
#            | identificativoPSP                     | #psp_AGID#                                    |
#            | identificativoIntermediarioPSP        | #broker_AGID#                                 |
#            | identificativoCanale                  | #canale_AGID_02#                              |
#            | rpt                                   | $rptAttachment                                |
#        When EC sends SOAP nodoInviaRPT to nodo-dei-pagamenti
#        Then check esito is OK of nodoInviaRPT response
#        Given from body with datatable vertical pspNotifyPaymentV2_Timeout_noOptional initial XML pspNotifyPaymentV2
#            | delay | 10000 |
#        And PSP replies to nodo-dei-pagamenti with the pspNotifyPaymentV2
#        Given from body with datatable vertical closePaymentV2Body_PPAL initial json v2/closepayment
#            | token1                | $activatePaymentNoticeV2Response.paymentToken |
#            | outcome               | OK                                            |
#            | idPSP                 | #psp#                                         |
#            | idBrokerPSP           | #id_broker_psp#                               |
#            | idChannel             | #canale_IMMEDIATO_MULTIBENEFICIARIO#          |
#            | paymentMethod         | PPAL                                          |
#            | transactionId         | #transaction_id#                              |
#            | totalAmountExt        | 12                                            |
#            | feeExt                | 2                                             |
#            | primaryCiIncurredFee  | 1                                             |
#            | idBundle              | 0bf0c282-3054-11ed-af20-acde48001122          |
#            | idCiBundle            | 0bf0c35e-3054-11ed-af20-acde48001122          |
#            | timestampOperationExt | 2023-11-30T12:46:46.554+01:00                 |
#            | transId               | #transaction_id#                              |
#            | pspTransactionId      | #psp_transaction_id#                          |
#            | totalAmount1          | 12                                            |
#            | fee1                  | 2                                             |
#            | timestampOperation1   | 2021-07-09T17:06:03                           |
#        When WISP sends rest POST v2/closepayment_json to nodo-dei-pagamenti
#        Then verify the HTTP status code of v2/closepayment response is 200
#        And check outcome is OK of v2/closepayment response
#        And wait 12 seconds for expiration
#        When job mod3CancelV1 triggered after 4 seconds
#        Then verify the HTTP status code of mod3CancelV1 response is 200
#        And wait 5 seconds for expiration
#        # RPT
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column           | value                                        |
#            | CANALE           | $nodoInviaRPT.identificativoCanale           |
#            | PSP              | $nodoInviaRPT.identificativoPSP              |
#            | INTERMEDIARIOPSP | $nodoInviaRPT.identificativoIntermediarioPSP |
#            | TIPO_VERSAMENTO  | PO                                           |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table RPT retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys | where_values                                  |
#            | IUV        | $nodoInviaRPT.identificativoUnivocoVersamento |
#        # POSITION_ACTIVATE
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column                | value                                         |
#            | ID                    | NotNone                                       |
#            | CREDITOR_REFERENCE_ID | 12$iuv                                        |
#            | PSP_ID                | #psp#                                         |
#            | PAYMENT_TOKEN         | $activatePaymentNoticeV2Response.paymentToken |
#            | TOKEN_VALID_FROM      | NotNone                                       |
#            | TOKEN_VALID_TO        | NotNone                                       |
#            | DUE_DATE              | None                                          |
#            | AMOUNT                | $activatePaymentNoticeV2.amount               |
#            | INSERTED_TIMESTAMP    | NotNone                                       |
#            | UPDATED_TIMESTAMP     | NotNone                                       |
#            | INSERTED_BY           | activatePaymentNoticeV2                       |
#            | UPDATED_BY            | closePayment-v2                               |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table POSITION_ACTIVATE retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys     | where_values                          |
#            | NOTICE_ID      | $activatePaymentNoticeV2.noticeNumber |
#            | PA_FISCAL_CODE | $nodoInviaRPT.identificativoDominio   |
#        # POSITION_SERVICE
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column             | value                   |
#            | ID                 | NotNone                 |
#            | DESCRIPTION        | NotNone                 |
#            | COMPANY_NAME       | NotNone                 |
#            | OFFICE_NAME        | None                    |
#            | DEBTOR_ID          | NotNone                 |
#            | INSERTED_TIMESTAMP | NotNone                 |
#            | UPDATED_TIMESTAMP  | NotNone                 |
#            | INSERTED_BY        | activatePaymentNoticeV2 |
#            | UPDATED_BY         | activatePaymentNoticeV2 |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table POSITION_SERVICE retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys     | where_values                          |
#            | NOTICE_ID      | $activatePaymentNoticeV2.noticeNumber |
#            | PA_FISCAL_CODE | $nodoInviaRPT.identificativoDominio   |
#        # POSITION_PAYMENT_PLAN
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column                | value                           |
#            | ID                    | NotNone                         |
#            | CREDITOR_REFERENCE_ID | 12$iuv                          |
#            | DUE_DATE              | NotNone                         |
#            | RETENTION_DATE        | None                            |
#            | AMOUNT                | $activatePaymentNoticeV2.amount |
#            | FLAG_FINAL_PAYMENT    | Y                               |
#            | INSERTED_TIMESTAMP    | NotNone                         |
#            | UPDATED_TIMESTAMP     | NotNone                         |
#            | METADATA              | None                            |
#            | FK_POSITION_SERVICE   | NotNone                         |
#            | INSERTED_BY           | activatePaymentNoticeV2         |
#            | UPDATED_BY            | activatePaymentNoticeV2         |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table POSITION_PAYMENT_PLAN retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys     | where_values                          |
#            | NOTICE_ID      | $activatePaymentNoticeV2.noticeNumber |
#            | PA_FISCAL_CODE | $nodoInviaRPT.identificativoDominio   |
#        # POSITION_PAYMENT
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column                     | value                                         |
#            | ID                         | NotNone                                       |
#            | CREDITOR_REFERENCE_ID      | 12$iuv                                        |
#            | PAYMENT_TOKEN              | $activatePaymentNoticeV2Response.paymentToken |
#            | BROKER_PA_ID               | $nodoInviaRPT.identificativoDominio           |
#            | STATION_ID                 | #id_station_old#                              |
#            | STATION_VERSION            | 1                                             |
#            | PSP_ID                     | #psp#                                         |
#            | BROKER_PSP_ID              | #id_broker_psp#                               |
#            | CHANNEL_ID                 | #canale_IMMEDIATO_MULTIBENEFICIARIO#          |
#            | AMOUNT                     | $activatePaymentNoticeV2.amount               |
#            | FEE                        | 2                                             |
#            | OUTCOME                    | None                                          |
#            | PAYMENT_METHOD             | PPAL                                          |
#            | PAYMENT_CHANNEL            | WISP                                          |
#            | TRANSFER_DATE              | None                                          |
#            | PAYER_ID                   | None                                          |
#            | INSERTED_TIMESTAMP         | NotNone                                       |
#            | UPDATED_TIMESTAMP          | NotNone                                       |
#            | FK_PAYMENT_PLAN            | NotNone                                       |
#            | RPT_ID                     | NotNone                                       |
#            | PAYMENT_TYPE               | MOD3                                          |
#            | CARRELLO_ID                | None                                          |
#            | ORIGINAL_PAYMENT_TOKEN     | None                                          |
#            | FLAG_IO                    | N                                             |
#            | RICEVUTA_PM                | Y                                             |
#            | FLAG_PAYPAL                | N                                             |
#            | FLAG_ACTIVATE_RESP_MISSING | None                                          |
#            | TRANSACTION_ID             | $transaction_id                               |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table POSITION_PAYMENT retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys     | where_values                          |
#            | NOTICE_ID      | $activatePaymentNoticeV2.noticeNumber |
#            | PA_FISCAL_CODE | $nodoInviaRPT.identificativoDominio   |
#        # POSITION_TRANSFER
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column                   | value                               |
#            | ID                       | NotNone                             |
#            | CREDITOR_REFERENCE_ID    | 12$iuv                              |
#            | PA_FISCAL_CODE_SECONDARY | $nodoInviaRPT.identificativoDominio |
#            | IBAN                     | IT45R0760103200000000001016         |
#            | AMOUNT                   | $activatePaymentNoticeV2.amount     |
#            | REMITTANCE_INFORMATION   | NotNone                             |
#            | TRANSFER_CATEGORY        | NotNone                             |
#            | TRANSFER_IDENTIFIER      | 1                                   |
#            | VALID                    | Y                                   |
#            | FK_POSITION_PAYMENT      | NotNone                             |
#            | INSERTED_TIMESTAMP       | NotNone                             |
#            | UPDATED_TIMESTAMP        | NotNone                             |
#            | FK_PAYMENT_PLAN          | NotNone                             |
#            | INSERTED_BY              | activatePaymentNoticeV2             |
#            | UPDATED_BY               | nodoInviaRPT                        |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table POSITION_TRANSFER retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys     | where_values                          |
#            | NOTICE_ID      | $activatePaymentNoticeV2.noticeNumber |
#            | PA_FISCAL_CODE | $nodoInviaRPT.identificativoDominio   |
#        # POSITION_PAYMENT_STATUS
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column                | value                                                                     |
#            | ID                    | NotNone                                                                   |
#            | CREDITOR_REFERENCE_ID | 12$iuv                                                                    |
#            | PAYMENT_TOKEN         | $activatePaymentNoticeV2Response.paymentToken                             |
#            | STATUS                | PAYING,PAYING_RPT,PAYMENT_RESERVED,PAYMENT_SENT,PAYMENT_UNKNOWN,CANCELLED |
#            | INSERTED_TIMESTAMP    | NotNone                                                                   |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table POSITION_PAYMENT_STATUS retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys     | where_values                          |
#            | NOTICE_ID      | $activatePaymentNoticeV2.noticeNumber |
#            | PA_FISCAL_CODE | $nodoInviaRPT.identificativoDominio   |
#            | ORDER BY       | INSERTED_TIMESTAMP,ID ASC             |
#        And verify 6 record for the table POSITION_PAYMENT_STATUS retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys | where_values                          |
#            | NOTICE_ID  | $activatePaymentNoticeV2.noticeNumber |
#        # POSITION_PAYMENT_STATUS_SNAPSHOT
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column                | value                                         |
#            | ID                    | NotNone                                       |
#            | FK_POSITION_PAYMENT   | NotNone                                       |
#            | CREDITOR_REFERENCE_ID | 12$iuv                                        |
#            | PAYMENT_TOKEN         | $activatePaymentNoticeV2Response.paymentToken |
#            | STATUS                | CANCELLED                                     |
#            | INSERTED_TIMESTAMP    | NotNone                                       |
#            | UPDATED_TIMESTAMP     | NotNone                                       |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table POSITION_PAYMENT_STATUS_SNAPSHOT retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys     | where_values                          |
#            | NOTICE_ID      | $activatePaymentNoticeV2.noticeNumber |
#            | PA_FISCAL_CODE | $nodoInviaRPT.identificativoDominio   |
#            | ORDER BY       | ID ASC                                |
#        And verify 1 record for the table POSITION_PAYMENT_STATUS_SNAPSHOT retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys | where_values                          |
#            | NOTICE_ID  | $activatePaymentNoticeV2.noticeNumber |
#        # POSITION_STATUS
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column             | value           |
#            | ID                 | NotNone         |
#            | STATUS             | PAYING,INSERTED |
#            | INSERTED_TIMESTAMP | NotNone         |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table POSITION_STATUS retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys     | where_values                          |
#            | NOTICE_ID      | $activatePaymentNoticeV2.noticeNumber |
#            | PA_FISCAL_CODE | $nodoInviaRPT.identificativoDominio   |
#            | ORDER BY       | INSERTED_TIMESTAMP,ID ASC             |
#        And verify 2 record for the table POSITION_STATUS retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys | where_values                          |
#            | NOTICE_ID  | $activatePaymentNoticeV2.noticeNumber |
#        # POSITION_STATUS_SNAPSHOT
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column              | value    |
#            | ID                  | NotNone  |
#            | STATUS              | INSERTED |
#            | INSERTED_TIMESTAMP  | NotNone  |
#            | UPDATED_TIMESTAMP   | NotNone  |
#            | FK_POSITION_SERVICE | NotNone  |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table POSITION_STATUS_SNAPSHOT retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys     | where_values                          |
#            | NOTICE_ID      | $activatePaymentNoticeV2.noticeNumber |
#            | PA_FISCAL_CODE | $nodoInviaRPT.identificativoDominio   |
#            | ORDER BY       | ID ASC                                |
#        And verify 1 record for the table POSITION_STATUS_SNAPSHOT retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys | where_values                          |
#            | NOTICE_ID  | $activatePaymentNoticeV2.noticeNumber |
#        # PM_SESSION_DATA
#        And verify 0 record for the table PM_SESSION_DATA retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys  | where_values                                  |
#            | ID_SESSIONE | $activatePaymentNoticeV2Response.paymentToken |
#        # PM_METADATA
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column         | value                                                                                       |
#            | TRANSACTION_ID | $transaction_id                                                                             |
#            | KEY            | Token,Tipo versamento,pspTransactionId,timestampOperation,totalAmount,transactionId,fee     |
#            | VALUE          | $activatePaymentNoticeV2Response.paymentToken,PPAL,NotNone,2021-07-09T17:06:03,12,NotNone,2 |
#            | INSERTED_BY    | closePayment-v2                                                                             |
#            | UPDATED_BY     | closePayment-v2                                                                             |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table PM_METADATA retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys     | where_values    |
#            | TRANSACTION_ID | $transaction_id |
#            | ORDER BY       | ID ASC          |
#        # STATI_RPT
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column | value                                                                                                     |
#            | STATO  | RPT_RICEVUTA_NODO,RPT_ACCETTATA_NODO,RPT_PARCHEGGIATA_NODO,RT_GENERATA_NODO,RT_INVIATA_PA,RT_ACCETTATA_PA |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table STATI_RPT retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys | where_values                                  |
#            | IUV        | $nodoInviaRPT.identificativoUnivocoVersamento |
#            | ORDER BY   | INSERTED_TIMESTAMP,ID ASC                     |
#        And verify 6 record for the table STATI_RPT retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys | where_values                                  |
#            | IUV        | $nodoInviaRPT.identificativoUnivocoVersamento |
#        # STATI_RPT_SNAPSHOT
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column | value           |
#            | STATO  | RT_ACCETTATA_PA |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table STATI_RPT_SNAPSHOT retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys | where_values                                  |
#            | IUV        | $nodoInviaRPT.identificativoUnivocoVersamento |
#            | ORDER BY   | INSERTED_TIMESTAMP ASC                        |
#        And verify 1 record for the table STATI_RPT_SNAPSHOT retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys | where_values                                  |
#            | IUV        | $nodoInviaRPT.identificativoUnivocoVersamento |
#        # RE #####
#        # activatePaymentNoticeV2 REQ
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | activatePaymentNoticeV2                       |
#            | SOTTO_TIPO_EVENTO  | REQ                                           |
#            | ESITO              | RICEVUTA                                      |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve xml PAYLOAD at position 0 and save it under the key activatePaymentNoticeV2Req
#        And from $activatePaymentNoticeV2Req.idPSP xml check value #pspEcommerce# in position 0
#        And from $activatePaymentNoticeV2Req.idBrokerPSP xml check value #brokerEcommerce# in position 0
#        And from $activatePaymentNoticeV2Req.idChannel xml check value #canaleEcommerce# in position 0
#        And from $activatePaymentNoticeV2Req.password xml check value #password# in position 0
#        And from $activatePaymentNoticeV2Req.qrCode.fiscalCode xml check value $activatePaymentNoticeV2.fiscalCode in position 0
#        And from $activatePaymentNoticeV2Req.qrCode.noticeNumber xml check value $activatePaymentNoticeV2.noticeNumber in position 0
#        And from $activatePaymentNoticeV2Req.amount xml check value $activatePaymentNoticeV2.amount in position 0
#        # activatePaymentNoticeV2 RESP
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | activatePaymentNoticeV2                       |
#            | SOTTO_TIPO_EVENTO  | RESP                                          |
#            | ESITO              | INVIATA                                       |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve xml PAYLOAD at position 0 and save it under the key activatePaymentNoticeV2Resp
#        And from $activatePaymentNoticeV2Resp.outcome xml check value OK in position 0
#        And from $activatePaymentNoticeV2Resp.totalAmount xml check value $activatePaymentNoticeV2.amount in position 0
#        And from $activatePaymentNoticeV2Resp.paymentDescription xml check value NotNone in position 0
#        And from $activatePaymentNoticeV2Resp.fiscalCodePA xml check value $activatePaymentNoticeV2.fiscalCode in position 0
#        And from $activatePaymentNoticeV2Resp.paymentToken xml check value $activatePaymentNoticeV2Response.paymentToken in position 0
#        And from $activatePaymentNoticeV2Resp.transferList.transfer.idTransfer xml check value 1 in position 0
#        And from $activatePaymentNoticeV2Resp.transferList.transfer.transferAmount xml check value $activatePaymentNoticeV2.amount in position 0
#        And from $activatePaymentNoticeV2Resp.transferList.transfer.fiscalCodePA xml check value $activatePaymentNoticeV2.fiscalCode in position 1
#        And from $activatePaymentNoticeV2Resp.transferList.transfer.IBAN xml check value IT45R0760103200000000001016 in position 0
#        And from $activatePaymentNoticeV2Resp.transferList.transfer.remittanceInformation xml check value NotNone in position 0
#        And from $activatePaymentNoticeV2Resp.creditorReferenceId xml check value 12$iuv in position 0
#        # paaAttivaRPT REQ
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | paaAttivaRPT                                  |
#            | SOTTO_TIPO_EVENTO  | REQ                                           |
#            | ESITO              | INVIATA                                       |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve xml PAYLOAD at position 0 and save it under the key paaAttivaRPTReq
#        And from $paaAttivaRPTReq.identificativoIntermediarioPA xml check value $activatePaymentNoticeV2.fiscalCode in position 0
#        And from $paaAttivaRPTReq.identificativoDominio xml check value $activatePaymentNoticeV2.fiscalCode in position 0
#        And from $paaAttivaRPTReq.identificativoStazioneIntermediarioPA xml check value #id_station_old# in position 0
#        And from $paaAttivaRPTReq.identificativoUnivocoVersamento xml check value 12$iuv in position 0
#        And from $paaAttivaRPTReq.codiceContestoPagamento xml check value $activatePaymentNoticeV2Response.paymentToken in position 0
#        And from $paaAttivaRPTReq.identificativoPSP xml check value #psp_AGID# in position 0
#        And from $paaAttivaRPTReq.datiPagamentoPSP.importoSingoloVersamento xml check value $activatePaymentNoticeV2.amount in position 0
#        And from $paaAttivaRPTReq.identificativoIntermediarioPSP xml check value #broker_AGID# in position 0
#        And from $paaAttivaRPTReq.identificativoCanalePSP xml check value #canale_AGID_02# in position 0
#        # paaAttivaRPT RESP
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | paaAttivaRPT                                  |
#            | SOTTO_TIPO_EVENTO  | RESP                                          |
#            | ESITO              | RICEVUTA                                      |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve xml PAYLOAD at position 0 and save it under the key paaAttivaRPTResp
#        And from $paaAttivaRPTResp.esito xml check value OK in position 0
#        And from $paaAttivaRPTResp.datiPagamentoPA.importoSingoloVersamento xml check value $activatePaymentNoticeV2.amount in position 0
#        And from $paaAttivaRPTResp.datiPagamentoPA.ibanAccredito xml check value IT45R0760103200000000001016 in position 0
#        # nodoInviaRPT REQ
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | nodoInviaRPT                                  |
#            | SOTTO_TIPO_EVENTO  | REQ                                           |
#            | ESITO              | RICEVUTA                                      |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve xml PAYLOAD at position 0 and save it under the key nodoInviaRPTReq
#        And from $nodoInviaRPTReq.identificativoIntermediarioPA xml check value $activatePaymentNoticeV2.fiscalCode in position 0
#        And from $nodoInviaRPTReq.identificativoDominio xml check value $activatePaymentNoticeV2.fiscalCode in position 0
#        And from $nodoInviaRPTReq.identificativoStazioneIntermediarioPA xml check value #id_station_old# in position 0
#        And from $nodoInviaRPTReq.identificativoUnivocoVersamento xml check value 12$iuv in position 0
#        And from $nodoInviaRPTReq.codiceContestoPagamento xml check value $activatePaymentNoticeV2Response.paymentToken in position 0
#        And from $nodoInviaRPTReq.password xml check value #password# in position 0
#        And from $nodoInviaRPTReq.identificativoPSP xml check value #psp_AGID# in position 0
#        And from $nodoInviaRPTReq.identificativoIntermediarioPSP xml check value #broker_AGID# in position 0
#        And from $nodoInviaRPTReq.identificativoCanale xml check value #canale_AGID_02# in position 0
#        And from $nodoInviaRPTReq.rpt xml check value $rptAttachment in position 0
#        # nodoInviaRPT RESP
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | nodoInviaRPT                                  |
#            | SOTTO_TIPO_EVENTO  | RESP                                          |
#            | ESITO              | INVIATA                                       |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve xml PAYLOAD at position 0 and save it under the key nodoInviaRPTResp
#        And from $nodoInviaRPTResp.esito xml check value OK in position 0
#        And from $nodoInviaRPTResp.redirect xml check value 1 in position 0
#        # closePayment-v2 REQ
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | closePayment-v2                               |
#            | SOTTO_TIPO_EVENTO  | REQ                                           |
#            | ESITO              | RICEVUTA                                      |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve json PAYLOAD at position 0 and save it under the key closePaymentv2Req
#        And from $closePaymentv2Req.fee json check value 2.0 in position 0
#        And from $closePaymentv2Req.idBrokerPSP json check value #id_broker_psp# in position 0
#        And from $closePaymentv2Req.idChannel json check value #canale_IMMEDIATO_MULTIBENEFICIARIO# in position 0
#        And from $closePaymentv2Req.idPSP json check value #psp# in position 0
#        And from $closePaymentv2Req.outcome json check value OK in position 0
#        And from $closePaymentv2Req.paymentMethod json check value PPAL in position 0
#        And from $closePaymentv2Req.paymentToken json check value $activatePaymentNoticeV2Response.paymentToken in position 0
#        And from $closePaymentv2Req.totalAmount json check value 12.0 in position 0
#        And from $closePaymentv2Req.additionalPaymentInformations.pspTransactionId json check value NotNone in position 0
#        And from $closePaymentv2Req.additionalPaymentInformations.transactionId json check value NotNone in position 1
#        And from $closePaymentv2Req.additionalPaymentInformations.totalAmount json check value 12.0 in position 1
#        And from $closePaymentv2Req.additionalPaymentInformations.fee json check value 2.0 in position 1
#        And from $closePaymentv2Req.additionalPaymentInformations.timestampOperation json check value NotNone in position 1
#        # closePayment-v2 RESP
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | closePayment-v2                               |
#            | SOTTO_TIPO_EVENTO  | RESP                                          |
#            | ESITO              | INVIATA                                       |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve json PAYLOAD at position 0 and save it under the key closePaymentv2Resp
#        And from $closePaymentv2Resp.outcome json check value OK in position 0
#        # pspNotifyPaymentV2 REQ
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | pspNotifyPaymentV2                            |
#            | SOTTO_TIPO_EVENTO  | REQ                                           |
#            | ESITO              | INVIATA_KO                                    |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve xml PAYLOAD at position 0 and save it under the key pspNotifyPaymentV2Req
#        And from $pspNotifyPaymentV2Req.additionalPaymentInformations.metadata.mapEntry.key xml check value tipoVersamento in position 0
#        And from $pspNotifyPaymentV2Req.additionalPaymentInformations.metadata.mapEntry.value xml check value PPAL in position 0
#        And from $pspNotifyPaymentV2Req.additionalPaymentInformations.metadata.mapEntry.key xml check value pspTransactionId in position 1
#        And from $pspNotifyPaymentV2Req.additionalPaymentInformations.metadata.mapEntry.value xml check value NotNone in position 1
#        And from $pspNotifyPaymentV2Req.additionalPaymentInformations.metadata.mapEntry.key xml check value timestampOperation in position 2
#        And from $pspNotifyPaymentV2Req.additionalPaymentInformations.metadata.mapEntry.value xml check value 2021-07-09T17:06:03 in position 2
#        And from $pspNotifyPaymentV2Req.additionalPaymentInformations.metadata.mapEntry.key xml check value totalAmount in position 3
#        And from $pspNotifyPaymentV2Req.additionalPaymentInformations.metadata.mapEntry.value xml check value 12 in position 3
#        And from $pspNotifyPaymentV2Req.additionalPaymentInformations.metadata.mapEntry.key xml check value transactionId in position 4
#        And from $pspNotifyPaymentV2Req.additionalPaymentInformations.metadata.mapEntry.value xml check value NotNone in position 4
#        And from $pspNotifyPaymentV2Req.additionalPaymentInformations.metadata.mapEntry.key xml check value fee in position 5
#        And from $pspNotifyPaymentV2Req.additionalPaymentInformations.metadata.mapEntry.value xml check value 2 in position 5
#        # paaInviaRT REQ
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | paaInviaRT                                    |
#            | SOTTO_TIPO_EVENTO  | REQ                                           |
#            | ESITO              | INVIATA                                       |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve xml PAYLOAD at position 0 and save it under the key paaInviaRTReq
#        And from $paaInviaRTReq.identificativoIntermediarioPA xml check value $activatePaymentNoticeV2.fiscalCode in position 0
#        And from $paaInviaRTReq.identificativoDominio xml check value $activatePaymentNoticeV2.fiscalCode in position 0
#        And from $paaInviaRTReq.identificativoStazioneIntermediarioPA xml check value #id_station_old# in position 0
#        And from $paaInviaRTReq.identificativoUnivocoVersamento xml check value 12$iuv in position 0
#        And from $paaInviaRTReq.codiceContestoPagamento xml check value $activatePaymentNoticeV2Response.paymentToken in position 0
#        And from $paaInviaRTReq.rt xml check value NotNone in position 0
#        # paaInviaRT RESP
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | paaInviaRT                                    |
#            | SOTTO_TIPO_EVENTO  | RESP                                          |
#            | ESITO              | RICEVUTA                                      |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve xml PAYLOAD at position 0 and save it under the key paaInviaRTResp
#        And from $paaInviaRTResp.esito xml check value OK in position 0
#        # sendPaymentResult-v2 REQ
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | sendPaymentResult-v2                          |
#            | SOTTO_TIPO_EVENTO  | REQ                                           |
#            | ESITO              | INVIATA                                       |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve json PAYLOAD at position 0 and save it under the key sendPaymentResultv2Req
#        And from $sendPaymentResultv2Req.outcome json check value KO in position 0
#        And from $sendPaymentResultv2Req.payments.companyName json check value PA paolo in position 0
#        And from $sendPaymentResultv2Req.payments.creditorReferenceId json check value 12$iuv in position 0
#        And from $sendPaymentResultv2Req.payments.debtor json check value RCCGLD09P09H501E in position 0
#        And from $sendPaymentResultv2Req.payments.description json check value pagamento multibeneficiario in position 0
#        And from $sendPaymentResultv2Req.payments.fiscalCode json check value $activatePaymentNoticeV2.fiscalCode in position 0
#        And from $sendPaymentResultv2Req.payments.paymentToken json check value $activatePaymentNoticeV2Response.paymentToken in position 0


#IMPLEMENTAZINE step.py MANCANTE
#    @ALL  @PAG_110 @PAG_110_2 @after
#    Scenario: NMU flow KO, FLOW con PA Old e PSP vp2 CP, FLOW: checkPosition con 1 nav, activateV2 -> paaAttivaRPT, nodoInviaRPT, closeV2 -> pspNotifyPaymentV2 con CP in timeout, mod3CancelV1 -> SPRv2 con outcome KO
#        Given generic update through the query param_update_generic_where_condition of the table STAZIONI the parameter INVIO_RT_ISTANTANEO = 'Y', with where condition OBJ_ID = '16635' under macro update_query on db nodo_cfg
#        And generic update through the query param_update_generic_where_condition of the table CANALI_NODO the parameter VERSIONE_PRIMITIVE = '2', with where condition OBJ_ID = '16649' under macro update_query on db nodo_cfg
#        And nodo-dei-pagamenti has config parameter default_durata_estensione_token_IO set to 1000
#        And nodo-dei-pagamenti has config parameter closePaymentV2DenyListTipoVersamento set to empty
#        And waiting after triggered refresh job ALL
#        And from body with datatable horizontal checkPositionBody initial JSON checkPosition
#            | fiscalCode                  | noticeNumber |
#            | #creditor_institution_code# | 312#iuv#     |
#        When WISP sends rest POST checkPosition_json to nodo-dei-pagamenti
#        Then verify the HTTP status code of checkPosition response is 200
#        And check outcome is OK of checkPosition response
#        Given from body with datatable horizontal activatePaymentNoticeV2Body_noOptional initial XML activatePaymentNoticeV2
#            | idPSP          | idBrokerPSP       | idChannel         | password   | fiscalCode                  | noticeNumber | amount |
#            | #pspEcommerce# | #brokerEcommerce# | #canaleEcommerce# | #password# | #creditor_institution_code# | 312$iuv      | 10.00  |
#        And from body with datatable horizontal paaAttivaRPT_noOptional initial XML paaAttivaRPT
#            | esito | importoSingoloVersamento |
#            | OK    | 10.00                    |
#        And EC replies to nodo-dei-pagamenti with the paaAttivaRPT
#        When psp sends SOAP activatePaymentNoticeV2 to nodo-dei-pagamenti
#        Then check outcome is OK of activatePaymentNoticeV2 response
#        Given RPT generation RPT_generation with datatable vertical
#            | identificativoDominio             | #creditor_institution_code_old#               |
#            | identificativoStazioneRichiedente | #id_station_old#                              |
#            | dataOraMessaggioRichiesta         | 2016-09-16T11:24:10                           |
#            | dataEsecuzionePagamento           | 2016-09-16                                    |
#            | importoTotaleDaVersare            | $activatePaymentNoticeV2.amount               |
#            | identificativoUnivocoVersamento   | 12$iuv                                        |
#            | codiceContestoPagamento           | $activatePaymentNoticeV2Response.paymentToken |
#            | importoSingoloVersamento          | $activatePaymentNoticeV2.amount               |
#        And from body with datatable vertical nodoInviaRPTBody_noOptional initial XML nodoInviaRPT
#            | identificativoIntermediarioPA         | #id_broker_old#                               |
#            | identificativoStazioneIntermediarioPA | #id_station_old#                              |
#            | identificativoDominio                 | #creditor_institution_code#                   |
#            | identificativoUnivocoVersamento       | 12$iuv                                        |
#            | codiceContestoPagamento               | $activatePaymentNoticeV2Response.paymentToken |
#            | password                              | #password#                                    |
#            | identificativoPSP                     | #psp_AGID#                                    |
#            | identificativoIntermediarioPSP        | #broker_AGID#                                 |
#            | identificativoCanale                  | #canale_AGID_02#                              |
#            | rpt                                   | $rptAttachment                                |
#        When EC sends SOAP nodoInviaRPT to nodo-dei-pagamenti
#        Then check esito is OK of nodoInviaRPT response
#        Given from body with datatable vertical pspNotifyPaymentV2_Timeout_noOptional initial XML pspNotifyPaymentV2
#            | delay | 10000 |
#        And PSP replies to nodo-dei-pagamenti with the pspNotifyPaymentV2
#        Given from body with datatable vertical closePaymentV2Body_CP initial json v2/closepayment
#            | token1                | $activatePaymentNoticeV2Response.paymentToken |
#            | outcome               | OK                                            |
#            | idPSP                 | #psp#                                         |
#            | idBrokerPSP           | #id_broker_psp#                               |
#            | idChannel             | #canale_IMMEDIATO_MULTIBENEFICIARIO#          |
#            | paymentMethod         | CP                                            |
#            | transactionId         | #transaction_id#                              |
#            | totalAmountExt        | 12                                            |
#            | feeExt                | 2                                             |
#            | primaryCiIncurredFee  | 1                                             |
#            | idBundle              | 0bf0c282-3054-11ed-af20-acde48001122          |
#            | idCiBundle            | 0bf0c35e-3054-11ed-af20-acde48001122          |
#            | timestampOperationExt | 2023-11-30T12:46:46.554+01:00                 |
#            | rrn                   | 11223344                                      |
#            | outPaymentGateway     | 00                                            |
#            | totalAmount1          | 12                                            |
#            | fee1                  | 2                                             |
#            | timestampOperation1   | 2021-07-09T17:06:03                           |
#            | authorizationCode     | 123456                                        |
#            | paymentGateway        | 00                                            |
#        When WISP sends rest POST v2/closepayment_json to nodo-dei-pagamenti
#        Then verify the HTTP status code of v2/closepayment response is 200
#        And check outcome is OK of v2/closepayment response
#        And wait 12 seconds for expiration
#        When job mod3CancelV1 triggered after 4 seconds
#        Then verify the HTTP status code of mod3CancelV1 response is 200
#        And wait 5 seconds for expiration
#        # RPT
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column           | value                                        |
#            | CANALE           | $nodoInviaRPT.identificativoCanale           |
#            | PSP              | $nodoInviaRPT.identificativoPSP              |
#            | INTERMEDIARIOPSP | $nodoInviaRPT.identificativoIntermediarioPSP |
#            | TIPO_VERSAMENTO  | PO                                           |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table RPT retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys | where_values                                  |
#            | IUV        | $nodoInviaRPT.identificativoUnivocoVersamento |
#        # POSITION_ACTIVATE
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column                | value                                         |
#            | ID                    | NotNone                                       |
#            | CREDITOR_REFERENCE_ID | 12$iuv                                        |
#            | PSP_ID                | #psp#                                         |
#            | PAYMENT_TOKEN         | $activatePaymentNoticeV2Response.paymentToken |
#            | TOKEN_VALID_FROM      | NotNone                                       |
#            | TOKEN_VALID_TO        | NotNone                                       |
#            | DUE_DATE              | None                                          |
#            | AMOUNT                | $activatePaymentNoticeV2.amount               |
#            | INSERTED_TIMESTAMP    | NotNone                                       |
#            | UPDATED_TIMESTAMP     | NotNone                                       |
#            | INSERTED_BY           | activatePaymentNoticeV2                       |
#            | UPDATED_BY            | closePayment-v2                               |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table POSITION_ACTIVATE retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys     | where_values                          |
#            | NOTICE_ID      | $activatePaymentNoticeV2.noticeNumber |
#            | PA_FISCAL_CODE | $nodoInviaRPT.identificativoDominio   |
#        # POSITION_SERVICE
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column             | value                   |
#            | ID                 | NotNone                 |
#            | DESCRIPTION        | NotNone                 |
#            | COMPANY_NAME       | NotNone                 |
#            | OFFICE_NAME        | None                    |
#            | DEBTOR_ID          | NotNone                 |
#            | INSERTED_TIMESTAMP | NotNone                 |
#            | UPDATED_TIMESTAMP  | NotNone                 |
#            | INSERTED_BY        | activatePaymentNoticeV2 |
#            | UPDATED_BY         | activatePaymentNoticeV2 |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table POSITION_SERVICE retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys     | where_values                          |
#            | NOTICE_ID      | $activatePaymentNoticeV2.noticeNumber |
#            | PA_FISCAL_CODE | $nodoInviaRPT.identificativoDominio   |
#        # POSITION_PAYMENT_PLAN
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column                | value                           |
#            | ID                    | NotNone                         |
#            | CREDITOR_REFERENCE_ID | 12$iuv                          |
#            | DUE_DATE              | NotNone                         |
#            | RETENTION_DATE        | None                            |
#            | AMOUNT                | $activatePaymentNoticeV2.amount |
#            | FLAG_FINAL_PAYMENT    | Y                               |
#            | INSERTED_TIMESTAMP    | NotNone                         |
#            | UPDATED_TIMESTAMP     | NotNone                         |
#            | METADATA              | None                            |
#            | FK_POSITION_SERVICE   | NotNone                         |
#            | INSERTED_BY           | activatePaymentNoticeV2         |
#            | UPDATED_BY            | activatePaymentNoticeV2         |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table POSITION_PAYMENT_PLAN retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys     | where_values                          |
#            | NOTICE_ID      | $activatePaymentNoticeV2.noticeNumber |
#            | PA_FISCAL_CODE | $nodoInviaRPT.identificativoDominio   |
#        # POSITION_PAYMENT
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column                     | value                                         |
#            | ID                         | NotNone                                       |
#            | CREDITOR_REFERENCE_ID      | 12$iuv                                        |
#            | PAYMENT_TOKEN              | $activatePaymentNoticeV2Response.paymentToken |
#            | BROKER_PA_ID               | $nodoInviaRPT.identificativoDominio           |
#            | STATION_ID                 | #id_station_old#                              |
#            | STATION_VERSION            | 1                                             |
#            | PSP_ID                     | #psp#                                         |
#            | BROKER_PSP_ID              | #id_broker_psp#                               |
#            | CHANNEL_ID                 | #canale_IMMEDIATO_MULTIBENEFICIARIO#          |
#            | AMOUNT                     | $activatePaymentNoticeV2.amount               |
#            | FEE                        | 2                                             |
#            | OUTCOME                    | None                                          |
#            | PAYMENT_METHOD             | CP                                            |
#            | PAYMENT_CHANNEL            | WISP                                          |
#            | TRANSFER_DATE              | None                                          |
#            | PAYER_ID                   | None                                          |
#            | INSERTED_TIMESTAMP         | NotNone                                       |
#            | UPDATED_TIMESTAMP          | NotNone                                       |
#            | FK_PAYMENT_PLAN            | NotNone                                       |
#            | RPT_ID                     | NotNone                                       |
#            | PAYMENT_TYPE               | MOD3                                          |
#            | CARRELLO_ID                | None                                          |
#            | ORIGINAL_PAYMENT_TOKEN     | None                                          |
#            | FLAG_IO                    | N                                             |
#            | RICEVUTA_PM                | Y                                             |
#            | FLAG_PAYPAL                | N                                             |
#            | FLAG_ACTIVATE_RESP_MISSING | None                                          |
#            | TRANSACTION_ID             | $transaction_id                               |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table POSITION_PAYMENT retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys     | where_values                          |
#            | NOTICE_ID      | $activatePaymentNoticeV2.noticeNumber |
#            | PA_FISCAL_CODE | $nodoInviaRPT.identificativoDominio   |
#        # POSITION_TRANSFER
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column                   | value                               |
#            | ID                       | NotNone                             |
#            | CREDITOR_REFERENCE_ID    | 12$iuv                              |
#            | PA_FISCAL_CODE_SECONDARY | $nodoInviaRPT.identificativoDominio |
#            | IBAN                     | IT45R0760103200000000001016         |
#            | AMOUNT                   | $activatePaymentNoticeV2.amount     |
#            | REMITTANCE_INFORMATION   | NotNone                             |
#            | TRANSFER_CATEGORY        | NotNone                             |
#            | TRANSFER_IDENTIFIER      | 1                                   |
#            | VALID                    | Y                                   |
#            | FK_POSITION_PAYMENT      | NotNone                             |
#            | INSERTED_TIMESTAMP       | NotNone                             |
#            | UPDATED_TIMESTAMP        | NotNone                             |
#            | FK_PAYMENT_PLAN          | NotNone                             |
#            | INSERTED_BY              | activatePaymentNoticeV2             |
#            | UPDATED_BY               | nodoInviaRPT                        |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table POSITION_TRANSFER retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys     | where_values                          |
#            | NOTICE_ID      | $activatePaymentNoticeV2.noticeNumber |
#            | PA_FISCAL_CODE | $nodoInviaRPT.identificativoDominio   |
#        # POSITION_PAYMENT_STATUS
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column                | value                                                                     |
#            | ID                    | NotNone                                                                   |
#            | CREDITOR_REFERENCE_ID | 12$iuv                                                                    |
#            | PAYMENT_TOKEN         | $activatePaymentNoticeV2Response.paymentToken                             |
#            | STATUS                | PAYING,PAYING_RPT,PAYMENT_RESERVED,PAYMENT_SENT,PAYMENT_UNKNOWN,CANCELLED |
#            | INSERTED_TIMESTAMP    | NotNone                                                                   |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table POSITION_PAYMENT_STATUS retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys     | where_values                          |
#            | NOTICE_ID      | $activatePaymentNoticeV2.noticeNumber |
#            | PA_FISCAL_CODE | $nodoInviaRPT.identificativoDominio   |
#            | ORDER BY       | INSERTED_TIMESTAMP,ID ASC             |
#        And verify 6 record for the table POSITION_PAYMENT_STATUS retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys | where_values                          |
#            | NOTICE_ID  | $activatePaymentNoticeV2.noticeNumber |
#        # POSITION_PAYMENT_STATUS_SNAPSHOT
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column                | value                                         |
#            | ID                    | NotNone                                       |
#            | FK_POSITION_PAYMENT   | NotNone                                       |
#            | CREDITOR_REFERENCE_ID | 12$iuv                                        |
#            | PAYMENT_TOKEN         | $activatePaymentNoticeV2Response.paymentToken |
#            | STATUS                | CANCELLED                                     |
#            | INSERTED_TIMESTAMP    | NotNone                                       |
#            | UPDATED_TIMESTAMP     | NotNone                                       |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table POSITION_PAYMENT_STATUS_SNAPSHOT retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys     | where_values                          |
#            | NOTICE_ID      | $activatePaymentNoticeV2.noticeNumber |
#            | PA_FISCAL_CODE | $nodoInviaRPT.identificativoDominio   |
#            | ORDER BY       | ID ASC                                |
#        And verify 1 record for the table POSITION_PAYMENT_STATUS_SNAPSHOT retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys | where_values                          |
#            | NOTICE_ID  | $activatePaymentNoticeV2.noticeNumber |
#        # POSITION_STATUS
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column             | value           |
#            | ID                 | NotNone         |
#            | STATUS             | PAYING,INSERTED |
#            | INSERTED_TIMESTAMP | NotNone         |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table POSITION_STATUS retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys     | where_values                          |
#            | NOTICE_ID      | $activatePaymentNoticeV2.noticeNumber |
#            | PA_FISCAL_CODE | $nodoInviaRPT.identificativoDominio   |
#            | ORDER BY       | INSERTED_TIMESTAMP,ID ASC             |
#        And verify 2 record for the table POSITION_STATUS retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys | where_values                          |
#            | NOTICE_ID  | $activatePaymentNoticeV2.noticeNumber |
#        # POSITION_STATUS_SNAPSHOT
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column              | value    |
#            | ID                  | NotNone  |
#            | STATUS              | INSERTED |
#            | INSERTED_TIMESTAMP  | NotNone  |
#            | UPDATED_TIMESTAMP   | NotNone  |
#            | FK_POSITION_SERVICE | NotNone  |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table POSITION_STATUS_SNAPSHOT retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys     | where_values                          |
#            | NOTICE_ID      | $activatePaymentNoticeV2.noticeNumber |
#            | PA_FISCAL_CODE | $nodoInviaRPT.identificativoDominio   |
#            | ORDER BY       | ID ASC                                |
#        And verify 1 record for the table POSITION_STATUS_SNAPSHOT retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys | where_values                          |
#            | NOTICE_ID  | $activatePaymentNoticeV2.noticeNumber |
#        # PM_SESSION_DATA
#        And verify 0 record for the table PM_SESSION_DATA retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys  | where_values                                  |
#            | ID_SESSIONE | $activatePaymentNoticeV2Response.paymentToken |
#        # PM_METADATA
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column         | value                                                                                                               |
#            | TRANSACTION_ID | $transaction_id                                                                                                     |
#            | KEY            | Token,Tipo versamento,outcomePaymentGateway,timestampOperation,totalAmount,paymentGateway,fee,authorizationCode,rrn |
#            | VALUE          | $activatePaymentNoticeV2Response.paymentToken,CP,00,NotNone,12,00,2,NotNone,NotNone                                 |
#            | INSERTED_BY    | closePayment-v2                                                                                                     |
#            | UPDATED_BY     | closePayment-v2                                                                                                     |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table PM_METADATA retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys     | where_values    |
#            | TRANSACTION_ID | $transaction_id |
#            | ORDER BY       | ID ASC          |
#        # STATI_RPT
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column | value                                                                                                     |
#            | STATO  | RPT_RICEVUTA_NODO,RPT_ACCETTATA_NODO,RPT_PARCHEGGIATA_NODO,RT_GENERATA_NODO,RT_INVIATA_PA,RT_ACCETTATA_PA |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table STATI_RPT retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys | where_values                                  |
#            | IUV        | $nodoInviaRPT.identificativoUnivocoVersamento |
#            | ORDER BY   | INSERTED_TIMESTAMP,ID ASC                     |
#        And verify 6 record for the table STATI_RPT retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys | where_values                                  |
#            | IUV        | $nodoInviaRPT.identificativoUnivocoVersamento |
#        # STATI_RPT_SNAPSHOT
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column | value           |
#            | STATO  | RT_ACCETTATA_PA |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table STATI_RPT_SNAPSHOT retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys | where_values                                  |
#            | IUV        | $nodoInviaRPT.identificativoUnivocoVersamento |
#            | ORDER BY   | INSERTED_TIMESTAMP ASC                        |
#        And verify 1 record for the table STATI_RPT_SNAPSHOT retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys | where_values                                  |
#            | IUV        | $nodoInviaRPT.identificativoUnivocoVersamento |
#        # RE #####
#        # activatePaymentNoticeV2 REQ
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | activatePaymentNoticeV2                       |
#            | SOTTO_TIPO_EVENTO  | REQ                                           |
#            | ESITO              | RICEVUTA                                      |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve xml PAYLOAD at position 0 and save it under the key activatePaymentNoticeV2Req
#        And from $activatePaymentNoticeV2Req.idPSP xml check value #pspEcommerce# in position 0
#        And from $activatePaymentNoticeV2Req.idBrokerPSP xml check value #brokerEcommerce# in position 0
#        And from $activatePaymentNoticeV2Req.idChannel xml check value #canaleEcommerce# in position 0
#        And from $activatePaymentNoticeV2Req.password xml check value #password# in position 0
#        And from $activatePaymentNoticeV2Req.qrCode.fiscalCode xml check value $activatePaymentNoticeV2.fiscalCode in position 0
#        And from $activatePaymentNoticeV2Req.qrCode.noticeNumber xml check value $activatePaymentNoticeV2.noticeNumber in position 0
#        And from $activatePaymentNoticeV2Req.amount xml check value $activatePaymentNoticeV2.amount in position 0
#        # activatePaymentNoticeV2 RESP
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | activatePaymentNoticeV2                       |
#            | SOTTO_TIPO_EVENTO  | RESP                                          |
#            | ESITO              | INVIATA                                       |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve xml PAYLOAD at position 0 and save it under the key activatePaymentNoticeV2Resp
#        And from $activatePaymentNoticeV2Resp.outcome xml check value OK in position 0
#        And from $activatePaymentNoticeV2Resp.totalAmount xml check value $activatePaymentNoticeV2.amount in position 0
#        And from $activatePaymentNoticeV2Resp.paymentDescription xml check value NotNone in position 0
#        And from $activatePaymentNoticeV2Resp.fiscalCodePA xml check value $activatePaymentNoticeV2.fiscalCode in position 0
#        And from $activatePaymentNoticeV2Resp.paymentToken xml check value $activatePaymentNoticeV2Response.paymentToken in position 0
#        And from $activatePaymentNoticeV2Resp.transferList.transfer.idTransfer xml check value 1 in position 0
#        And from $activatePaymentNoticeV2Resp.transferList.transfer.transferAmount xml check value $activatePaymentNoticeV2.amount in position 0
#        And from $activatePaymentNoticeV2Resp.transferList.transfer.fiscalCodePA xml check value $activatePaymentNoticeV2.fiscalCode in position 1
#        And from $activatePaymentNoticeV2Resp.transferList.transfer.IBAN xml check value IT45R0760103200000000001016 in position 0
#        And from $activatePaymentNoticeV2Resp.transferList.transfer.remittanceInformation xml check value NotNone in position 0
#        And from $activatePaymentNoticeV2Resp.creditorReferenceId xml check value 12$iuv in position 0
#        # paaAttivaRPT REQ
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | paaAttivaRPT                                  |
#            | SOTTO_TIPO_EVENTO  | REQ                                           |
#            | ESITO              | INVIATA                                       |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve xml PAYLOAD at position 0 and save it under the key paaAttivaRPTReq
#        And from $paaAttivaRPTReq.identificativoIntermediarioPA xml check value $activatePaymentNoticeV2.fiscalCode in position 0
#        And from $paaAttivaRPTReq.identificativoDominio xml check value $activatePaymentNoticeV2.fiscalCode in position 0
#        And from $paaAttivaRPTReq.identificativoStazioneIntermediarioPA xml check value #id_station_old# in position 0
#        And from $paaAttivaRPTReq.identificativoUnivocoVersamento xml check value 12$iuv in position 0
#        And from $paaAttivaRPTReq.codiceContestoPagamento xml check value $activatePaymentNoticeV2Response.paymentToken in position 0
#        And from $paaAttivaRPTReq.identificativoPSP xml check value #psp_AGID# in position 0
#        And from $paaAttivaRPTReq.datiPagamentoPSP.importoSingoloVersamento xml check value $activatePaymentNoticeV2.amount in position 0
#        And from $paaAttivaRPTReq.identificativoIntermediarioPSP xml check value #broker_AGID# in position 0
#        And from $paaAttivaRPTReq.identificativoCanalePSP xml check value #canale_AGID_02# in position 0
#        # paaAttivaRPT RESP
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | paaAttivaRPT                                  |
#            | SOTTO_TIPO_EVENTO  | RESP                                          |
#            | ESITO              | RICEVUTA                                      |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve xml PAYLOAD at position 0 and save it under the key paaAttivaRPTResp
#        And from $paaAttivaRPTResp.esito xml check value OK in position 0
#        And from $paaAttivaRPTResp.datiPagamentoPA.importoSingoloVersamento xml check value $activatePaymentNoticeV2.amount in position 0
#        And from $paaAttivaRPTResp.datiPagamentoPA.ibanAccredito xml check value IT45R0760103200000000001016 in position 0
#        # nodoInviaRPT REQ
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | nodoInviaRPT                                  |
#            | SOTTO_TIPO_EVENTO  | REQ                                           |
#            | ESITO              | RICEVUTA                                      |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve xml PAYLOAD at position 0 and save it under the key nodoInviaRPTReq
#        And from $nodoInviaRPTReq.identificativoIntermediarioPA xml check value $activatePaymentNoticeV2.fiscalCode in position 0
#        And from $nodoInviaRPTReq.identificativoDominio xml check value $activatePaymentNoticeV2.fiscalCode in position 0
#        And from $nodoInviaRPTReq.identificativoStazioneIntermediarioPA xml check value #id_station_old# in position 0
#        And from $nodoInviaRPTReq.identificativoUnivocoVersamento xml check value 12$iuv in position 0
#        And from $nodoInviaRPTReq.codiceContestoPagamento xml check value $activatePaymentNoticeV2Response.paymentToken in position 0
#        And from $nodoInviaRPTReq.password xml check value #password# in position 0
#        And from $nodoInviaRPTReq.identificativoPSP xml check value #psp_AGID# in position 0
#        And from $nodoInviaRPTReq.identificativoIntermediarioPSP xml check value #broker_AGID# in position 0
#        And from $nodoInviaRPTReq.identificativoCanale xml check value #canale_AGID_02# in position 0
#        And from $nodoInviaRPTReq.rpt xml check value $rptAttachment in position 0
#        # nodoInviaRPT RESP
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | nodoInviaRPT                                  |
#            | SOTTO_TIPO_EVENTO  | RESP                                          |
#            | ESITO              | INVIATA                                       |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve xml PAYLOAD at position 0 and save it under the key nodoInviaRPTResp
#        And from $nodoInviaRPTResp.esito xml check value OK in position 0
#        And from $nodoInviaRPTResp.redirect xml check value 1 in position 0
#        # closePayment-v2 REQ
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | closePayment-v2                               |
#            | SOTTO_TIPO_EVENTO  | REQ                                           |
#            | ESITO              | RICEVUTA                                      |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve json PAYLOAD at position 0 and save it under the key closePaymentv2Req
#        And from $closePaymentv2Req.fee json check value 2.0 in position 0
#        And from $closePaymentv2Req.idBrokerPSP json check value #id_broker_psp# in position 0
#        And from $closePaymentv2Req.idChannel json check value #canale_IMMEDIATO_MULTIBENEFICIARIO# in position 0
#        And from $closePaymentv2Req.idPSP json check value #psp# in position 0
#        And from $closePaymentv2Req.outcome json check value OK in position 0
#        And from $closePaymentv2Req.paymentMethod json check value CP in position 0
#        And from $closePaymentv2Req.paymentToken json check value $activatePaymentNoticeV2Response.paymentToken in position 0
#        And from $closePaymentv2Req.totalAmount json check value 12.0 in position 0
#        And from $closePaymentv2Req.additionalPaymentInformations.authorizationCode json check value NotNone in position 0
#        And from $closePaymentv2Req.additionalPaymentInformations.outcomePaymentGateway json check value 00 in position 0
#        And from $closePaymentv2Req.additionalPaymentInformations.paymentGateway json check value NotNone in position 0
#        And from $closePaymentv2Req.additionalPaymentInformations.rrn json check value NotNone in position 0
#        And from $closePaymentv2Req.additionalPaymentInformations.totalAmount json check value 12.0 in position 1
#        And from $closePaymentv2Req.additionalPaymentInformations.fee json check value 2.0 in position 1
#        And from $closePaymentv2Req.additionalPaymentInformations.timestampOperation json check value NotNone in position 1
#        # closePayment-v2 RESP
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | closePayment-v2                               |
#            | SOTTO_TIPO_EVENTO  | RESP                                          |
#            | ESITO              | INVIATA                                       |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve json PAYLOAD at position 0 and save it under the key closePaymentv2Resp
#        And from $closePaymentv2Resp.outcome json check value OK in position 0
#        # pspNotifyPaymentV2 REQ
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | pspNotifyPaymentV2                            |
#            | SOTTO_TIPO_EVENTO  | REQ                                           |
#            | ESITO              | INVIATA_KO                                    |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve xml PAYLOAD at position 0 and save it under the key pspNotifyPaymentV2Req
#        And from $pspNotifyPaymentV2Req.additionalPaymentInformations.metadata.mapEntry.key xml check value tipoVersamento in position 0
#        And from $pspNotifyPaymentV2Req.additionalPaymentInformations.metadata.mapEntry.value xml check value CP in position 0
#        And from $pspNotifyPaymentV2Req.additionalPaymentInformations.metadata.mapEntry.key xml check value outcomePaymentGateway in position 1
#        And from $pspNotifyPaymentV2Req.additionalPaymentInformations.metadata.mapEntry.value xml check value 00 in position 1
#        And from $pspNotifyPaymentV2Req.additionalPaymentInformations.metadata.mapEntry.key xml check value timestampOperation in position 2
#        And from $pspNotifyPaymentV2Req.additionalPaymentInformations.metadata.mapEntry.value xml check value 2021-07-09T17:06:03 in position 2
#        And from $pspNotifyPaymentV2Req.additionalPaymentInformations.metadata.mapEntry.key xml check value totalAmount in position 3
#        And from $pspNotifyPaymentV2Req.additionalPaymentInformations.metadata.mapEntry.value xml check value 12 in position 3
#        And from $pspNotifyPaymentV2Req.additionalPaymentInformations.metadata.mapEntry.key xml check value paymentGateway in position 4
#        And from $pspNotifyPaymentV2Req.additionalPaymentInformations.metadata.mapEntry.value xml check value 00 in position 4
#        And from $pspNotifyPaymentV2Req.additionalPaymentInformations.metadata.mapEntry.key xml check value fee in position 5
#        And from $pspNotifyPaymentV2Req.additionalPaymentInformations.metadata.mapEntry.value xml check value 2 in position 5
#        And from $pspNotifyPaymentV2Req.additionalPaymentInformations.metadata.mapEntry.key xml check value authorizationCode in position 6
#        And from $pspNotifyPaymentV2Req.additionalPaymentInformations.metadata.mapEntry.value xml check value NotNone in position 6
#        And from $pspNotifyPaymentV2Req.additionalPaymentInformations.metadata.mapEntry.key xml check value rrn in position 7
#        And from $pspNotifyPaymentV2Req.additionalPaymentInformations.metadata.mapEntry.value xml check value NotNone in position 7
#        # paaInviaRT REQ
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | paaInviaRT                                    |
#            | SOTTO_TIPO_EVENTO  | REQ                                           |
#            | ESITO              | INVIATA                                       |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve xml PAYLOAD at position 0 and save it under the key paaInviaRTReq
#        And from $paaInviaRTReq.identificativoIntermediarioPA xml check value $activatePaymentNoticeV2.fiscalCode in position 0
#        And from $paaInviaRTReq.identificativoDominio xml check value $activatePaymentNoticeV2.fiscalCode in position 0
#        And from $paaInviaRTReq.identificativoStazioneIntermediarioPA xml check value #id_station_old# in position 0
#        And from $paaInviaRTReq.identificativoUnivocoVersamento xml check value 12$iuv in position 0
#        And from $paaInviaRTReq.codiceContestoPagamento xml check value $activatePaymentNoticeV2Response.paymentToken in position 0
#        And from $paaInviaRTReq.rt xml check value NotNone in position 0
#        # paaInviaRT RESP
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | paaInviaRT                                    |
#            | SOTTO_TIPO_EVENTO  | RESP                                          |
#            | ESITO              | RICEVUTA                                      |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve xml PAYLOAD at position 0 and save it under the key paaInviaRTResp
#        And from $paaInviaRTResp.esito xml check value OK in position 0
#        # sendPaymentResult-v2 REQ
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | sendPaymentResult-v2                          |
#            | SOTTO_TIPO_EVENTO  | REQ                                           |
#            | ESITO              | INVIATA                                       |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve json PAYLOAD at position 0 and save it under the key sendPaymentResultv2Req
#        And from $sendPaymentResultv2Req.outcome json check value KO in position 0
#        And from $sendPaymentResultv2Req.payments.companyName json check value PA paolo in position 0
#        And from $sendPaymentResultv2Req.payments.creditorReferenceId json check value 12$iuv in position 0
#        And from $sendPaymentResultv2Req.payments.debtor json check value RCCGLD09P09H501E in position 0
#        And from $sendPaymentResultv2Req.payments.description json check value pagamento multibeneficiario in position 0
#        And from $sendPaymentResultv2Req.payments.fiscalCode json check value $activatePaymentNoticeV2.fiscalCode in position 0
#        And from $sendPaymentResultv2Req.payments.paymentToken json check value $activatePaymentNoticeV2Response.paymentToken in position 0





#IMPLEMENTAZINE step.py MANCANTE
#    @ALL  @PAG_110 @PAG_110_3 @after
#    Scenario: NMU flow KO, FLOW con PA Old e PSP vp2 PPAL, FLOW: checkPosition con 1 nav, activateV2 -> paaAttivaRPT, nodoInviaRPT, closeV2 -> pspNotifyPayment con paypalPayment in timeout, mod3CancelV1 -> SPRv2 con outcome KO
#        Given generic update through the query param_update_generic_where_condition of the table STAZIONI the parameter INVIO_RT_ISTANTANEO = 'Y', with where condition OBJ_ID = '16635' under macro update_query on db nodo_cfg
#        And nodo-dei-pagamenti has config parameter default_durata_estensione_token_IO set to 1000
#        And nodo-dei-pagamenti has config parameter closePaymentV2DenyListTipoVersamento set to empty
#        And waiting after triggered refresh job ALL
#        And from body with datatable horizontal checkPositionBody initial JSON checkPosition
#            | fiscalCode                  | noticeNumber |
#            | #creditor_institution_code# | 312#iuv#     |
#        When WISP sends rest POST checkPosition_json to nodo-dei-pagamenti
#        Then verify the HTTP status code of checkPosition response is 200
#        And check outcome is OK of checkPosition response
#        Given from body with datatable horizontal activatePaymentNoticeV2Body_noOptional initial XML activatePaymentNoticeV2
#            | idPSP          | idBrokerPSP       | idChannel         | password   | fiscalCode                  | noticeNumber | amount |
#            | #pspEcommerce# | #brokerEcommerce# | #canaleEcommerce# | #password# | #creditor_institution_code# | 312$iuv      | 10.00  |
#        And from body with datatable horizontal paaAttivaRPT_noOptional initial XML paaAttivaRPT
#            | esito | importoSingoloVersamento |
#            | OK    | 10.00                    |
#        And EC replies to nodo-dei-pagamenti with the paaAttivaRPT
#        When psp sends SOAP activatePaymentNoticeV2 to nodo-dei-pagamenti
#        Then check outcome is OK of activatePaymentNoticeV2 response
#        Given RPT generation RPT_generation with datatable vertical
#            | identificativoDominio             | #creditor_institution_code_old#               |
#            | identificativoStazioneRichiedente | #id_station_old#                              |
#            | dataOraMessaggioRichiesta         | 2016-09-16T11:24:10                           |
#            | dataEsecuzionePagamento           | 2016-09-16                                    |
#            | importoTotaleDaVersare            | $activatePaymentNoticeV2.amount               |
#            | identificativoUnivocoVersamento   | 12$iuv                                        |
#            | codiceContestoPagamento           | $activatePaymentNoticeV2Response.paymentToken |
#            | importoSingoloVersamento          | $activatePaymentNoticeV2.amount               |
#        And from body with datatable vertical nodoInviaRPTBody_noOptional initial XML nodoInviaRPT
#            | identificativoIntermediarioPA         | #id_broker_old#                               |
#            | identificativoStazioneIntermediarioPA | #id_station_old#                              |
#            | identificativoDominio                 | #creditor_institution_code#                   |
#            | identificativoUnivocoVersamento       | 12$iuv                                        |
#            | codiceContestoPagamento               | $activatePaymentNoticeV2Response.paymentToken |
#            | password                              | #password#                                    |
#            | identificativoPSP                     | #psp_AGID#                                    |
#            | identificativoIntermediarioPSP        | #broker_AGID#                                 |
#            | identificativoCanale                  | #canale_AGID_02#                              |
#            | rpt                                   | $rptAttachment                                |
#        When EC sends SOAP nodoInviaRPT to nodo-dei-pagamenti
#        Then check esito is OK of nodoInviaRPT response
#        Given from body with datatable vertical pspNotifyPayment_Timeout_noOptional initial XML pspNotifyPayment
#            | delay | 10000 |
#        And PSP replies to nodo-dei-pagamenti with the pspNotifyPayment
#        Given from body with datatable vertical closePaymentV2Body_PPAL initial json v2/closepayment
#            | token1                | $activatePaymentNoticeV2Response.paymentToken |
#            | outcome               | OK                                            |
#            | idPSP                 | #psp#                                         |
#            | idBrokerPSP           | #id_broker_psp#                               |
#            | idChannel             | #canale_IMMEDIATO_MULTIBENEFICIARIO#          |
#            | paymentMethod         | PPAL                                          |
#            | transactionId         | #transaction_id#                              |
#            | totalAmountExt        | 12                                            |
#            | feeExt                | 2                                             |
#            | primaryCiIncurredFee  | 1                                             |
#            | idBundle              | 0bf0c282-3054-11ed-af20-acde48001122          |
#            | idCiBundle            | 0bf0c35e-3054-11ed-af20-acde48001122          |
#            | timestampOperationExt | 2023-11-30T12:46:46.554+01:00                 |
#            | transId               | #transaction_id#                              |
#            | pspTransactionId      | #psp_transaction_id#                          |
#            | totalAmount1          | 12                                            |
#            | fee1                  | 2                                             |
#            | timestampOperation1   | 2021-07-09T17:06:03                           |
#        When WISP sends rest POST v2/closepayment_json to nodo-dei-pagamenti
#        Then verify the HTTP status code of v2/closepayment response is 200
#        And check outcome is OK of v2/closepayment response
#        And wait 12 seconds for expiration
#        When job mod3CancelV1 triggered after 4 seconds
#        Then verify the HTTP status code of mod3CancelV1 response is 200
#        And wait 5 seconds for expiration
#        # RPT
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column           | value                                        |
#            | CANALE           | $nodoInviaRPT.identificativoCanale           |
#            | PSP              | $nodoInviaRPT.identificativoPSP              |
#            | INTERMEDIARIOPSP | $nodoInviaRPT.identificativoIntermediarioPSP |
#            | TIPO_VERSAMENTO  | PO                                           |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table RPT retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys | where_values                                  |
#            | IUV        | $nodoInviaRPT.identificativoUnivocoVersamento |
#        # POSITION_ACTIVATE
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column                | value                                         |
#            | ID                    | NotNone                                       |
#            | CREDITOR_REFERENCE_ID | 12$iuv                                        |
#            | PSP_ID                | #psp#                                         |
#            | PAYMENT_TOKEN         | $activatePaymentNoticeV2Response.paymentToken |
#            | TOKEN_VALID_FROM      | NotNone                                       |
#            | TOKEN_VALID_TO        | NotNone                                       |
#            | DUE_DATE              | None                                          |
#            | AMOUNT                | $activatePaymentNoticeV2.amount               |
#            | INSERTED_TIMESTAMP    | NotNone                                       |
#            | UPDATED_TIMESTAMP     | NotNone                                       |
#            | INSERTED_BY           | activatePaymentNoticeV2                       |
#            | UPDATED_BY            | closePayment-v2                               |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table POSITION_ACTIVATE retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys     | where_values                          |
#            | NOTICE_ID      | $activatePaymentNoticeV2.noticeNumber |
#            | PA_FISCAL_CODE | $nodoInviaRPT.identificativoDominio   |
#        # POSITION_SERVICE
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column             | value                   |
#            | ID                 | NotNone                 |
#            | DESCRIPTION        | NotNone                 |
#            | COMPANY_NAME       | NotNone                 |
#            | OFFICE_NAME        | None                    |
#            | DEBTOR_ID          | NotNone                 |
#            | INSERTED_TIMESTAMP | NotNone                 |
#            | UPDATED_TIMESTAMP  | NotNone                 |
#            | INSERTED_BY        | activatePaymentNoticeV2 |
#            | UPDATED_BY         | activatePaymentNoticeV2 |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table POSITION_SERVICE retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys     | where_values                          |
#            | NOTICE_ID      | $activatePaymentNoticeV2.noticeNumber |
#            | PA_FISCAL_CODE | $nodoInviaRPT.identificativoDominio   |
#        # POSITION_PAYMENT_PLAN
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column                | value                           |
#            | ID                    | NotNone                         |
#            | CREDITOR_REFERENCE_ID | 12$iuv                          |
#            | DUE_DATE              | NotNone                         |
#            | RETENTION_DATE        | None                            |
#            | AMOUNT                | $activatePaymentNoticeV2.amount |
#            | FLAG_FINAL_PAYMENT    | Y                               |
#            | INSERTED_TIMESTAMP    | NotNone                         |
#            | UPDATED_TIMESTAMP     | NotNone                         |
#            | METADATA              | None                            |
#            | FK_POSITION_SERVICE   | NotNone                         |
#            | INSERTED_BY           | activatePaymentNoticeV2         |
#            | UPDATED_BY            | activatePaymentNoticeV2         |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table POSITION_PAYMENT_PLAN retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys     | where_values                          |
#            | NOTICE_ID      | $activatePaymentNoticeV2.noticeNumber |
#            | PA_FISCAL_CODE | $nodoInviaRPT.identificativoDominio   |
#        # POSITION_PAYMENT
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column                     | value                                         |
#            | ID                         | NotNone                                       |
#            | CREDITOR_REFERENCE_ID      | 12$iuv                                        |
#            | PAYMENT_TOKEN              | $activatePaymentNoticeV2Response.paymentToken |
#            | BROKER_PA_ID               | $nodoInviaRPT.identificativoDominio           |
#            | STATION_ID                 | #id_station_old#                              |
#            | STATION_VERSION            | 1                                             |
#            | PSP_ID                     | #psp#                                         |
#            | BROKER_PSP_ID              | #id_broker_psp#                               |
#            | CHANNEL_ID                 | #canale_IMMEDIATO_MULTIBENEFICIARIO#          |
#            | AMOUNT                     | $activatePaymentNoticeV2.amount               |
#            | FEE                        | 2                                             |
#            | OUTCOME                    | None                                          |
#            | PAYMENT_METHOD             | PPAL                                          |
#            | PAYMENT_CHANNEL            | WISP                                          |
#            | TRANSFER_DATE              | None                                          |
#            | PAYER_ID                   | None                                          |
#            | INSERTED_TIMESTAMP         | NotNone                                       |
#            | UPDATED_TIMESTAMP          | NotNone                                       |
#            | FK_PAYMENT_PLAN            | NotNone                                       |
#            | RPT_ID                     | NotNone                                       |
#            | PAYMENT_TYPE               | MOD3                                          |
#            | CARRELLO_ID                | None                                          |
#            | ORIGINAL_PAYMENT_TOKEN     | None                                          |
#            | FLAG_IO                    | N                                             |
#            | RICEVUTA_PM                | Y                                             |
#            | FLAG_PAYPAL                | N                                             |
#            | FLAG_ACTIVATE_RESP_MISSING | None                                          |
#            | TRANSACTION_ID             | $transaction_id                               |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table POSITION_PAYMENT retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys     | where_values                          |
#            | NOTICE_ID      | $activatePaymentNoticeV2.noticeNumber |
#            | PA_FISCAL_CODE | $nodoInviaRPT.identificativoDominio   |
#        # POSITION_TRANSFER
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column                   | value                               |
#            | ID                       | NotNone                             |
#            | CREDITOR_REFERENCE_ID    | 12$iuv                              |
#            | PA_FISCAL_CODE_SECONDARY | $nodoInviaRPT.identificativoDominio |
#            | IBAN                     | IT45R0760103200000000001016         |
#            | AMOUNT                   | $activatePaymentNoticeV2.amount     |
#            | REMITTANCE_INFORMATION   | NotNone                             |
#            | TRANSFER_CATEGORY        | NotNone                             |
#            | TRANSFER_IDENTIFIER      | 1                                   |
#            | VALID                    | Y                                   |
#            | FK_POSITION_PAYMENT      | NotNone                             |
#            | INSERTED_TIMESTAMP       | NotNone                             |
#            | UPDATED_TIMESTAMP        | NotNone                             |
#            | FK_PAYMENT_PLAN          | NotNone                             |
#            | INSERTED_BY              | activatePaymentNoticeV2             |
#            | UPDATED_BY               | nodoInviaRPT                        |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table POSITION_TRANSFER retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys     | where_values                          |
#            | NOTICE_ID      | $activatePaymentNoticeV2.noticeNumber |
#            | PA_FISCAL_CODE | $nodoInviaRPT.identificativoDominio   |
#        # POSITION_PAYMENT_STATUS
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column                | value                                                                     |
#            | ID                    | NotNone                                                                   |
#            | CREDITOR_REFERENCE_ID | 12$iuv                                                                    |
#            | PAYMENT_TOKEN         | $activatePaymentNoticeV2Response.paymentToken                             |
#            | STATUS                | PAYING,PAYING_RPT,PAYMENT_RESERVED,PAYMENT_SENT,PAYMENT_UNKNOWN,CANCELLED |
#            | INSERTED_TIMESTAMP    | NotNone                                                                   |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table POSITION_PAYMENT_STATUS retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys     | where_values                          |
#            | NOTICE_ID      | $activatePaymentNoticeV2.noticeNumber |
#            | PA_FISCAL_CODE | $nodoInviaRPT.identificativoDominio   |
#            | ORDER BY       | INSERTED_TIMESTAMP,ID ASC             |
#        And verify 6 record for the table POSITION_PAYMENT_STATUS retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys | where_values                          |
#            | NOTICE_ID  | $activatePaymentNoticeV2.noticeNumber |
#        # POSITION_PAYMENT_STATUS_SNAPSHOT
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column                | value                                         |
#            | ID                    | NotNone                                       |
#            | FK_POSITION_PAYMENT   | NotNone                                       |
#            | CREDITOR_REFERENCE_ID | 12$iuv                                        |
#            | PAYMENT_TOKEN         | $activatePaymentNoticeV2Response.paymentToken |
#            | STATUS                | CANCELLED                                     |
#            | INSERTED_TIMESTAMP    | NotNone                                       |
#            | UPDATED_TIMESTAMP     | NotNone                                       |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table POSITION_PAYMENT_STATUS_SNAPSHOT retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys     | where_values                          |
#            | NOTICE_ID      | $activatePaymentNoticeV2.noticeNumber |
#            | PA_FISCAL_CODE | $nodoInviaRPT.identificativoDominio   |
#            | ORDER BY       | ID ASC                                |
#        And verify 1 record for the table POSITION_PAYMENT_STATUS_SNAPSHOT retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys | where_values                          |
#            | NOTICE_ID  | $activatePaymentNoticeV2.noticeNumber |
#        # POSITION_STATUS
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column             | value           |
#            | ID                 | NotNone         |
#            | STATUS             | PAYING,INSERTED |
#            | INSERTED_TIMESTAMP | NotNone         |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table POSITION_STATUS retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys     | where_values                          |
#            | NOTICE_ID      | $activatePaymentNoticeV2.noticeNumber |
#            | PA_FISCAL_CODE | $nodoInviaRPT.identificativoDominio   |
#            | ORDER BY       | INSERTED_TIMESTAMP,ID ASC             |
#        And verify 2 record for the table POSITION_STATUS retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys | where_values                          |
#            | NOTICE_ID  | $activatePaymentNoticeV2.noticeNumber |
#        # POSITION_STATUS_SNAPSHOT
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column              | value    |
#            | ID                  | NotNone  |
#            | STATUS              | INSERTED |
#            | INSERTED_TIMESTAMP  | NotNone  |
#            | UPDATED_TIMESTAMP   | NotNone  |
#            | FK_POSITION_SERVICE | NotNone  |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table POSITION_STATUS_SNAPSHOT retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys     | where_values                          |
#            | NOTICE_ID      | $activatePaymentNoticeV2.noticeNumber |
#            | PA_FISCAL_CODE | $nodoInviaRPT.identificativoDominio   |
#            | ORDER BY       | ID ASC                                |
#        And verify 1 record for the table POSITION_STATUS_SNAPSHOT retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys | where_values                          |
#            | NOTICE_ID  | $activatePaymentNoticeV2.noticeNumber |
#        # PM_SESSION_DATA
#        And verify 0 record for the table PM_SESSION_DATA retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys  | where_values                                  |
#            | ID_SESSIONE | $activatePaymentNoticeV2Response.paymentToken |
#        # PM_METADATA
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column         | value                                                                                       |
#            | TRANSACTION_ID | $transaction_id                                                                             |
#            | KEY            | Token,Tipo versamento,pspTransactionId,timestampOperation,totalAmount,transactionId,fee     |
#            | VALUE          | $activatePaymentNoticeV2Response.paymentToken,PPAL,NotNone,2021-07-09T17:06:03,12,NotNone,2 |
#            | INSERTED_BY    | closePayment-v2                                                                             |
#            | UPDATED_BY     | closePayment-v2                                                                             |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table PM_METADATA retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys     | where_values    |
#            | TRANSACTION_ID | $transaction_id |
#            | ORDER BY       | ID ASC          |
#        # STATI_RPT
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column | value                                                                                                     |
#            | STATO  | RPT_RICEVUTA_NODO,RPT_ACCETTATA_NODO,RPT_PARCHEGGIATA_NODO,RT_GENERATA_NODO,RT_INVIATA_PA,RT_ACCETTATA_PA |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table STATI_RPT retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys | where_values                                  |
#            | IUV        | $nodoInviaRPT.identificativoUnivocoVersamento |
#            | ORDER BY   | INSERTED_TIMESTAMP,ID ASC                     |
#        And verify 6 record for the table STATI_RPT retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys | where_values                                  |
#            | IUV        | $nodoInviaRPT.identificativoUnivocoVersamento |
#        # STATI_RPT_SNAPSHOT
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column | value           |
#            | STATO  | RT_ACCETTATA_PA |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table STATI_RPT_SNAPSHOT retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys | where_values                                  |
#            | IUV        | $nodoInviaRPT.identificativoUnivocoVersamento |
#            | ORDER BY   | INSERTED_TIMESTAMP ASC                        |
#        And verify 1 record for the table STATI_RPT_SNAPSHOT retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys | where_values                                  |
#            | IUV        | $nodoInviaRPT.identificativoUnivocoVersamento |
#        # RE #####
#        # activatePaymentNoticeV2 REQ
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | activatePaymentNoticeV2                       |
#            | SOTTO_TIPO_EVENTO  | REQ                                           |
#            | ESITO              | RICEVUTA                                      |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve xml PAYLOAD at position 0 and save it under the key activatePaymentNoticeV2Req
#        And from $activatePaymentNoticeV2Req.idPSP xml check value #pspEcommerce# in position 0
#        And from $activatePaymentNoticeV2Req.idBrokerPSP xml check value #brokerEcommerce# in position 0
#        And from $activatePaymentNoticeV2Req.idChannel xml check value #canaleEcommerce# in position 0
#        And from $activatePaymentNoticeV2Req.password xml check value #password# in position 0
#        And from $activatePaymentNoticeV2Req.qrCode.fiscalCode xml check value $activatePaymentNoticeV2.fiscalCode in position 0
#        And from $activatePaymentNoticeV2Req.qrCode.noticeNumber xml check value $activatePaymentNoticeV2.noticeNumber in position 0
#        And from $activatePaymentNoticeV2Req.amount xml check value $activatePaymentNoticeV2.amount in position 0
#        # activatePaymentNoticeV2 RESP
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | activatePaymentNoticeV2                       |
#            | SOTTO_TIPO_EVENTO  | RESP                                          |
#            | ESITO              | INVIATA                                       |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve xml PAYLOAD at position 0 and save it under the key activatePaymentNoticeV2Resp
#        And from $activatePaymentNoticeV2Resp.outcome xml check value OK in position 0
#        And from $activatePaymentNoticeV2Resp.totalAmount xml check value $activatePaymentNoticeV2.amount in position 0
#        And from $activatePaymentNoticeV2Resp.paymentDescription xml check value NotNone in position 0
#        And from $activatePaymentNoticeV2Resp.fiscalCodePA xml check value $activatePaymentNoticeV2.fiscalCode in position 0
#        And from $activatePaymentNoticeV2Resp.paymentToken xml check value $activatePaymentNoticeV2Response.paymentToken in position 0
#        And from $activatePaymentNoticeV2Resp.transferList.transfer.idTransfer xml check value 1 in position 0
#        And from $activatePaymentNoticeV2Resp.transferList.transfer.transferAmount xml check value $activatePaymentNoticeV2.amount in position 0
#        And from $activatePaymentNoticeV2Resp.transferList.transfer.fiscalCodePA xml check value $activatePaymentNoticeV2.fiscalCode in position 1
#        And from $activatePaymentNoticeV2Resp.transferList.transfer.IBAN xml check value IT45R0760103200000000001016 in position 0
#        And from $activatePaymentNoticeV2Resp.transferList.transfer.remittanceInformation xml check value NotNone in position 0
#        And from $activatePaymentNoticeV2Resp.creditorReferenceId xml check value 12$iuv in position 0
#        # paaAttivaRPT REQ
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | paaAttivaRPT                                  |
#            | SOTTO_TIPO_EVENTO  | REQ                                           |
#            | ESITO              | INVIATA                                       |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve xml PAYLOAD at position 0 and save it under the key paaAttivaRPTReq
#        And from $paaAttivaRPTReq.identificativoIntermediarioPA xml check value $activatePaymentNoticeV2.fiscalCode in position 0
#        And from $paaAttivaRPTReq.identificativoDominio xml check value $activatePaymentNoticeV2.fiscalCode in position 0
#        And from $paaAttivaRPTReq.identificativoStazioneIntermediarioPA xml check value #id_station_old# in position 0
#        And from $paaAttivaRPTReq.identificativoUnivocoVersamento xml check value 12$iuv in position 0
#        And from $paaAttivaRPTReq.codiceContestoPagamento xml check value $activatePaymentNoticeV2Response.paymentToken in position 0
#        And from $paaAttivaRPTReq.identificativoPSP xml check value #psp_AGID# in position 0
#        And from $paaAttivaRPTReq.datiPagamentoPSP.importoSingoloVersamento xml check value $activatePaymentNoticeV2.amount in position 0
#        And from $paaAttivaRPTReq.identificativoIntermediarioPSP xml check value #broker_AGID# in position 0
#        And from $paaAttivaRPTReq.identificativoCanalePSP xml check value #canale_AGID_02# in position 0
#        # paaAttivaRPT RESP
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | paaAttivaRPT                                  |
#            | SOTTO_TIPO_EVENTO  | RESP                                          |
#            | ESITO              | RICEVUTA                                      |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve xml PAYLOAD at position 0 and save it under the key paaAttivaRPTResp
#        And from $paaAttivaRPTResp.esito xml check value OK in position 0
#        And from $paaAttivaRPTResp.datiPagamentoPA.importoSingoloVersamento xml check value $activatePaymentNoticeV2.amount in position 0
#        And from $paaAttivaRPTResp.datiPagamentoPA.ibanAccredito xml check value IT45R0760103200000000001016 in position 0
#        # nodoInviaRPT REQ
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | nodoInviaRPT                                  |
#            | SOTTO_TIPO_EVENTO  | REQ                                           |
#            | ESITO              | RICEVUTA                                      |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve xml PAYLOAD at position 0 and save it under the key nodoInviaRPTReq
#        And from $nodoInviaRPTReq.identificativoIntermediarioPA xml check value $activatePaymentNoticeV2.fiscalCode in position 0
#        And from $nodoInviaRPTReq.identificativoDominio xml check value $activatePaymentNoticeV2.fiscalCode in position 0
#        And from $nodoInviaRPTReq.identificativoStazioneIntermediarioPA xml check value #id_station_old# in position 0
#        And from $nodoInviaRPTReq.identificativoUnivocoVersamento xml check value 12$iuv in position 0
#        And from $nodoInviaRPTReq.codiceContestoPagamento xml check value $activatePaymentNoticeV2Response.paymentToken in position 0
#        And from $nodoInviaRPTReq.password xml check value #password# in position 0
#        And from $nodoInviaRPTReq.identificativoPSP xml check value #psp_AGID# in position 0
#        And from $nodoInviaRPTReq.identificativoIntermediarioPSP xml check value #broker_AGID# in position 0
#        And from $nodoInviaRPTReq.identificativoCanale xml check value #canale_AGID_02# in position 0
#        And from $nodoInviaRPTReq.rpt xml check value $rptAttachment in position 0
#        # nodoInviaRPT RESP
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | nodoInviaRPT                                  |
#            | SOTTO_TIPO_EVENTO  | RESP                                          |
#            | ESITO              | INVIATA                                       |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve xml PAYLOAD at position 0 and save it under the key nodoInviaRPTResp
#        And from $nodoInviaRPTResp.esito xml check value OK in position 0
#        And from $nodoInviaRPTResp.redirect xml check value 1 in position 0
#        # closePayment-v2 REQ
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | closePayment-v2                               |
#            | SOTTO_TIPO_EVENTO  | REQ                                           |
#            | ESITO              | RICEVUTA                                      |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve json PAYLOAD at position 0 and save it under the key closePaymentv2Req
#        And from $closePaymentv2Req.fee json check value 2.0 in position 0
#        And from $closePaymentv2Req.idBrokerPSP json check value #id_broker_psp# in position 0
#        And from $closePaymentv2Req.idChannel json check value #canale_IMMEDIATO_MULTIBENEFICIARIO# in position 0
#        And from $closePaymentv2Req.idPSP json check value #psp# in position 0
#        And from $closePaymentv2Req.outcome json check value OK in position 0
#        And from $closePaymentv2Req.paymentMethod json check value PPAL in position 0
#        And from $closePaymentv2Req.paymentToken json check value $activatePaymentNoticeV2Response.paymentToken in position 0
#        And from $closePaymentv2Req.totalAmount json check value 12.0 in position 0
#        And from $closePaymentv2Req.additionalPaymentInformations.pspTransactionId json check value NotNone in position 0
#        And from $closePaymentv2Req.additionalPaymentInformations.transactionId json check value NotNone in position 1
#        And from $closePaymentv2Req.additionalPaymentInformations.totalAmount json check value 12.0 in position 1
#        And from $closePaymentv2Req.additionalPaymentInformations.fee json check value 2.0 in position 1
#        And from $closePaymentv2Req.additionalPaymentInformations.timestampOperation json check value NotNone in position 1
#        # closePayment-v2 RESP
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | closePayment-v2                               |
#            | SOTTO_TIPO_EVENTO  | RESP                                          |
#            | ESITO              | INVIATA                                       |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve json PAYLOAD at position 0 and save it under the key closePaymentv2Resp
#        And from $closePaymentv2Resp.outcome json check value OK in position 0
#        # pspNotifyPayment REQ
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | pspNotifyPayment                              |
#            | SOTTO_TIPO_EVENTO  | REQ                                           |
#            | ESITO              | INVIATA_KO                                    |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve xml PAYLOAD at position 0 and save it under the key pspNotifyPaymentReq
#        And from $pspNotifyPaymentReq.additionalPaymentInformations.metadata.mapEntry.key xml check value tipoVersamento in position 0
#        And from $pspNotifyPaymentReq.additionalPaymentInformations.metadata.mapEntry.value xml check value PPAL in position 0
#        And from $pspNotifyPaymentReq.additionalPaymentInformations.metadata.mapEntry.key xml check value pspTransactionId in position 1
#        And from $pspNotifyPaymentReq.additionalPaymentInformations.metadata.mapEntry.value xml check value NotNone in position 1
#        And from $pspNotifyPaymentReq.additionalPaymentInformations.metadata.mapEntry.key xml check value timestampOperation in position 2
#        And from $pspNotifyPaymentReq.additionalPaymentInformations.metadata.mapEntry.value xml check value 2021-07-09T17:06:03 in position 2
#        And from $pspNotifyPaymentReq.additionalPaymentInformations.metadata.mapEntry.key xml check value totalAmount in position 3
#        And from $pspNotifyPaymentReq.additionalPaymentInformations.metadata.mapEntry.value xml check value 12 in position 3
#        And from $pspNotifyPaymentReq.additionalPaymentInformations.metadata.mapEntry.key xml check value transactionId in position 4
#        And from $pspNotifyPaymentReq.additionalPaymentInformations.metadata.mapEntry.value xml check value NotNone in position 4
#        And from $pspNotifyPaymentReq.additionalPaymentInformations.metadata.mapEntry.key xml check value fee in position 5
#        And from $pspNotifyPaymentReq.additionalPaymentInformations.metadata.mapEntry.value xml check value 2 in position 5
#        # paaInviaRT REQ
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | paaInviaRT                                    |
#            | SOTTO_TIPO_EVENTO  | REQ                                           |
#            | ESITO              | INVIATA                                       |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve xml PAYLOAD at position 0 and save it under the key paaInviaRTReq
#        And from $paaInviaRTReq.identificativoIntermediarioPA xml check value $activatePaymentNoticeV2.fiscalCode in position 0
#        And from $paaInviaRTReq.identificativoDominio xml check value $activatePaymentNoticeV2.fiscalCode in position 0
#        And from $paaInviaRTReq.identificativoStazioneIntermediarioPA xml check value #id_station_old# in position 0
#        And from $paaInviaRTReq.identificativoUnivocoVersamento xml check value 12$iuv in position 0
#        And from $paaInviaRTReq.codiceContestoPagamento xml check value $activatePaymentNoticeV2Response.paymentToken in position 0
#        And from $paaInviaRTReq.rt xml check value NotNone in position 0
#        # paaInviaRT RESP
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | paaInviaRT                                    |
#            | SOTTO_TIPO_EVENTO  | RESP                                          |
#            | ESITO              | RICEVUTA                                      |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve xml PAYLOAD at position 0 and save it under the key paaInviaRTResp
#        And from $paaInviaRTResp.esito xml check value OK in position 0
#        # sendPaymentResult-v2 REQ
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | sendPaymentResult-v2                          |
#            | SOTTO_TIPO_EVENTO  | REQ                                           |
#            | ESITO              | INVIATA                                       |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve json PAYLOAD at position 0 and save it under the key sendPaymentResultv2Req
#        And from $sendPaymentResultv2Req.outcome json check value KO in position 0
#        And from $sendPaymentResultv2Req.payments.companyName json check value PA paolo in position 0
#        And from $sendPaymentResultv2Req.payments.creditorReferenceId json check value 12$iuv in position 0
#        And from $sendPaymentResultv2Req.payments.debtor json check value RCCGLD09P09H501E in position 0
#        And from $sendPaymentResultv2Req.payments.description json check value pagamento multibeneficiario in position 0
#        And from $sendPaymentResultv2Req.payments.fiscalCode json check value $activatePaymentNoticeV2.fiscalCode in position 0
#        And from $sendPaymentResultv2Req.payments.paymentToken json check value $activatePaymentNoticeV2Response.paymentToken in position 0


#IMPLEMENTAZINE step.py MANCANTE
#    @ALL  @PAG_110 @PAG_110_4 @after
#    Scenario: NMU flow KO, FLOW con PA Old e PSP vp2 CP, FLOW: checkPosition con 1 nav, activateV2 -> paaAttivaRPT, nodoInviaRPT, closeV2 -> pspNotifyPayment con CP in timeout, mod3CancelV1 -> SPRv2 con outcome KO
#        Given generic update through the query param_update_generic_where_condition of the table STAZIONI the parameter INVIO_RT_ISTANTANEO = 'Y', with where condition OBJ_ID = '16635' under macro update_query on db nodo_cfg
#        And nodo-dei-pagamenti has config parameter default_durata_estensione_token_IO set to 1000
#        And nodo-dei-pagamenti has config parameter closePaymentV2DenyListTipoVersamento set to empty
#        And waiting after triggered refresh job ALL
#        And from body with datatable horizontal checkPositionBody initial JSON checkPosition
#            | fiscalCode                  | noticeNumber |
#            | #creditor_institution_code# | 312#iuv#     |
#        When WISP sends rest POST checkPosition_json to nodo-dei-pagamenti
#        Then verify the HTTP status code of checkPosition response is 200
#        And check outcome is OK of checkPosition response
#        Given from body with datatable horizontal activatePaymentNoticeV2Body_noOptional initial XML activatePaymentNoticeV2
#            | idPSP          | idBrokerPSP       | idChannel         | password   | fiscalCode                  | noticeNumber | amount |
#            | #pspEcommerce# | #brokerEcommerce# | #canaleEcommerce# | #password# | #creditor_institution_code# | 312$iuv      | 10.00  |
#        And from body with datatable horizontal paaAttivaRPT_noOptional initial XML paaAttivaRPT
#            | esito | importoSingoloVersamento |
#            | OK    | 10.00                    |
#        And EC replies to nodo-dei-pagamenti with the paaAttivaRPT
#        When psp sends SOAP activatePaymentNoticeV2 to nodo-dei-pagamenti
#        Then check outcome is OK of activatePaymentNoticeV2 response
#        Given RPT generation RPT_generation with datatable vertical
#            | identificativoDominio             | #creditor_institution_code_old#               |
#            | identificativoStazioneRichiedente | #id_station_old#                              |
#            | dataOraMessaggioRichiesta         | 2016-09-16T11:24:10                           |
#            | dataEsecuzionePagamento           | 2016-09-16                                    |
#            | importoTotaleDaVersare            | $activatePaymentNoticeV2.amount               |
#            | identificativoUnivocoVersamento   | 12$iuv                                        |
#            | codiceContestoPagamento           | $activatePaymentNoticeV2Response.paymentToken |
#            | importoSingoloVersamento          | $activatePaymentNoticeV2.amount               |
#        And from body with datatable vertical nodoInviaRPTBody_noOptional initial XML nodoInviaRPT
#            | identificativoIntermediarioPA         | #id_broker_old#                               |
#            | identificativoStazioneIntermediarioPA | #id_station_old#                              |
#            | identificativoDominio                 | #creditor_institution_code#                   |
#            | identificativoUnivocoVersamento       | 12$iuv                                        |
#            | codiceContestoPagamento               | $activatePaymentNoticeV2Response.paymentToken |
#            | password                              | #password#                                    |
#            | identificativoPSP                     | #psp_AGID#                                    |
#            | identificativoIntermediarioPSP        | #broker_AGID#                                 |
#            | identificativoCanale                  | #canale_AGID_02#                              |
#            | rpt                                   | $rptAttachment                                |
#        When EC sends SOAP nodoInviaRPT to nodo-dei-pagamenti
#        Then check esito is OK of nodoInviaRPT response
#        Given from body with datatable vertical pspNotifyPayment_Timeout_noOptional initial XML pspNotifyPayment
#            | delay | 10000 |
#        And PSP replies to nodo-dei-pagamenti with the pspNotifyPayment
#        Given from body with datatable vertical closePaymentV2Body_CP initial json v2/closepayment
#            | token1                | $activatePaymentNoticeV2Response.paymentToken |
#            | outcome               | OK                                            |
#            | idPSP                 | #psp#                                         |
#            | idBrokerPSP           | #id_broker_psp#                               |
#            | idChannel             | #canale_IMMEDIATO_MULTIBENEFICIARIO#          |
#            | paymentMethod         | CP                                            |
#            | transactionId         | #transaction_id#                              |
#            | totalAmountExt        | 12                                            |
#            | feeExt                | 2                                             |
#            | primaryCiIncurredFee  | 1                                             |
#            | idBundle              | 0bf0c282-3054-11ed-af20-acde48001122          |
#            | idCiBundle            | 0bf0c35e-3054-11ed-af20-acde48001122          |
#            | timestampOperationExt | 2023-11-30T12:46:46.554+01:00                 |
#            | rrn                   | 11223344                                      |
#            | outPaymentGateway     | 00                                            |
#            | totalAmount1          | 12                                            |
#            | fee1                  | 2                                             |
#            | timestampOperation1   | 2021-07-09T17:06:03                           |
#            | authorizationCode     | 123456                                        |
#            | paymentGateway        | 00                                            |
#        When WISP sends rest POST v2/closepayment_json to nodo-dei-pagamenti
#        Then verify the HTTP status code of v2/closepayment response is 200
#        And check outcome is OK of v2/closepayment response
#        And wait 12 seconds for expiration
#        When job mod3CancelV1 triggered after 4 seconds
#        Then verify the HTTP status code of mod3CancelV1 response is 200
#        And wait 5 seconds for expiration
#        # RPT
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column           | value                                        |
#            | CANALE           | $nodoInviaRPT.identificativoCanale           |
#            | PSP              | $nodoInviaRPT.identificativoPSP              |
#            | INTERMEDIARIOPSP | $nodoInviaRPT.identificativoIntermediarioPSP |
#            | TIPO_VERSAMENTO  | PO                                           |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table RPT retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys | where_values                                  |
#            | IUV        | $nodoInviaRPT.identificativoUnivocoVersamento |
#        # POSITION_ACTIVATE
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column                | value                                         |
#            | ID                    | NotNone                                       |
#            | CREDITOR_REFERENCE_ID | 12$iuv                                        |
#            | PSP_ID                | #psp#                                         |
#            | PAYMENT_TOKEN         | $activatePaymentNoticeV2Response.paymentToken |
#            | TOKEN_VALID_FROM      | NotNone                                       |
#            | TOKEN_VALID_TO        | NotNone                                       |
#            | DUE_DATE              | None                                          |
#            | AMOUNT                | $activatePaymentNoticeV2.amount               |
#            | INSERTED_TIMESTAMP    | NotNone                                       |
#            | UPDATED_TIMESTAMP     | NotNone                                       |
#            | INSERTED_BY           | activatePaymentNoticeV2                       |
#            | UPDATED_BY            | closePayment-v2                               |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table POSITION_ACTIVATE retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys     | where_values                          |
#            | NOTICE_ID      | $activatePaymentNoticeV2.noticeNumber |
#            | PA_FISCAL_CODE | $nodoInviaRPT.identificativoDominio   |
#        # POSITION_SERVICE
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column             | value                   |
#            | ID                 | NotNone                 |
#            | DESCRIPTION        | NotNone                 |
#            | COMPANY_NAME       | NotNone                 |
#            | OFFICE_NAME        | None                    |
#            | DEBTOR_ID          | NotNone                 |
#            | INSERTED_TIMESTAMP | NotNone                 |
#            | UPDATED_TIMESTAMP  | NotNone                 |
#            | INSERTED_BY        | activatePaymentNoticeV2 |
#            | UPDATED_BY         | activatePaymentNoticeV2 |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table POSITION_SERVICE retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys     | where_values                          |
#            | NOTICE_ID      | $activatePaymentNoticeV2.noticeNumber |
#            | PA_FISCAL_CODE | $nodoInviaRPT.identificativoDominio   |
#        # POSITION_PAYMENT_PLAN
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column                | value                           |
#            | ID                    | NotNone                         |
#            | CREDITOR_REFERENCE_ID | 12$iuv                          |
#            | DUE_DATE              | NotNone                         |
#            | RETENTION_DATE        | None                            |
#            | AMOUNT                | $activatePaymentNoticeV2.amount |
#            | FLAG_FINAL_PAYMENT    | Y                               |
#            | INSERTED_TIMESTAMP    | NotNone                         |
#            | UPDATED_TIMESTAMP     | NotNone                         |
#            | METADATA              | None                            |
#            | FK_POSITION_SERVICE   | NotNone                         |
#            | INSERTED_BY           | activatePaymentNoticeV2         |
#            | UPDATED_BY            | activatePaymentNoticeV2         |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table POSITION_PAYMENT_PLAN retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys     | where_values                          |
#            | NOTICE_ID      | $activatePaymentNoticeV2.noticeNumber |
#            | PA_FISCAL_CODE | $nodoInviaRPT.identificativoDominio   |
#        # POSITION_PAYMENT
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column                     | value                                         |
#            | ID                         | NotNone                                       |
#            | CREDITOR_REFERENCE_ID      | 12$iuv                                        |
#            | PAYMENT_TOKEN              | $activatePaymentNoticeV2Response.paymentToken |
#            | BROKER_PA_ID               | $nodoInviaRPT.identificativoDominio           |
#            | STATION_ID                 | #id_station_old#                              |
#            | STATION_VERSION            | 1                                             |
#            | PSP_ID                     | #psp#                                         |
#            | BROKER_PSP_ID              | #id_broker_psp#                               |
#            | CHANNEL_ID                 | #canale_IMMEDIATO_MULTIBENEFICIARIO#          |
#            | AMOUNT                     | $activatePaymentNoticeV2.amount               |
#            | FEE                        | 2                                             |
#            | OUTCOME                    | None                                          |
#            | PAYMENT_METHOD             | CP                                            |
#            | PAYMENT_CHANNEL            | WISP                                          |
#            | TRANSFER_DATE              | None                                          |
#            | PAYER_ID                   | None                                          |
#            | INSERTED_TIMESTAMP         | NotNone                                       |
#            | UPDATED_TIMESTAMP          | NotNone                                       |
#            | FK_PAYMENT_PLAN            | NotNone                                       |
#            | RPT_ID                     | NotNone                                       |
#            | PAYMENT_TYPE               | MOD3                                          |
#            | CARRELLO_ID                | None                                          |
#            | ORIGINAL_PAYMENT_TOKEN     | None                                          |
#            | FLAG_IO                    | N                                             |
#            | RICEVUTA_PM                | Y                                             |
#            | FLAG_PAYPAL                | N                                             |
#            | FLAG_ACTIVATE_RESP_MISSING | None                                          |
#            | TRANSACTION_ID             | $transaction_id                               |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table POSITION_PAYMENT retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys     | where_values                          |
#            | NOTICE_ID      | $activatePaymentNoticeV2.noticeNumber |
#            | PA_FISCAL_CODE | $nodoInviaRPT.identificativoDominio   |
#        # POSITION_TRANSFER
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column                   | value                               |
#            | ID                       | NotNone                             |
#            | CREDITOR_REFERENCE_ID    | 12$iuv                              |
#            | PA_FISCAL_CODE_SECONDARY | $nodoInviaRPT.identificativoDominio |
#            | IBAN                     | IT45R0760103200000000001016         |
#            | AMOUNT                   | $activatePaymentNoticeV2.amount     |
#            | REMITTANCE_INFORMATION   | NotNone                             |
#            | TRANSFER_CATEGORY        | NotNone                             |
#            | TRANSFER_IDENTIFIER      | 1                                   |
#            | VALID                    | Y                                   |
#            | FK_POSITION_PAYMENT      | NotNone                             |
#            | INSERTED_TIMESTAMP       | NotNone                             |
#            | UPDATED_TIMESTAMP        | NotNone                             |
#            | FK_PAYMENT_PLAN          | NotNone                             |
#            | INSERTED_BY              | activatePaymentNoticeV2             |
#            | UPDATED_BY               | nodoInviaRPT                        |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table POSITION_TRANSFER retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys     | where_values                          |
#            | NOTICE_ID      | $activatePaymentNoticeV2.noticeNumber |
#            | PA_FISCAL_CODE | $nodoInviaRPT.identificativoDominio   |
#        # POSITION_PAYMENT_STATUS
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column                | value                                                                     |
#            | ID                    | NotNone                                                                   |
#            | CREDITOR_REFERENCE_ID | 12$iuv                                                                    |
#            | PAYMENT_TOKEN         | $activatePaymentNoticeV2Response.paymentToken                             |
#            | STATUS                | PAYING,PAYING_RPT,PAYMENT_RESERVED,PAYMENT_SENT,PAYMENT_UNKNOWN,CANCELLED |
#            | INSERTED_TIMESTAMP    | NotNone                                                                   |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table POSITION_PAYMENT_STATUS retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys     | where_values                          |
#            | NOTICE_ID      | $activatePaymentNoticeV2.noticeNumber |
#            | PA_FISCAL_CODE | $nodoInviaRPT.identificativoDominio   |
#            | ORDER BY       | INSERTED_TIMESTAMP,ID ASC             |
#        And verify 6 record for the table POSITION_PAYMENT_STATUS retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys | where_values                          |
#            | NOTICE_ID  | $activatePaymentNoticeV2.noticeNumber |
#        # POSITION_PAYMENT_STATUS_SNAPSHOT
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column                | value                                         |
#            | ID                    | NotNone                                       |
#            | FK_POSITION_PAYMENT   | NotNone                                       |
#            | CREDITOR_REFERENCE_ID | 12$iuv                                        |
#            | PAYMENT_TOKEN         | $activatePaymentNoticeV2Response.paymentToken |
#            | STATUS                | CANCELLED                                     |
#            | INSERTED_TIMESTAMP    | NotNone                                       |
#            | UPDATED_TIMESTAMP     | NotNone                                       |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table POSITION_PAYMENT_STATUS_SNAPSHOT retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys     | where_values                          |
#            | NOTICE_ID      | $activatePaymentNoticeV2.noticeNumber |
#            | PA_FISCAL_CODE | $nodoInviaRPT.identificativoDominio   |
#            | ORDER BY       | ID ASC                                |
#        And verify 1 record for the table POSITION_PAYMENT_STATUS_SNAPSHOT retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys | where_values                          |
#            | NOTICE_ID  | $activatePaymentNoticeV2.noticeNumber |
#        # POSITION_STATUS
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column             | value           |
#            | ID                 | NotNone         |
#            | STATUS             | PAYING,INSERTED |
#            | INSERTED_TIMESTAMP | NotNone         |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table POSITION_STATUS retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys     | where_values                          |
#            | NOTICE_ID      | $activatePaymentNoticeV2.noticeNumber |
#            | PA_FISCAL_CODE | $nodoInviaRPT.identificativoDominio   |
#            | ORDER BY       | INSERTED_TIMESTAMP,ID ASC             |
#        And verify 2 record for the table POSITION_STATUS retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys | where_values                          |
#            | NOTICE_ID  | $activatePaymentNoticeV2.noticeNumber |
#        # POSITION_STATUS_SNAPSHOT
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column              | value    |
#            | ID                  | NotNone  |
#            | STATUS              | INSERTED |
#            | INSERTED_TIMESTAMP  | NotNone  |
#            | UPDATED_TIMESTAMP   | NotNone  |
#            | FK_POSITION_SERVICE | NotNone  |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table POSITION_STATUS_SNAPSHOT retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys     | where_values                          |
#            | NOTICE_ID      | $activatePaymentNoticeV2.noticeNumber |
#            | PA_FISCAL_CODE | $nodoInviaRPT.identificativoDominio   |
#            | ORDER BY       | ID ASC                                |
#        And verify 1 record for the table POSITION_STATUS_SNAPSHOT retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys | where_values                          |
#            | NOTICE_ID  | $activatePaymentNoticeV2.noticeNumber |
#        # PM_SESSION_DATA
#        And verify 0 record for the table PM_SESSION_DATA retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys  | where_values                                  |
#            | ID_SESSIONE | $activatePaymentNoticeV2Response.paymentToken |
#        # PM_METADATA
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column         | value                                                                                                               |
#            | TRANSACTION_ID | $transaction_id                                                                                                     |
#            | KEY            | Token,Tipo versamento,outcomePaymentGateway,timestampOperation,totalAmount,paymentGateway,fee,authorizationCode,rrn |
#            | VALUE          | $activatePaymentNoticeV2Response.paymentToken,CP,00,NotNone,12,00,2,NotNone,NotNone                                 |
#            | INSERTED_BY    | closePayment-v2                                                                                                     |
#            | UPDATED_BY     | closePayment-v2                                                                                                     |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table PM_METADATA retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys     | where_values    |
#            | TRANSACTION_ID | $transaction_id |
#            | ORDER BY       | ID ASC          |
#        # STATI_RPT
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column | value                                                                                                     |
#            | STATO  | RPT_RICEVUTA_NODO,RPT_ACCETTATA_NODO,RPT_PARCHEGGIATA_NODO,RT_GENERATA_NODO,RT_INVIATA_PA,RT_ACCETTATA_PA |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table STATI_RPT retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys | where_values                                  |
#            | IUV        | $nodoInviaRPT.identificativoUnivocoVersamento |
#            | ORDER BY   | INSERTED_TIMESTAMP,ID ASC                     |
#        And verify 6 record for the table STATI_RPT retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys | where_values                                  |
#            | IUV        | $nodoInviaRPT.identificativoUnivocoVersamento |
#        # STATI_RPT_SNAPSHOT
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column | value           |
#            | STATO  | RT_ACCETTATA_PA |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table STATI_RPT_SNAPSHOT retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys | where_values                                  |
#            | IUV        | $nodoInviaRPT.identificativoUnivocoVersamento |
#            | ORDER BY   | INSERTED_TIMESTAMP ASC                        |
#        And verify 1 record for the table STATI_RPT_SNAPSHOT retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys | where_values                                  |
#            | IUV        | $nodoInviaRPT.identificativoUnivocoVersamento |
#        # RE #####
#        # activatePaymentNoticeV2 REQ
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | activatePaymentNoticeV2                       |
#            | SOTTO_TIPO_EVENTO  | REQ                                           |
#            | ESITO              | RICEVUTA                                      |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve xml PAYLOAD at position 0 and save it under the key activatePaymentNoticeV2Req
#        And from $activatePaymentNoticeV2Req.idPSP xml check value #pspEcommerce# in position 0
#        And from $activatePaymentNoticeV2Req.idBrokerPSP xml check value #brokerEcommerce# in position 0
#        And from $activatePaymentNoticeV2Req.idChannel xml check value #canaleEcommerce# in position 0
#        And from $activatePaymentNoticeV2Req.password xml check value #password# in position 0
#        And from $activatePaymentNoticeV2Req.qrCode.fiscalCode xml check value $activatePaymentNoticeV2.fiscalCode in position 0
#        And from $activatePaymentNoticeV2Req.qrCode.noticeNumber xml check value $activatePaymentNoticeV2.noticeNumber in position 0
#        And from $activatePaymentNoticeV2Req.amount xml check value $activatePaymentNoticeV2.amount in position 0
#        # activatePaymentNoticeV2 RESP
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | activatePaymentNoticeV2                       |
#            | SOTTO_TIPO_EVENTO  | RESP                                          |
#            | ESITO              | INVIATA                                       |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve xml PAYLOAD at position 0 and save it under the key activatePaymentNoticeV2Resp
#        And from $activatePaymentNoticeV2Resp.outcome xml check value OK in position 0
#        And from $activatePaymentNoticeV2Resp.totalAmount xml check value $activatePaymentNoticeV2.amount in position 0
#        And from $activatePaymentNoticeV2Resp.paymentDescription xml check value NotNone in position 0
#        And from $activatePaymentNoticeV2Resp.fiscalCodePA xml check value $activatePaymentNoticeV2.fiscalCode in position 0
#        And from $activatePaymentNoticeV2Resp.paymentToken xml check value $activatePaymentNoticeV2Response.paymentToken in position 0
#        And from $activatePaymentNoticeV2Resp.transferList.transfer.idTransfer xml check value 1 in position 0
#        And from $activatePaymentNoticeV2Resp.transferList.transfer.transferAmount xml check value $activatePaymentNoticeV2.amount in position 0
#        And from $activatePaymentNoticeV2Resp.transferList.transfer.fiscalCodePA xml check value $activatePaymentNoticeV2.fiscalCode in position 1
#        And from $activatePaymentNoticeV2Resp.transferList.transfer.IBAN xml check value IT45R0760103200000000001016 in position 0
#        And from $activatePaymentNoticeV2Resp.transferList.transfer.remittanceInformation xml check value NotNone in position 0
#        And from $activatePaymentNoticeV2Resp.creditorReferenceId xml check value 12$iuv in position 0
#        # paaAttivaRPT REQ
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | paaAttivaRPT                                  |
#            | SOTTO_TIPO_EVENTO  | REQ                                           |
#            | ESITO              | INVIATA                                       |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve xml PAYLOAD at position 0 and save it under the key paaAttivaRPTReq
#        And from $paaAttivaRPTReq.identificativoIntermediarioPA xml check value $activatePaymentNoticeV2.fiscalCode in position 0
#        And from $paaAttivaRPTReq.identificativoDominio xml check value $activatePaymentNoticeV2.fiscalCode in position 0
#        And from $paaAttivaRPTReq.identificativoStazioneIntermediarioPA xml check value #id_station_old# in position 0
#        And from $paaAttivaRPTReq.identificativoUnivocoVersamento xml check value 12$iuv in position 0
#        And from $paaAttivaRPTReq.codiceContestoPagamento xml check value $activatePaymentNoticeV2Response.paymentToken in position 0
#        And from $paaAttivaRPTReq.identificativoPSP xml check value #psp_AGID# in position 0
#        And from $paaAttivaRPTReq.datiPagamentoPSP.importoSingoloVersamento xml check value $activatePaymentNoticeV2.amount in position 0
#        And from $paaAttivaRPTReq.identificativoIntermediarioPSP xml check value #broker_AGID# in position 0
#        And from $paaAttivaRPTReq.identificativoCanalePSP xml check value #canale_AGID_02# in position 0
#        # paaAttivaRPT RESP
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | paaAttivaRPT                                  |
#            | SOTTO_TIPO_EVENTO  | RESP                                          |
#            | ESITO              | RICEVUTA                                      |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve xml PAYLOAD at position 0 and save it under the key paaAttivaRPTResp
#        And from $paaAttivaRPTResp.esito xml check value OK in position 0
#        And from $paaAttivaRPTResp.datiPagamentoPA.importoSingoloVersamento xml check value $activatePaymentNoticeV2.amount in position 0
#        And from $paaAttivaRPTResp.datiPagamentoPA.ibanAccredito xml check value IT45R0760103200000000001016 in position 0
#        # nodoInviaRPT REQ
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | nodoInviaRPT                                  |
#            | SOTTO_TIPO_EVENTO  | REQ                                           |
#            | ESITO              | RICEVUTA                                      |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve xml PAYLOAD at position 0 and save it under the key nodoInviaRPTReq
#        And from $nodoInviaRPTReq.identificativoIntermediarioPA xml check value $activatePaymentNoticeV2.fiscalCode in position 0
#        And from $nodoInviaRPTReq.identificativoDominio xml check value $activatePaymentNoticeV2.fiscalCode in position 0
#        And from $nodoInviaRPTReq.identificativoStazioneIntermediarioPA xml check value #id_station_old# in position 0
#        And from $nodoInviaRPTReq.identificativoUnivocoVersamento xml check value 12$iuv in position 0
#        And from $nodoInviaRPTReq.codiceContestoPagamento xml check value $activatePaymentNoticeV2Response.paymentToken in position 0
#        And from $nodoInviaRPTReq.password xml check value #password# in position 0
#        And from $nodoInviaRPTReq.identificativoPSP xml check value #psp_AGID# in position 0
#        And from $nodoInviaRPTReq.identificativoIntermediarioPSP xml check value #broker_AGID# in position 0
#        And from $nodoInviaRPTReq.identificativoCanale xml check value #canale_AGID_02# in position 0
#        And from $nodoInviaRPTReq.rpt xml check value $rptAttachment in position 0
#        # nodoInviaRPT RESP
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | nodoInviaRPT                                  |
#            | SOTTO_TIPO_EVENTO  | RESP                                          |
#            | ESITO              | INVIATA                                       |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve xml PAYLOAD at position 0 and save it under the key nodoInviaRPTResp
#        And from $nodoInviaRPTResp.esito xml check value OK in position 0
#        And from $nodoInviaRPTResp.redirect xml check value 1 in position 0
#        # closePayment-v2 REQ
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | closePayment-v2                               |
#            | SOTTO_TIPO_EVENTO  | REQ                                           |
#            | ESITO              | RICEVUTA                                      |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve json PAYLOAD at position 0 and save it under the key closePaymentv2Req
#        And from $closePaymentv2Req.fee json check value 2.0 in position 0
#        And from $closePaymentv2Req.idBrokerPSP json check value #id_broker_psp# in position 0
#        And from $closePaymentv2Req.idChannel json check value #canale_IMMEDIATO_MULTIBENEFICIARIO# in position 0
#        And from $closePaymentv2Req.idPSP json check value #psp# in position 0
#        And from $closePaymentv2Req.outcome json check value OK in position 0
#        And from $closePaymentv2Req.paymentMethod json check value CP in position 0
#        And from $closePaymentv2Req.paymentToken json check value $activatePaymentNoticeV2Response.paymentToken in position 0
#        And from $closePaymentv2Req.totalAmount json check value 12.0 in position 0
#        And from $closePaymentv2Req.additionalPaymentInformations.authorizationCode json check value NotNone in position 0
#        And from $closePaymentv2Req.additionalPaymentInformations.outcomePaymentGateway json check value 00 in position 0
#        And from $closePaymentv2Req.additionalPaymentInformations.paymentGateway json check value NotNone in position 0
#        And from $closePaymentv2Req.additionalPaymentInformations.rrn json check value NotNone in position 0
#        And from $closePaymentv2Req.additionalPaymentInformations.totalAmount json check value 12.0 in position 1
#        And from $closePaymentv2Req.additionalPaymentInformations.fee json check value 2.0 in position 1
#        And from $closePaymentv2Req.additionalPaymentInformations.timestampOperation json check value NotNone in position 1
#        # closePayment-v2 RESP
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | closePayment-v2                               |
#            | SOTTO_TIPO_EVENTO  | RESP                                          |
#            | ESITO              | INVIATA                                       |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve json PAYLOAD at position 0 and save it under the key closePaymentv2Resp
#        And from $closePaymentv2Resp.outcome json check value OK in position 0
#        # pspNotifyPayment REQ
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | pspNotifyPayment                              |
#            | SOTTO_TIPO_EVENTO  | REQ                                           |
#            | ESITO              | INVIATA_KO                                    |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve xml PAYLOAD at position 0 and save it under the key pspNotifyPaymentReq
#        And from $pspNotifyPaymentReq.additionalPaymentInformations.metadata.mapEntry.key xml check value tipoVersamento in position 0
#        And from $pspNotifyPaymentReq.additionalPaymentInformations.metadata.mapEntry.value xml check value CP in position 0
#        And from $pspNotifyPaymentReq.additionalPaymentInformations.metadata.mapEntry.key xml check value outcomePaymentGateway in position 1
#        And from $pspNotifyPaymentReq.additionalPaymentInformations.metadata.mapEntry.value xml check value 00 in position 1
#        And from $pspNotifyPaymentReq.additionalPaymentInformations.metadata.mapEntry.key xml check value timestampOperation in position 2
#        And from $pspNotifyPaymentReq.additionalPaymentInformations.metadata.mapEntry.value xml check value 2021-07-09T17:06:03 in position 2
#        And from $pspNotifyPaymentReq.additionalPaymentInformations.metadata.mapEntry.key xml check value totalAmount in position 3
#        And from $pspNotifyPaymentReq.additionalPaymentInformations.metadata.mapEntry.value xml check value 12 in position 3
#        And from $pspNotifyPaymentReq.additionalPaymentInformations.metadata.mapEntry.key xml check value paymentGateway in position 4
#        And from $pspNotifyPaymentReq.additionalPaymentInformations.metadata.mapEntry.value xml check value 00 in position 4
#        And from $pspNotifyPaymentReq.additionalPaymentInformations.metadata.mapEntry.key xml check value fee in position 5
#        And from $pspNotifyPaymentReq.additionalPaymentInformations.metadata.mapEntry.value xml check value 2 in position 5
#        And from $pspNotifyPaymentReq.additionalPaymentInformations.metadata.mapEntry.key xml check value authorizationCode in position 6
#        And from $pspNotifyPaymentReq.additionalPaymentInformations.metadata.mapEntry.value xml check value NotNone in position 6
#        And from $pspNotifyPaymentReq.additionalPaymentInformations.metadata.mapEntry.key xml check value rrn in position 7
#        And from $pspNotifyPaymentReq.additionalPaymentInformations.metadata.mapEntry.value xml check value NotNone in position 7
#        # paaInviaRT REQ
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | paaInviaRT                                    |
#            | SOTTO_TIPO_EVENTO  | REQ                                           |
#            | ESITO              | INVIATA                                       |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve xml PAYLOAD at position 0 and save it under the key paaInviaRTReq
#        And from $paaInviaRTReq.identificativoIntermediarioPA xml check value $activatePaymentNoticeV2.fiscalCode in position 0
#        And from $paaInviaRTReq.identificativoDominio xml check value $activatePaymentNoticeV2.fiscalCode in position 0
#        And from $paaInviaRTReq.identificativoStazioneIntermediarioPA xml check value #id_station_old# in position 0
#        And from $paaInviaRTReq.identificativoUnivocoVersamento xml check value 12$iuv in position 0
#        And from $paaInviaRTReq.codiceContestoPagamento xml check value $activatePaymentNoticeV2Response.paymentToken in position 0
#        And from $paaInviaRTReq.rt xml check value NotNone in position 0
#        # paaInviaRT RESP
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | paaInviaRT                                    |
#            | SOTTO_TIPO_EVENTO  | RESP                                          |
#            | ESITO              | RICEVUTA                                      |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve xml PAYLOAD at position 0 and save it under the key paaInviaRTResp
#        And from $paaInviaRTResp.esito xml check value OK in position 0
#        # sendPaymentResult-v2 REQ
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys         | where_values                                  |
#            | PAYMENT_TOKEN      | $activatePaymentNoticeV2Response.paymentToken |
#            | TIPO_EVENTO        | sendPaymentResult-v2                          |
#            | SOTTO_TIPO_EVENTO  | REQ                                           |
#            | ESITO              | INVIATA                                       |
#            | INSERTED_TIMESTAMP | TRUNC(SYSDATE-1)                              |
#            | ORDER BY           | DATA_ORA_EVENTO ASC                           |
#        And through the query result_query retrieve json PAYLOAD at position 0 and save it under the key sendPaymentResultv2Req
#        And from $sendPaymentResultv2Req.outcome json check value KO in position 0
#        And from $sendPaymentResultv2Req.payments.companyName json check value PA paolo in position 0
#        And from $sendPaymentResultv2Req.payments.creditorReferenceId json check value 12$iuv in position 0
#        And from $sendPaymentResultv2Req.payments.debtor json check value RCCGLD09P09H501E in position 0
#        And from $sendPaymentResultv2Req.payments.description json check value pagamento multibeneficiario in position 0
#        And from $sendPaymentResultv2Req.payments.fiscalCode json check value $activatePaymentNoticeV2.fiscalCode in position 0
#        And from $sendPaymentResultv2Req.payments.paymentToken json check value $activatePaymentNoticeV2Response.paymentToken in position 0




#IMPLEMENTAZINE step.py MANCANTE
#    @ALL @PAG_110 @PAG_110_5 @after
#    Scenario: FLOW con PA Old e PSP vp1 BPAY, FLOW: nodoAttivaRPT -> paaAttivaRPT, nodoInviaRPT, close+ -> pspNotifyPayment con BPAY in timeout, mod3CancelV1 -> SPR con outcome KO
#        Given nodo-dei-pagamenti has config parameter default_durata_estensione_token_IO set to 1000
#        And nodo-dei-pagamenti has config parameter closePaymentV2DenyListTipoVersamento set to empty
#        And waiting after triggered refresh job ALL
#        And from body with datatable vertical nodoAttivaRPT_noOptional initial XML nodoAttivaRPT
#            | identificativoPSP              | #psp#                        |
#            | identificativoIntermediarioPSP | #id_broker_psp#              |
#            | identificativoCanale           | #canale_ATTIVATO_PRESSO_PSP# |
#            | password                       | #password#                   |
#            | codiceContestoPagamento        | #ccp#                        |
#            | idIntermediarioPSPPagamento    | #id_broker_psp#              |
#            | idCanalePagamento              | #canale_ATTIVATO_PRESSO_PSP# |
#            | codificaInfrastrutturaPSP      | BARCODE-128-AIM              |
#            | CCPost                         | #ccPoste#                    |
#            | CodStazPA                      | 02                           |
#            | AuxDigit                       | 0                            |
#            | CodIUV                         | #iuv#                        |
#            | importoSingoloVersamento       | 10.00                        |
#        And from body with datatable horizontal paaAttivaRPT_noOptional initial XML paaAttivaRPT
#            | esito | importoSingoloVersamento |
#            | OK    | 10.00                    |
#        And EC replies to nodo-dei-pagamenti with the paaAttivaRPT
#        When psp sends SOAP nodoAttivaRPT to nodo-dei-pagamenti
#        Then check esito is OK of nodoAttivaRPT response
#        Given RPT generation RPT_generation with datatable vertical
#            | identificativoDominio             | #creditor_institution_code_old#         |
#            | identificativoStazioneRichiedente | #id_station_old#                        |
#            | dataOraMessaggioRichiesta         | 2016-09-16T11:24:10                     |
#            | dataEsecuzionePagamento           | 2016-09-16                              |
#            | importoTotaleDaVersare            | $nodoAttivaRPT.importoSingoloVersamento |
#            | identificativoUnivocoVersamento   | $iuv                                    |
#            | codiceContestoPagamento           | $ccp                                    |
#            | importoSingoloVersamento          | $nodoAttivaRPT.importoSingoloVersamento |
#        And from body with datatable vertical nodoInviaRPTBody_noOptional initial XML nodoInviaRPT
#            | identificativoIntermediarioPA         | #id_broker_old#             |
#            | identificativoStazioneIntermediarioPA | #id_station_old#            |
#            | identificativoDominio                 | #creditor_institution_code# |
#            | identificativoUnivocoVersamento       | $iuv                        |
#            | codiceContestoPagamento               | $ccp                        |
#            | password                              | #password#                  |
#            | identificativoPSP                     | #psp_AGID#                  |
#            | identificativoIntermediarioPSP        | #broker_AGID#               |
#            | identificativoCanale                  | #canale_AGID_02#            |
#            | rpt                                   | $rptAttachment              |
#        When EC sends SOAP nodoInviaRPT to nodo-dei-pagamenti
#        Then check esito is OK of nodoInviaRPT response
#        And retrieve session token from $nodoInviaRPTResponse.url
#        Given from body with datatable vertical pspNotifyPayment_Timeout_noOptional initial XML pspNotifyPayment
#            | delay | 10000 |
#        And PSP replies to nodo-dei-pagamenti with the pspNotifyPayment
#        And from body with datatable vertical closePaymentBody initial json v1/closepayment
#            | token                       | $sessionToken                        |
#            | outcome                     | OK                                   |
#            | identificativoPsp           | #psp#                                |
#            | identificativoIntermediario | #id_broker_psp#                      |
#            | identificativoCanale        | #canale_IMMEDIATO_MULTIBENEFICIARIO# |
#            | tipoVersamento              | BPAY                                 |
#            | pspTransactionId            | #transaction_id#                     |
#            | totalAmount                 | 12                                   |
#            | fee                         | 2                                    |
#            | timestampOperation          | 2023-11-30T12:46:46.554+01:00        |
#            | transactionId               | #transaction_id#                     |
#            | outcomePaymentGateway       | 00                                   |
#            | authorizationCode           | 123456                               |
#        When WISP sends rest POST v1/closepayment_json to nodo-dei-pagamenti
#        Then verify the HTTP status code of v1/closepayment response is 200
#        And check esito is OK of v1/closepayment response
#        And wait 12 seconds for expiration
#        When job mod3CancelV1 triggered after 4 seconds
#        Then verify the HTTP status code of mod3CancelV1 response is 200
#        And wait 5 seconds for expiration
#        # RPT
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column           | value                                |
#            | CANALE           | #canale_IMMEDIATO_MULTIBENEFICIARIO# |
#            | PSP              | #psp#                                |
#            | INTERMEDIARIOPSP | #id_broker_psp#                      |
#            | TIPO_VERSAMENTO  | BPAY                                 |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table RPT retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys | where_values                                  |
#            | IUV        | $nodoInviaRPT.identificativoUnivocoVersamento |
#            | ORDER BY   | INSERTED_TIMESTAMP ASC                        |
#        # STATI_RPT
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column | value                                                                       |
#            | STATO  | RPT_RICEVUTA_NODO,RPT_ACCETTATA_NODO,RPT_PARCHEGGIATA_NODO,RT_GENERATA_NODO |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table STATI_RPT retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys | where_values                                  |
#            | IUV        | $nodoInviaRPT.identificativoUnivocoVersamento |
#            | ORDER BY   | INSERTED_TIMESTAMP,ID ASC                     |
#        And verify 4 record for the table STATI_RPT retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys | where_values                                  |
#            | IUV        | $nodoInviaRPT.identificativoUnivocoVersamento |
#        # STATI_RPT_SNAPSHOT
#        And generate list columns list_columns and dict fields values expected dict_fields_values_expected for query checks all values with datatable horizontal
#            | column | value            |
#            | STATO  | RT_GENERATA_NODO |
#        And checks all values by $dict_fields_values_expected of the record for each columns $list_columns of the table STATI_RPT_SNAPSHOT retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys | where_values                                  |
#            | IUV        | $nodoInviaRPT.identificativoUnivocoVersamento |
#            | ORDER BY   | INSERTED_TIMESTAMP ASC                        |
#        And verify 1 record for the table STATI_RPT_SNAPSHOT retrived by the query on db nodo_online with where datatable horizontal
#            | where_keys | where_values                                  |
#            | IUV        | $nodoInviaRPT.identificativoUnivocoVersamento |
#        # RE #####
#        # nodoAttivaRPT REQ
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys                | where_values        |
#            | CODICE_CONTESTO_PAGAMENTO | $ccp                |
#            | TIPO_EVENTO               | nodoAttivaRPT       |
#            | SOTTO_TIPO_EVENTO         | REQ                 |
#            | ESITO                     | RICEVUTA            |
#            | INSERTED_TIMESTAMP        | TRUNC(SYSDATE-1)    |
#            | ORDER BY                  | DATA_ORA_EVENTO ASC |
#        And through the query result_query retrieve xml PAYLOAD at position 0 and save it under the key nodoAttivaRPTReq
#        And from $nodoAttivaRPTReq.identificativoPSP xml check value #psp# in position 0
#        And from $nodoAttivaRPTReq.identificativoIntermediarioPSP xml check value #id_broker_psp# in position 0
#        And from $nodoAttivaRPTReq.identificativoCanale xml check value #canale_ATTIVATO_PRESSO_PSP# in position 0
#        And from $nodoAttivaRPTReq.password xml check value #password# in position 0
#        And from $nodoAttivaRPTReq.codiceContestoPagamento xml check value $ccp in position 0
#        And from $nodoAttivaRPTReq.identificativoIntermediarioPSPPagamento xml check value #psp# in position 0
#        And from $nodoAttivaRPTReq.identificativoCanalePagamento xml check value #canale_ATTIVATO_PRESSO_PSP# in position 0
#        And from $nodoAttivaRPTReq.codiceIdRPT.aim128.CCPost xml check value #ccPoste# in position 0
#        And from $nodoAttivaRPTReq.codiceIdRPT.aim128.CodStazPA xml check value 02 in position 0
#        And from $nodoAttivaRPTReq.codiceIdRPT.aim128.AuxDigit xml check value 0 in position 0
#        And from $nodoAttivaRPTReq.codiceIdRPT.aim128.CodIUV xml check value $iuv in position 0
#        And from $nodoAttivaRPTReq.datiPagamentoPSP.importoSingoloVersamento xml check value $nodoAttivaRPT.importoSingoloVersamento in position 0
#        # nodoAttivaRPT RESP
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys                | where_values        |
#            | CODICE_CONTESTO_PAGAMENTO | $ccp                |
#            | TIPO_EVENTO               | nodoAttivaRPT       |
#            | SOTTO_TIPO_EVENTO         | RESP                |
#            | ESITO                     | INVIATA             |
#            | INSERTED_TIMESTAMP        | TRUNC(SYSDATE-1)    |
#            | ORDER BY                  | DATA_ORA_EVENTO ASC |
#        And through the query result_query retrieve xml PAYLOAD at position 0 and save it under the key nodoAttivaRPTResp
#        And from $nodoAttivaRPTResp.esito xml check value OK in position 0
#        And from $nodoAttivaRPTResp.datiPagamentoPA.importoSingoloVersamento xml check value $nodoAttivaRPT.importoSingoloVersamento in position 0
#        And from $nodoAttivaRPTResp.datiPagamentoPA.ibanAccredito xml check value IT45R0760103200000000001016 in position 0
#        And from $nodoAttivaRPTResp.datiPagamentoPA.causaleVersamento xml check value NotNone in position 0
#        # paaAttivaRPT REQ
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys                | where_values        |
#            | CODICE_CONTESTO_PAGAMENTO | $ccp                |
#            | TIPO_EVENTO               | paaAttivaRPT        |
#            | SOTTO_TIPO_EVENTO         | REQ                 |
#            | ESITO                     | INVIATA             |
#            | INSERTED_TIMESTAMP        | TRUNC(SYSDATE-1)    |
#            | ORDER BY                  | DATA_ORA_EVENTO ASC |
#        And through the query result_query retrieve xml PAYLOAD at position 0 and save it under the key paaAttivaRPTReq
#        And from $paaAttivaRPTReq.identificativoIntermediarioPA xml check value #intermediarioPA# in position 0
#        And from $paaAttivaRPTReq.identificativoDominio xml check value #intermediarioPA# in position 0
#        And from $paaAttivaRPTReq.identificativoStazioneIntermediarioPA xml check value #id_station_old# in position 0
#        And from $paaAttivaRPTReq.identificativoUnivocoVersamento xml check value $iuv in position 0
#        And from $paaAttivaRPTReq.codiceContestoPagamento xml check value $ccp in position 0
#        And from $paaAttivaRPTReq.identificativoPSP xml check value #psp# in position 0
#        And from $paaAttivaRPTReq.datiPagamentoPSP.importoSingoloVersamento xml check value $nodoAttivaRPT.importoSingoloVersamento in position 0
#        And from $paaAttivaRPTReq.identificativoIntermediarioPSP xml check value #id_broker_psp# in position 0
#        And from $paaAttivaRPTReq.identificativoCanalePSP xml check value #canale_ATTIVATO_PRESSO_PSP# in position 0
#        # paaAttivaRPT RESP
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys                | where_values        |
#            | CODICE_CONTESTO_PAGAMENTO | $ccp                |
#            | TIPO_EVENTO               | paaAttivaRPT        |
#            | SOTTO_TIPO_EVENTO         | RESP                |
#            | ESITO                     | RICEVUTA            |
#            | INSERTED_TIMESTAMP        | TRUNC(SYSDATE-1)    |
#            | ORDER BY                  | DATA_ORA_EVENTO ASC |
#        And through the query result_query retrieve xml PAYLOAD at position 0 and save it under the key paaAttivaRPTResp
#        And from $paaAttivaRPTResp.esito xml check value OK in position 0
#        And from $paaAttivaRPTResp.datiPagamentoPA.importoSingoloVersamento xml check value $nodoAttivaRPT.importoSingoloVersamento in position 0
#        And from $paaAttivaRPTResp.datiPagamentoPA.ibanAccredito xml check value IT45R0760103200000000001016 in position 0
#        # nodoInviaRPT REQ
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys                | where_values        |
#            | CODICE_CONTESTO_PAGAMENTO | $ccp                |
#            | TIPO_EVENTO               | nodoInviaRPT        |
#            | SOTTO_TIPO_EVENTO         | REQ                 |
#            | ESITO                     | RICEVUTA            |
#            | INSERTED_TIMESTAMP        | TRUNC(SYSDATE-1)    |
#            | ORDER BY                  | DATA_ORA_EVENTO ASC |
#        And through the query result_query retrieve xml PAYLOAD at position 0 and save it under the key nodoInviaRPTReq
#        And from $nodoInviaRPTReq.identificativoIntermediarioPA xml check value #intermediarioPA# in position 0
#        And from $nodoInviaRPTReq.identificativoDominio xml check value #intermediarioPA# in position 0
#        And from $nodoInviaRPTReq.identificativoStazioneIntermediarioPA xml check value #id_station_old# in position 0
#        And from $nodoInviaRPTReq.identificativoUnivocoVersamento xml check value $iuv in position 0
#        And from $nodoInviaRPTReq.codiceContestoPagamento xml check value $ccp in position 0
#        And from $nodoInviaRPTReq.password xml check value #password# in position 0
#        And from $nodoInviaRPTReq.identificativoPSP xml check value #psp_AGID# in position 0
#        And from $nodoInviaRPTReq.identificativoIntermediarioPSP xml check value #broker_AGID# in position 0
#        And from $nodoInviaRPTReq.identificativoCanale xml check value #canale_AGID_02# in position 0
#        And from $nodoInviaRPTReq.rpt xml check value $rptAttachment in position 0
#        # nodoInviaRPT RESP
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys                | where_values        |
#            | CODICE_CONTESTO_PAGAMENTO | $ccp                |
#            | TIPO_EVENTO               | nodoInviaRPT        |
#            | SOTTO_TIPO_EVENTO         | RESP                |
#            | ESITO                     | INVIATA             |
#            | INSERTED_TIMESTAMP        | TRUNC(SYSDATE-1)    |
#            | ORDER BY                  | DATA_ORA_EVENTO ASC |
#        And through the query result_query retrieve xml PAYLOAD at position 0 and save it under the key nodoInviaRPTResp
#        And from $nodoInviaRPTResp.esito xml check value OK in position 0
#        And from $nodoInviaRPTResp.redirect xml check value 1 in position 0
#        # closePayment-v1 REQ
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys                | where_values        |
#            | CODICE_CONTESTO_PAGAMENTO | $ccp                |
#            | TIPO_EVENTO               | closePayment-v1     |
#            | SOTTO_TIPO_EVENTO         | REQ                 |
#            | ESITO                     | RICEVUTA            |
#            | INSERTED_TIMESTAMP        | TRUNC(SYSDATE-1)    |
#            | ORDER BY                  | DATA_ORA_EVENTO ASC |
#        And through the query result_query retrieve json PAYLOAD at position 0 and save it under the key closePaymentv1Req
#        And from $closePaymentv1Req.fee json check value 2.0 in position 0
#        And from $closePaymentv1Req.identificativoIntermediario json check value #id_broker_psp# in position 0
#        And from $closePaymentv1Req.identificativoCanale json check value #canale_IMMEDIATO_MULTIBENEFICIARIO# in position 0
#        And from $closePaymentv1Req.identificativoPsp json check value #psp# in position 0
#        And from $closePaymentv1Req.outcome json check value OK in position 0
#        And from $closePaymentv1Req.tipoVersamento json check value BPAY in position 0
#        And from $closePaymentv1Req.paymentToken json check value $sessionToken in position 0
#        And from $closePaymentv1Req.totalAmount json check value 12.0 in position 0
#        And from $closePaymentv1Req.additionalPaymentInformations.authorizationCode json check value NotNone in position 0
#        And from $closePaymentv1Req.additionalPaymentInformations.outcomePaymentGateway json check value OKPaymentGateway in position 0
#        And from $closePaymentv1Req.additionalPaymentInformations.transactionId json check value NotNone in position 0
#        # closePayment-v1 RESP
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys                | where_values        |
#            | CODICE_CONTESTO_PAGAMENTO | $ccp                |
#            | TIPO_EVENTO               | closePayment-v1     |
#            | SOTTO_TIPO_EVENTO         | RESP                |
#            | ESITO                     | INVIATA             |
#            | INSERTED_TIMESTAMP        | TRUNC(SYSDATE-1)    |
#            | ORDER BY                  | DATA_ORA_EVENTO ASC |
#        And through the query result_query retrieve json PAYLOAD at position 0 and save it under the key closePaymentv1Resp
#        And from $closePaymentv1Resp.esito json check value OK in position 0
#        # pspNotifyPayment REQ
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys                | where_values        |
#            | CODICE_CONTESTO_PAGAMENTO | $ccp                |
#            | TIPO_EVENTO               | pspNotifyPayment    |
#            | SOTTO_TIPO_EVENTO         | REQ                 |
#            | ESITO                     | INVIATA_KO          |
#            | INSERTED_TIMESTAMP        | TRUNC(SYSDATE-1)    |
#            | ORDER BY                  | DATA_ORA_EVENTO ASC |
#        And through the query result_query retrieve xml PAYLOAD at position 0 and save it under the key pspNotifyPaymentReq
#        And from $pspNotifyPaymentReq.bancomatpayPayment.transactionId xml check value NotNone in position 0
#        And from $pspNotifyPaymentReq.bancomatpayPayment.outcomePaymentGateway xml check value OKPaymentGateway in position 0
#        And from $pspNotifyPaymentReq.bancomatpayPayment.totalAmount xml check value 12 in position 0
#        And from $pspNotifyPaymentReq.bancomatpayPayment.fee xml check value 2 in position 0
#        And from $pspNotifyPaymentReq.bancomatpayPayment.timestampOperation xml check value NotNone in position 0
#        And from $pspNotifyPaymentReq.bancomatpayPayment.authorizationCode xml check value NotNone in position 0
#        # sendPaymentResult-v1 REQ
#        And execution query to get value result_query on the table RE, with the columns PAYLOAD with db name re with where datatable horizontal
#            | where_keys                | where_values         |
#            | CODICE_CONTESTO_PAGAMENTO | $ccp                 |
#            | TIPO_EVENTO               | sendPaymentResult-v1 |
#            | SOTTO_TIPO_EVENTO         | REQ                  |
#            | ESITO                     | INVIATA              |
#            | INSERTED_TIMESTAMP        | TRUNC(SYSDATE-1)     |
#            | ORDER BY                  | DATA_ORA_EVENTO ASC  |
#        And through the query result_query retrieve json PAYLOAD at position 0 and save it under the key sendPaymentResultv1Req
#        And from $sendPaymentResultv1Req.outcome json check value KO in position 0
#        And from $sendPaymentResultv1Req.paymentToken json check value $ccp in position 0
#        And from $sendPaymentResultv1Req.pspTransactionId json check value NotNone in position 0