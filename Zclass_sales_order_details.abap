METHOD get_data.
  TYPES : BEGIN OF lty_data,
    vbeln TYPE vbeln_va,
    erdat TYPE erdat,
    erzet TYPE erzet,
    ernam TYPE ernam,
  END OF lty_data.

  DATA : lt_data TYPE TABLE OF lty_data.
  DATA : lwa_data TYPE lty_data.

  TYPES : BEGIN OF lty_data1,
    vbeln TYPE vbeln_va,
    posnr TYPE posnr_va,
    matnr TYPE matnr,
  END OF lty_data1.

  DATA : lt_data1 TYPE TABLE OF lty_data1.
  DATA : lwa_data1 TYPE lty_data1.
  DATA : lwa_output TYPE zstr_sales_details.

  SELECT vbeln erdat erzet ernam
    FROM vbak
    INTO TABLE lt_data
    WHERE vbeln = pvbeln.

  IF lt_data IS NOT INITIAL.
    SELECT vbeln posnr matnr
      FROM vbap
      INTO TABLE lt_data1
      FOR ALL ENTRIES IN lt_data
      WHERE vbeln = lt_data-vbeln.
  ENDIF.

  LOOP AT lt_data INTO lwa_data.
    LOOP AT lt_data1 INTO lwa_data1 WHERE vbeln = lwa_data-vbeln.
      lwa_output-vbeln = lwa_data-vbeln.
      lwa_output-erdat = lwa_data-erdat.
      lwa_output-erzet = lwa_data-erzet.
      lwa_output-ernam = lwa_data-ernam.
      lwa_output-posnr = lwa_data1-posnr.
      lwa_output-matnr = lwa_data1-matnr.
      APPEND lwa_output TO lt_output.
      CLEAR lwa_output.
    ENDLOOP.
  ENDLOOP.

ENDMETHOD.
