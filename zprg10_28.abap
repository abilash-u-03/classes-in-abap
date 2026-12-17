REPORT zprg10_28.

DATA: lv_erdat TYPE  erdat.
DATA: lv_erzet TYPE  erzet.
DATA: lv_ernam TYPE  ernam.
DATA: lv_vbtyp TYPE  vbtyp.

PARAMETERS : p_vbeln TYPE vbeln_va.
PARAMETERS : p_r1 TYPE c RADIOBUTTON GROUP r1.
PARAMETERS : p_r2 TYPE c RADIOBUTTON GROUP r1.

INTERFACE interface1.
  METHODS display IMPORTING pvbeln TYPE vbeln_va
                  EXPORTING perdat TYPE erdat
                            perzet TYPE erzet
                            pernam TYPE ernam
                            pvbtyp TYPE vbtyp.
ENDINTERFACE.

CLASS sales DEFINITION.
  PUBLIC SECTION.
    INTERFACES interface1.
ENDCLASS.

CLASS sales IMPLEMENTATION.
  METHOD interface1~display.
    SELECT SINGLE erdat erzet ernam vbtyp
      FROM vbak
      INTO (perdat, perzet, pernam, pvbtyp)
      WHERE vbeln = pvbeln.
  ENDMETHOD.
ENDCLASS.


CLASS billing DEFINITION.
  PUBLIC SECTION.
    INTERFACES interface1.
ENDCLASS.

CLASS billing IMPLEMENTATION.
  METHOD interface1~display.
    SELECT SINGLE vbtyp ernam erzet erdat
      FROM vbak
      INTO (pvbtyp, pernam, perzet, perdat)
      WHERE vbeln = pvbeln.
  ENDMETHOD.
ENDCLASS.

START-OF-SELECTION.
  DATA : lo_object1 TYPE REF TO sales.
  DATA : lo_object2 TYPE REF TO sales.

  IF p_r1 = 'X'.
    CREATE OBJECT lo_object1.
    lo_object1->interface1~display( EXPORTING pvbeln = p_vbeln
                                    IMPORTING perdat = lv_erdat
                                              perzet = lv_erzet
                                              pernam = lv_ernam
                                              pvbtyp = lv_vbtyp ).

    WRITE: 'The sales details are as follows', / lv_erdat,
                                              / lv_erzet,
                                               / lv_ernam,
                                                / lv_vbtyp.
  ENDIF.


 IF p_r2 = 'X'.
    CREATE OBJECT lo_object2.
    lo_object2->interface1~display( EXPORTING pvbeln = p_vbeln
                                    IMPORTING perdat = lv_erdat
                                              perzet = lv_erzet
                                              pernam = lv_ernam
                                              pvbtyp = lv_vbtyp ).

    WRITE: 'The Billing details are as follows', / lv_erdat,
                                              / lv_erzet,
                                               / lv_ernam,
                                                / lv_vbtyp.
  ENDIF.
