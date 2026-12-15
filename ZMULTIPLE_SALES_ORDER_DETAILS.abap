REPORT ZMULTIPLE_SALES_ORDER_DETAILS.

DATA : lv_vbeln type vbeln_va.
DATA : lt_final TYPE ZTSTR_SALES_DETAILS.
DATA : wa_final TYPE ZSTR_SALES_DETAILS.
DATA : lo_object type REF TO zclass_sales_order_details.

SELECT-OPTIONS: s_vbeln FOR lv_vbeln.

CREATE OBJECT lo_object.

CALL METHOD lo_object->get_multiple_data
  EXPORTING
    svbeln    = s_vbeln[]
  IMPORTING
    lt_output = lt_final.

LOOP AT lt_final INTO wa_final.
  WRITE: / wa_final-vbeln, wa_final-erdat, wa_final-erzet, wa_final-ernam,wa_final-posnr, wa_final-matnr.
ENDLOOP.
