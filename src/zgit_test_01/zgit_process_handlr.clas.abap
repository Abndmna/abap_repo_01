class zgit_process_handlr definition
  public
  final
  create public .

  public section.
    interfaces if_rap_query_provider.
  protected section.
  private section.

    class-data lv_reqid type sysuuid_x16.
    class-data lv_runid type sysuuid_x16.
    class-data lv_msgid_01 type sysuuid_x16.
    class-data lv_msgid_02 type sysuuid_x16.

    class-data lv_msgid_src_01 type sysuuid_x16.
    class-data lv_msgid_src_02 type sysuuid_x16.
    class-data lv_msgid_trg_01 type sysuuid_x16.
    class-data lv_msgid_trg_02 type sysuuid_x16.



    types: begin of lty_req_resp_s,
             ReqId     type sysuuid_x16,
             RunId     type sysuuid_x16,
             MsgId     type sysuuid_x16,
             Interface type char30,
             DbTable   type char30,
           end of lty_req_resp_s .

    types: lty_req_resp_tt type table of lty_req_resp_s .

    methods get_request_metadata
      importing
        !io_request type ref to if_rap_query_request
      exporting
        !et_result  type lty_req_resp_tt.


endclass.



class zgit_process_handlr implementation.




  method get_request_metadata.

    data: lt_response type lty_req_resp_tt,
          ls_reponse  like line of lt_response.

    ls_reponse-ReqId = lv_reqid.
    ls_reponse-RunId = lv_runid.
    ls_reponse-MsgId = lv_msgid_01.
    ls_reponse-DbTable = 'AS_200_DB'.
    ls_reponse-Interface = 'AS_200'.
    append ls_reponse to lt_response.

    et_result = lt_response.

  endmethod.


endclass.
