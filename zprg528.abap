REPORT zprg528.

DATA: lo_object1 TYPE REF TO zsubsalesdisplay_28.
DATA: lo_object2 TYPE REF TO zsubbillingdisplay_28.
DATA : lv_erdat TYPE erdat,
       lv_erzet TYPE erzet,
       lv_ernam TYPE ernam,
       lv_vbtyp TYPE vbtyp.

PARAMETERS: p_vbeln TYPE vbeln.
PARAMETERS: p_r1 TYPE c RADIOBUTTON GROUP r1.
PARAMETERS: p_r2 TYPE c RADIOBUTTON GROUP r1.

IF p_r1 = 'X'.
  CREATE OBJECT lo_object1.

  CALL METHOD lo_object1->display
    EXPORTING
      pvbeln = p_vbeln
    IMPORTING
      perdat = lv_erdat
      perzet = lv_erzet
      pernam = lv_ernam
      pvbtyp = lv_vbtyp.

  WRITE: ' The S  ales order details', / lv_erdat,
          lv_erzet,
          lv_ernam,
          lv_vbtyp.
ENDIF.

IF p_r2 = 'X'.
  CREATE OBJECT lo_object2.
  CALL METHOD lo_object2->display
    EXPORTING
      pvbeln = p_vbeln
  IMPORTING
      perdat = lv_erdat
      perzet = lv_erzet
      pernam = lv_ernam
      pvbtyp = lv_vbtyp.

  WRITE: ' The Billing document details', / lv_erdat,
          lv_erzet,
          lv_ernam,
          lv_vbtyp.

ENDIF.
