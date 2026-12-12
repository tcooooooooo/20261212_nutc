*&---------------------------------------------------------------------*
*& Report ZSD_SALES_DOC_REPORT_06_2
*&---------------------------------------------------------------------*
*& Description: 顯示銷售憑證明細（ALV 抬頭為中文字）
*&---------------------------------------------------------------------*
REPORT zsd_sales_doc_report_06_2.

TABLES: vbak, vbap, vbkd.

TYPES: BEGIN OF ty_out,
         bstkd TYPE vbkd-bstkd,   " 客戶參考編號
         audat TYPE vbak-audat,   " 憑證日期
         auart TYPE vbak-auart,   " 銷售憑證類型
         vbeln TYPE vbak-vbeln,   " 銷售憑證
         posnr TYPE vbap-posnr,   " 項目
         kunnr TYPE vbak-kunnr,   " 售達方
       END OF ty_out.

DATA: gt_out TYPE STANDARD TABLE OF ty_out,
      gs_out TYPE ty_out.

SELECT-OPTIONS: s_bstkd FOR vbkd-bstkd,
                s_audat FOR vbak-audat DEFAULT '20261005' TO '20261005',
                s_auart FOR vbak-auart DEFAULT 'OR',
                s_vbeln FOR vbak-vbeln,
                s_posnr FOR vbap-posnr,
                s_kunnr FOR vbak-kunnr.

START-OF-SELECTION.
  PERFORM get_data.
  PERFORM display_alv.

*&---------------------------------------------------------------------*
*& Form get_data
*&---------------------------------------------------------------------*
FORM get_data.
  LOOP AT s_vbeln.
    IF s_vbeln-low IS NOT INITIAL.
      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
        EXPORTING
          input  = s_vbeln-low
        IMPORTING
          output = s_vbeln-low.
    ENDIF.
    IF s_vbeln-high IS NOT INITIAL.
      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
        EXPORTING
          input  = s_vbeln-high
        IMPORTING
          output = s_vbeln-high.
    ENDIF.
    MODIFY s_vbeln.
  ENDLOOP.

  LOOP AT s_kunnr.
    IF s_kunnr-low IS NOT INITIAL.
      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
        EXPORTING
          input  = s_kunnr-low
        IMPORTING
          output = s_kunnr-low.
    ENDIF.
    IF s_kunnr-high IS NOT INITIAL.
      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
        EXPORTING
          input  = s_kunnr-high
        IMPORTING
          output = s_kunnr-high.
    ENDIF.
    MODIFY s_kunnr.
  ENDLOOP.

  SELECT k~bstkd,
         a~audat,
         a~auart,
         a~vbeln,
         p~posnr,
         a~kunnr
    FROM vbak AS a
    INNER JOIN vbap AS p
      ON a~vbeln = p~vbeln
    LEFT OUTER JOIN vbkd AS k
      ON p~vbeln = k~vbeln
     AND ( k~posnr = p~posnr OR k~posnr = '000000' )
    WHERE a~audat IN @s_audat
      AND a~auart IN @s_auart
      AND a~vbeln IN @s_vbeln
      AND p~posnr IN @s_posnr
      AND a~kunnr IN @s_kunnr
      AND k~bstkd IN


$targetDir = "C:\Users\User\Desktop\ABAP\02_sales_traslation_CN"
$repoUrl   = "https://github.com/tcooooooooo/20261212_nutc.git"
$abapFile  = Join-Path -Path $targetDir -ChildPath "ZSD_SALES_DOC_REPORT_06_2.abap"

if (-not (Test-Path -Path $targetDir)) {
    New-Item -ItemType Directory -Path $targetDir -Force | Out-Null
}

Set-Location -Path $targetDir

@'
*&---------------------------------------------------------------------*
*& Report ZSD_SALES_DOC_REPORT_06_2
*&---------------------------------------------------------------------*
*& Description: 顯示銷售憑證明細（ALV 抬頭為中文字）
*&---------------------------------------------------------------------*
REPORT zsd_sales_doc_report_06_2.

TABLES: vbak, vbap, vbkd.

TYPES: BEGIN OF ty_out,
         bstkd TYPE vbkd-bstkd,   " 客戶參考編號
         audat TYPE vbak-audat,   " 憑證日期
         auart TYPE vbak-auart,   " 銷售憑證類型
         vbeln TYPE vbak-vbeln,   " 銷售憑證
         posnr TYPE vbap-posnr,   " 項目
         kunnr TYPE vbak-kunnr,   " 售達方
       END OF ty_out.

DATA: gt_out TYPE STANDARD TABLE OF ty_out,
      gs_out TYPE ty_out.

SELECT-OPTIONS: s_bstkd FOR vbkd-bstkd,
                s_audat FOR vbak-audat DEFAULT '20261005' TO '20261005',
                s_auart FOR vbak-auart DEFAULT 'OR',
                s_vbeln FOR vbak-vbeln,
                s_posnr FOR vbap-posnr,
                s_kunnr FOR vbak-kunnr.

START-OF-SELECTION.
  PERFORM get_data.
  PERFORM display_alv.

*&---------------------------------------------------------------------*
*& Form get_data
*&---------------------------------------------------------------------*
FORM get_data.
  LOOP AT s_vbeln.
    IF s_vbeln-low IS NOT INITIAL.
      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
        EXPORTING
          input  = s_vbeln-low
        IMPORTING
          output = s_vbeln-low.
    ENDIF.
    IF s_vbeln-high IS NOT INITIAL.
      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
        EXPORTING
          input  = s_vbeln-high
        IMPORTING
          output = s_vbeln-high.
    ENDIF.
    MODIFY s_vbeln.
  ENDLOOP.

  LOOP AT s_kunnr.
    IF s_kunnr-low IS NOT INITIAL.
      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
        EXPORTING
          input  = s_kunnr-low
        IMPORTING
          output = s_kunnr-low.
    ENDIF.
    IF s_kunnr-high IS NOT INITIAL.
      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
        EXPORTING
          input  = s_kunnr-high
        IMPORTING
          output = s_kunnr-high.
    ENDIF.
    MODIFY s_kunnr.
  ENDLOOP.

  SELECT k~bstkd,
         a~audat,
         a~auart,
         a~vbeln,
         p~posnr,
         a~kunnr
    FROM vbak AS a
    INNER JOIN vbap AS p
      ON a~vbeln = p~vbeln
    LEFT OUTER JOIN vbkd AS k
      ON p~vbeln = k~vbeln
     AND ( k~posnr = p~posnr OR k~posnr = '000000' )
    WHERE a~audat IN @s_audat
      AND a~auart IN @s_auart
      AND a~vbeln IN @s_vbeln
      AND p~posnr IN @s_posnr
      AND a~kunnr IN @s_kunnr
      AND k~bstkd IN @s_bstkd
    INTO CORRESPONDING FIELDS OF TABLE @gt_out.

  SORT gt_out BY vbeln posnr.
  DELETE ADJACENT DUPLICATES FROM gt_out COMPARING vbeln posnr bstkd.
ENDFORM.

*&---------------------------------------------------------------------*
*& Form display_alv
*&---------------------------------------------------------------------*
FORM display_alv.
  DATA: lo_alv     TYPE REF TO cl_salv_table,
        lo_columns TYPE REF TO cl_salv_columns_table,
        lo_column  TYPE REF TO cl_salv_column_table,
        lo_funcs   TYPE REF TO cl_salv_functions_list,
        lx_msg     TYPE REF TO cx_salv_msg,
        lx_not_fnd TYPE REF TO cx_salv_not_found.

  IF gt_out IS INITIAL.
    MESSAGE '查無符合條件的銷售憑證資料' TYPE 'S' DISPLAY LIKE 'W'.
    RETURN.
  ENDIF.

  TRY.
      cl_salv_table=>factory(
        IMPORTING
          r_salv_table = lo_alv
        CHANGING
          t_table      = gt_out ).

      lo_funcs = lo_alv->get_functions( ).
      lo_funcs->set_all( abap_true ).

      lo_columns = lo_alv->get_columns( ).
      lo_columns->set_optimize( abap_true ).

      TRY.
          " 設定 ALV 欄位中文字頭
          lo_column ?= lo_columns->get_column( 'BSTKD' ).
          lo_column->set_short_text( '客戶參考' ).
          lo_column->set_medium_text( '客戶參考編號' ).
          lo_column->set_long_text( '客戶參考編號' ).

          lo_column ?= lo_columns->get_column( 'AUDAT' ).
          lo_column->set_short_text( '憑證日期' ).
          lo_column->set_medium_text( '憑證日期' ).
          lo_column->set_long_text( '憑證日期' ).

          lo_column ?= lo_columns->get_column( 'AUART' ).
          lo_column->set_short_text( '單據類型' ).
          lo_column->set_medium_text( '銷售憑證類型' ).
          lo_column->set_long_text( '銷售憑證類型' ).

          lo_column ?= lo_columns->get_column( 'VBELN' ).
          lo_column->set_short_text( '銷售憑證' ).
          lo_column->set_medium_text( '銷售憑證' ).
          lo_column->set_long_text( '銷售憑證' ).

          lo_column ?= lo_columns->get_column( 'POSNR' ).
          lo_column->set_short_text( '項目' ).
          lo_column->set_medium_text( '項目' ).
          lo_column->set_long_text( '銷售憑證項目' ).

          lo_column ?= lo_columns->get_column( 'KUNNR' ).
          lo_column->set_short_text( '售達方' ).
          lo_column->set_medium_text( '售達方' ).
          lo_column->set_long_text( '售達方' ).
        CATCH cx_salv_not_found INTO lx_not_fnd.
      ENDTRY.

      lo_alv->display( ).
    CATCH cx_salv_msg INTO lx_msg.
      MESSAGE lx_msg->get_text( ) TYPE 'E'.
  ENDTRY.
ENDFORM.
