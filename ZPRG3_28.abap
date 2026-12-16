REPORT zprg3_28.
PARAMETERS : p_vbeln TYPE vbeln_va.
DATA : lv_erdat TYPE erdat,
      lv_erzet TYPE erzet,
      lv_ernam TYPE ernam,
      lv_vbtyp TYPE vbtyp.

CLASS class1 DEFINITION.
*CLASS class1 DEFINITION FINAL.
  PUBLIC SECTION.
    METHODS display IMPORTING pvbeln TYPE vbeln_va
        EXPORTING perdat TYPE erdat
    perzet TYPE erzet
    pernam TYPE ernam
    pvbtyp TYPE vbtyp.

ENDCLASS.

CLASS class1 IMPLEMENTATION.
  METHOD display.
    SELECT SINGLE erdat erzet ernam vbtyp
    FROM vbak
    INTO ( perdat, perzet, pernam, pvbtyp )
    WHERE vbeln = pvbeln.
  ENDMETHOD.
ENDCLASS.

CLASS class2 DEFINITION INHERITING FROM class1.
ENDCLASS.

START-OF-SELECTION.
  DATA : lo_object TYPE REF TO class2.
  CREATE OBJECT lo_object.

  lo_object->display( EXPORTING pvbeln = p_vbeln
                      IMPORTING perdat = lv_erdat
                                perzet = lv_erzet
                                pernam = lv_ernam
                                pvbtyp = lv_vbtyp ).


  WRITE : / lv_erdat,
  lv_erzet,
  lv_ernam,
  lv_vbtyp .
