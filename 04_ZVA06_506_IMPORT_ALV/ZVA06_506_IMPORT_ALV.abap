*&---------------------------------------------------------------------*
*& Report ZVA06_506_IMPORT_ALV
*&---------------------------------------------------------------------*
*& Description: 顯示 ZVA05_506 資料並提供畫面實體 Excel 匯入按鈕
*&---------------------------------------------------------------------*
REPORT zva06_506_import_alv.

TYPE-POOLS: icon, truxs.

TABLES: sscrfields, zva05_506.

TYPES: BEGIN OF ty_excel,
         audat(50) TYPE c,
         auart(50) TYPE c,
         vbeln(50) TYPE c,
         posnr(50) TYPE c,
       END OF ty_excel.

DATA: gt_out      TYPE STANDARD TABLE OF zva05_506,
      go_dock     TYPE REF TO cl_gui_docking_container,
      go_grid     TYPE REF TO cl_gui_alv_grid,
      gt_fieldcat TYPE lvc_t_fcat,
      gs_layout   TYPE lvc_s_layo.

SELECTION-SCREEN FUNCTION KEY 1.

SELECTION-SCREEN BEGIN OF LINE.
  SELECTION-SCREEN PUSHBUTTON 1(22) pb_imp USER-COMMAND imp_xls.
  SELECTION-SCREEN COMMENT 25(56) gv_hint.
SELECTION-SCREEN END OF LINE.

INITIALIZATION.
  DATA: ls_functxt TYPE smp_dyntxt.
  ls_functxt-icon_id   = icon_import.
  ls_functxt-icon_text = '匯入 Excel'.
  ls_functxt-quickinfo = '選擇 Excel 檔案匯入 ZVA05_506'.
  sscrfields-functxt_01 = ls_functxt.

  CONCATENATE icon_import '匯入 Excel' INTO pb_imp SEPARATED BY space.
  gv_hint = '點擊左側「匯入 Excel」按鈕上傳檔案，下方即時顯示 ZVA05_506 資料。'.

AT SELECTION-SCREEN OUTPUT.
  PERFORM init_alv.

AT SELECTION-SCREEN.
  CASE sscrfields-ucomm.
    WHEN 'FC01' OR 'IMP_XLS'.
      CLEAR sscrfields-ucomm.
      PERFORM import_excel.
      PERFORM load_data.
      IF go_grid IS BOUND.
        go_grid->refresh_table_display( ).
      ENDIF.
  ENDCASE.

*&---------------------------------------------------------------------*
*& Form init_alv
*&---------------------------------------------------------------------*
FORM init_alv.
  PERFORM load_data.

  IF go_dock IS INITIAL.
    CREATE OBJECT go_dock
      EXPORTING
        repid     = sy-repid
        dynnr     = sy-dynnr
        side      = cl_gui_docking_container=>dock_at_bottom
        extension = 2000.

    CREATE OBJECT go_grid
      EXPORTING
        i_parent = go_dock.

    PERFORM build_fieldcat.

    gs_layout-zebra      = abap_true.
    gs_layout-cwidth_opt = abap_true.

    CALL METHOD go_grid->set_table_for_first_display
      EXPORTING
        is_layout       = gs_layout
      CHANGING
        it_outtab       = gt_out
        it_fieldcatalog = gt_fieldcat.
  ENDIF.
ENDFORM.

*&---------------------------------------------------------------------*
*& Form load_data
*&---------------------------------------------------------------------*
FORM load_data.
  CLEAR gt_out.
  SELECT *
    FROM zva05_506
    INTO TABLE gt_out.

  SORT gt_out BY audat vbeln posnr.
ENDFORM.

*&---------------------------------------------------------------------*
*& Form build_fieldcat
*&---------------------------------------------------------------------*
FORM build_fieldcat.
  DATA: ls_fcat TYPE lvc_s_fcat.

  CLEAR gt_fieldcat.

  CLEAR ls_fcat.
  ls_fcat-fieldname = 'AUDAT'.
  ls_fcat-ref_table = 'ZVA05_506'.
  ls_fcat-ref_field = 'AUDAT'.
  ls_fcat-coltext   = '憑證日期'.
  APPEND ls_fcat TO gt_fieldcat.

  CLEAR ls_fcat.
  ls_fcat-fieldname = 'AUART'.
  ls_fcat-ref_table = 'ZVA05_506'.
  ls_fcat-ref_field = 'AUART'.
  ls_fcat-coltext   = '銷售憑證類型'.
  APPEND ls_fcat TO gt_fieldcat.

  CLEAR ls_fcat.
  ls_fcat-fieldname = 'VBELN'.
  ls_fcat-ref_table = 'ZVA05_506'.
  ls_fcat-ref_field = 'VBELN'.
  ls_fcat-coltext   = '銷售憑證'.
  APPEND ls_fcat TO gt_fieldcat.

  CLEAR ls_fcat.
  ls_fcat-fieldname = 'POSNR'.
  ls_fcat-ref_table = 'ZVA05_506'.
  ls_fcat-ref_field = 'POSNR'.
  ls_fcat-coltext   = '項目'.
  APPEND ls_fcat TO gt_fieldcat.
ENDFORM.

*&---------------------------------------------------------------------*
*& Form import_excel
*&---------------------------------------------------------------------*
FORM import_excel.
  DATA: lt_files    TYPE filetable,
        ls_file     TYPE file_table,
        lv_rc       TYPE i,
        lv_filename TYPE rlgrap-filename,
        lt_raw      TYPE truxs_t_text_data,
        lt_excel    TYPE STANDARD TABLE OF ty_excel,
        ls_excel    TYPE ty_excel,
        lt_save     TYPE STANDARD TABLE OF zva05_506,
        ls_save     TYPE zva05_506,
        lv_y        TYPE string,
        lv_m        TYPE string,
        lv_d        TYPE string,
        lv_days     TYPE i,
        lv_base     TYPE d VALUE '18991230',
        lv_msg      TYPE string,
        lv_count    TYPE i.

  CALL METHOD cl_gui_frontend_services=>file_open_dialog
    EXPORTING
      window_title            = '請選擇要匯入的 Excel 檔案'
      default_extension       = 'xlsx'
      file_filter             = 'Excel 檔案 (*.xlsx;*.xls)|*.xlsx;*.xls|所有檔案 (*.*)|*.*'
    CHANGING
      file_table              = lt_files
      rc                      = lv_rc
    EXCEPTIONS
      file_open_dialog_failed = 1
      cntl_error              = 2
      error_no_gui            = 3
      not_supported_by_gui    = 4
      OTHERS                  = 5.

  IF sy-subrc <> 0 OR lt_files IS INITIAL.
    RETURN.
  ENDIF.

  READ TABLE lt_files INTO ls_file INDEX 1.
  lv_filename = ls_file-filename.

  CALL FUNCTION 'TEXT_CONVERT_XLS_TO_SAP'
    EXPORTING
      i_line_header        = 'X'
      i_tab_raw_data       = lt_raw
      i_filename           = lv_filename
    TABLES
      i_tab_converted_data = lt_excel
    EXCEPTIONS
      conversion_failed    = 1
      OTHERS               = 2.

  IF sy-subrc <> 0.
    MESSAGE '讀取 Excel 檔案失敗，請確認檔案未處於鎖定狀態或格式是否正確' TYPE 'E'.
    RETURN.
  ENDIF.

  LOOP AT lt_excel INTO ls_excel.
    IF ls_excel IS INITIAL.
      CONTINUE.
    ENDIF.

    CLEAR ls_save.

    " 1. 轉換憑證日期 AUDAT (支援 YYYY/MM/DD、YYYY-MM-DD、YYYYMMDD 與 Excel 日期序號)
    CONDENSE ls_excel-audat NO-GAPS.
    IF ls_excel-audat IS NOT INITIAL.
      IF ls_excel-audat CA '/'.
        SPLIT ls_excel-audat AT '/' INTO lv_y lv_m lv_d.
        IF strlen( lv_m ) = 1.
          CONCATENATE '0' lv_m INTO lv_m.
        ENDIF.
        IF strlen( lv_d ) = 1.
          CONCATENATE '0' lv_d INTO lv_d.
        ENDIF.
        CONCATENATE lv_y lv_m lv_d INTO ls_save-audat.
      ELSEIF ls_excel-audat CA '-'.
        SPLIT ls_excel-audat AT '-' INTO lv_y lv_m lv_d.
        IF strlen( lv_m ) = 1.
          CONCATENATE '0' lv_m INTO lv_m.
        ENDIF.
        IF strlen( lv_d ) = 1.
          CONCATENATE '0' lv_d INTO lv_d.
        ENDIF.
        CONCATENATE lv_y lv_m lv_d INTO ls_save-audat.
      ELSEIF strlen( ls_excel-audat ) = 8 AND ls_excel-audat CO '0123456789'.
        ls_save-audat = ls_excel-audat.
      ELSEIF ls_excel-audat CO '0123456789'.
        lv_days = ls_excel-audat.
        ls_save-audat = lv_base + lv_days.
      ENDIF.
    ENDIF.

    " 主鍵 AUDAT 為空則略過該列
    IF ls_save-audat IS INITIAL.
      CONTINUE.
    ENDIF.

    " 2. 轉換銷售憑證類型 AUART
    CONDENSE ls_excel-auart NO-GAPS.
    TRANSLATE ls_excel-auart TO UPPER CASE.
    ls_save-auart = ls_excel-auart.

    " 3. 轉換銷售憑證 VBELN (自動補前導零至 10 碼)
    CONDENSE ls_excel-vbeln NO-GAPS.
    IF ls_excel-vbeln IS NOT INITIAL.
      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
        EXPORTING
          input  = ls_excel-vbeln
        IMPORTING
          output = ls_save-vbeln.
    ENDIF.

    " 4. 轉換項目 POSNR (自動補前導零至 6 碼)
    CONDENSE ls_excel-posnr NO-GAPS.
    IF ls_excel-posnr IS NOT INITIAL.
      IF ls_excel-posnr CO '0123456789'.
        UNPACK ls_excel-posnr TO ls_save-posnr.
      ELSE.
        CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
          EXPORTING
            input  = ls_excel-posnr
          IMPORTING
            output = ls_save-posnr.
      ENDIF.
    ENDIF.

    APPEND ls_save TO lt_save.
  ENDLOOP.

  IF lt_save IS INITIAL.
    MESSAGE 'Excel 檔案中沒有可匯入的有效資料列' TYPE 'S' DISPLAY LIKE 'W'.
    RETURN.
  ENDIF.

  MODIFY zva05_506 FROM TABLE lt_save.
  IF sy-subrc = 0.
    COMMIT WORK AND WAIT.
    lv_count = lines( lt_save ).
    lv_msg = |成功匯入 { lv_count } 筆資料至 ZVA05_506！|.
    MESSAGE lv_msg TYPE 'S'.
  ELSE.
    ROLLBACK WORK.
    MESSAGE '寫入資料表 ZVA05_506 時發生錯誤' TYPE 'E'.
  ENDIF.
ENDFORM.