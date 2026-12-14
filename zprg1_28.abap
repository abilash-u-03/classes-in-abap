REPORT ZPRG1_28.
DATA: lv_erdat TYPE erdat.
DATA: lv_erzet type erzet.
DATA: lv_ernam TYPE ernam.
DATA: lv_vbtyp TYPE vbtyp.

DATA: lo_object TYPE REF TO ZUSUAL_ABAP_CLASS_28.
PARAMETERS: p_vbeln TYPE vbeln_va.

*STATIC METHOD
CALL METHOD zusual_abap_class_28=>display
  EXPORTING
    pvbeln      = p_vbeln
  IMPORTING
    perdat      = lv_erdat
    perzet      = lv_erzet
    pernam      = lv_ernam
    pvbtyp      = lv_vbtyp
  EXCEPTIONS
    wrong_input = 1
    others      = 2
        .
IF sy-subrc <> 0.
  MESSAGE E002(ZMSG).
ELSE.
  WRITE: / lv_erdat,
         / lv_erzet,
         / lv_ernam,
         / lv_vbtyp.
ENDIF.

*INSTANCE METHOD
*CREATE OBJECT lo_object.
*CALL METHOD lo_object->display
*  EXPORTING
*    pvbeln      = p_vbeln
*  IMPORTING
*    perdat      = lv_erdat
*    perzet      = lv_erzet
*    pernam      = lv_ernam
*    pvbtyp      = lv_vbtyp
*  EXCEPTIONS
*    wrong_input = 1
*    others      = 2
*        .
*IF sy-subrc <> 0.
*  MESSAGE E002(ZMSG).
*ELSE.
*  WRITE: / lv_erdat,
*         / lv_erzet,
*         / lv_ernam,
*         / lv_vbtyp.
*ENDIF.
