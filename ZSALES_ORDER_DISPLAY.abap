REPORT ZSALES_ORDER_DISPLAY.

DATA: lo_object TYPE REF TO ZCLASS_SALES_ORDER_DETAILS.
DATA: lt_final TYPE ZTSTR_SALES_DETAILS.
DATA: lwa_final TYPE ZSTR_SALES_DETAILS.

PARAMETERS: p_vbeln TYPE vbeln_va.

CREATE OBJECT lo_object.

CALL METHOD lo_object->get_data
  EXPORTING
    pvbeln    = p_vbeln
  IMPORTING
    lt_output = lt_final.

LOOP AT lt_final INTO lwa_final.
  WRITE: / lwa_final-vbeln, lwa_final-erdat, lwa_final-erzet, lwa_final-ernam, lwa_final-posnr, lwa_final-matnr.
ENDLOOP.
