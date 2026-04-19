CLASS zcl_sales_report DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

  PROTECTED SECTION.
  PRIVATE SECTION.

    TYPES: BEGIN OF ty_sales,
             order_id        TYPE n LENGTH 6,
             cust_id         TYPE n LENGTH 6,
             order_date      TYPE d,
             sale_year       TYPE n LENGTH 4,
             sale_month      TYPE n LENGTH 2,
             payment_mode    TYPE c LENGTH 10,
             status          TYPE c LENGTH 10,
             gross_amount    TYPE p LENGTH 8 DECIMALS 2,
             discount_amount TYPE p LENGTH 8 DECIMALS 2,
             tax_amount      TYPE p LENGTH 8 DECIMALS 2,
             net_amount      TYPE p LENGTH 8 DECIMALS 2,
             salesperson_id  TYPE n LENGTH 4,
           END OF ty_sales,
           tt_sales TYPE TABLE OF ty_sales WITH EMPTY KEY.

    TYPES: BEGIN OF ty_cust_summary,
             cust_id      TYPE n LENGTH 6,
             total_orders TYPE i,
             total_gross  TYPE p LENGTH 8 DECIMALS 2,
             total_net    TYPE p LENGTH 8 DECIMALS 2,
           END OF ty_cust_summary,
           tt_cust_summary TYPE TABLE OF ty_cust_summary WITH EMPTY KEY.

    TYPES: BEGIN OF ty_month_summary,
             sale_year    TYPE n LENGTH 4,
             sale_month   TYPE n LENGTH 2,
             total_orders TYPE i,
             total_gross  TYPE p LENGTH 8 DECIMALS 2,
             total_net    TYPE p LENGTH 8 DECIMALS 2,
           END OF ty_month_summary,
           tt_month_summary TYPE TABLE OF ty_month_summary WITH EMPTY KEY.

    TYPES: BEGIN OF ty_payment_summary,
             payment_mode TYPE c LENGTH 10,
             total_orders TYPE i,
             total_net    TYPE p LENGTH 8 DECIMALS 2,
           END OF ty_payment_summary,
           tt_payment_summary TYPE TABLE OF ty_payment_summary WITH EMPTY KEY.

    DATA gv_date_from TYPE d.
    DATA gv_date_to   TYPE d.
    DATA gv_cust_id   TYPE n LENGTH 6.
    DATA gv_status    TYPE c LENGTH 10.

    DATA gt_sales           TYPE tt_sales.
    DATA gt_cust_summary    TYPE tt_cust_summary.
    DATA gt_month_summary   TYPE tt_month_summary.
    DATA gt_payment_summary TYPE tt_payment_summary.

    METHODS set_selection_parameters.

    METHODS fetch_data
      RETURNING VALUE(rv_count) TYPE i.

    METHODS build_customer_summary.

    METHODS build_month_summary.

    METHODS build_payment_summary.

    METHODS display_header
      IMPORTING io_out TYPE REF TO if_oo_adt_classrun_out.

    METHODS display_selection_info
      IMPORTING io_out TYPE REF TO if_oo_adt_classrun_out.

    METHODS display_detail_report
      IMPORTING io_out TYPE REF TO if_oo_adt_classrun_out.

    METHODS display_customer_summary
      IMPORTING io_out TYPE REF TO if_oo_adt_classrun_out.

    METHODS display_month_summary
      IMPORTING io_out TYPE REF TO if_oo_adt_classrun_out.

    METHODS display_payment_summary
      IMPORTING io_out TYPE REF TO if_oo_adt_classrun_out.

    METHODS display_grand_total
      IMPORTING io_out TYPE REF TO if_oo_adt_classrun_out.

    METHODS format_date
      IMPORTING iv_date        TYPE d
      RETURNING VALUE(rv_text) TYPE string.

ENDCLASS.


CLASS zcl_sales_report IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.

    set_selection_parameters( ).

    DATA(lv_count) = fetch_data( ).

    IF lv_count = 0.
      out->write( 'No data found for the given selection criteria.' ).
      RETURN.
    ENDIF.

    SORT gt_sales BY order_date cust_id.

    build_customer_summary( ).
    build_month_summary( ).
    build_payment_summary( ).

    display_header( out ).
    display_selection_info( out ).
    display_detail_report( out ).
    display_customer_summary( out ).
    display_month_summary( out ).
    display_payment_summary( out ).
    display_grand_total( out ).

  ENDMETHOD.


  METHOD set_selection_parameters.
    gv_date_from = '20250101'.
    gv_date_to   = '20250630'.
    gv_cust_id   = '000101'.
    gv_status    = ''.
  ENDMETHOD.


  METHOD fetch_data.

    CLEAR gt_sales.

    IF gv_cust_id <> '000000' AND gv_status IS NOT INITIAL.

      SELECT order_id, cust_id, order_date, sale_year, sale_month,
             payment_mode, status, gross_amount, discount_amount,
             tax_amount, net_amount, salesperson_id
        FROM zsales_order
        WHERE order_date >= @gv_date_from
          AND order_date <= @gv_date_to
          AND cust_id    =  @gv_cust_id
          AND status     =  @gv_status
        INTO TABLE @gt_sales.

    ELSEIF gv_cust_id <> '000000'.

      SELECT order_id, cust_id, order_date, sale_year, sale_month,
             payment_mode, status, gross_amount, discount_amount,
             tax_amount, net_amount, salesperson_id
        FROM zsales_order
        WHERE order_date >= @gv_date_from
          AND order_date <= @gv_date_to
          AND cust_id    =  @gv_cust_id
        INTO TABLE @gt_sales.

    ELSEIF gv_status IS NOT INITIAL.

      SELECT order_id, cust_id, order_date, sale_year, sale_month,
             payment_mode, status, gross_amount, discount_amount,
             tax_amount, net_amount, salesperson_id
        FROM zsales_order
        WHERE order_date >= @gv_date_from
          AND order_date <= @gv_date_to
          AND status     =  @gv_status
        INTO TABLE @gt_sales.

    ELSE.

      SELECT order_id, cust_id, order_date, sale_year, sale_month,
             payment_mode, status, gross_amount, discount_amount,
             tax_amount, net_amount, salesperson_id
        FROM zsales_order
        WHERE order_date >= @gv_date_from
          AND order_date <= @gv_date_to
        INTO TABLE @gt_sales.

    ENDIF.

    rv_count = lines( gt_sales ).

  ENDMETHOD.


  METHOD build_customer_summary.

    DATA ls TYPE ty_cust_summary.
    CLEAR gt_cust_summary.

    LOOP AT gt_sales INTO DATA(lr).
      READ TABLE gt_cust_summary WITH KEY cust_id = lr-cust_id INTO ls.
      IF sy-subrc = 0.
        DATA(lv_idx) = sy-tabix.
        ls-total_orders = ls-total_orders + 1.
        ls-total_gross  = ls-total_gross + lr-gross_amount.
        ls-total_net    = ls-total_net + lr-net_amount.
        MODIFY gt_cust_summary FROM ls INDEX lv_idx.
      ELSE.
        CLEAR ls.
        ls-cust_id      = lr-cust_id.
        ls-total_orders = 1.
        ls-total_gross  = lr-gross_amount.
        ls-total_net    = lr-net_amount.
        APPEND ls TO gt_cust_summary.
      ENDIF.
    ENDLOOP.

    SORT gt_cust_summary BY total_net DESCENDING.

  ENDMETHOD.


  METHOD build_month_summary.

    DATA ls TYPE ty_month_summary.
    CLEAR gt_month_summary.

    LOOP AT gt_sales INTO DATA(lr).
      READ TABLE gt_month_summary
        WITH KEY sale_year = lr-sale_year sale_month = lr-sale_month
        INTO ls.
      IF sy-subrc = 0.
        DATA(lv_idx) = sy-tabix.
        ls-total_orders = ls-total_orders + 1.
        ls-total_gross  = ls-total_gross + lr-gross_amount.
        ls-total_net    = ls-total_net + lr-net_amount.
        MODIFY gt_month_summary FROM ls INDEX lv_idx.
      ELSE.
        CLEAR ls.
        ls-sale_year    = lr-sale_year.
        ls-sale_month   = lr-sale_month.
        ls-total_orders = 1.
        ls-total_gross  = lr-gross_amount.
        ls-total_net    = lr-net_amount.
        APPEND ls TO gt_month_summary.
      ENDIF.
    ENDLOOP.

    SORT gt_month_summary BY sale_year sale_month.

  ENDMETHOD.


  METHOD build_payment_summary.

    DATA ls TYPE ty_payment_summary.
    CLEAR gt_payment_summary.

    LOOP AT gt_sales INTO DATA(lr).
      READ TABLE gt_payment_summary
        WITH KEY payment_mode = lr-payment_mode
        INTO ls.
      IF sy-subrc = 0.
        DATA(lv_idx) = sy-tabix.
        ls-total_orders = ls-total_orders + 1.
        ls-total_net    = ls-total_net + lr-net_amount.
        MODIFY gt_payment_summary FROM ls INDEX lv_idx.
      ELSE.
        CLEAR ls.
        ls-payment_mode = lr-payment_mode.
        ls-total_orders = 1.
        ls-total_net    = lr-net_amount.
        APPEND ls TO gt_payment_summary.
      ENDIF.
    ENDLOOP.

    SORT gt_payment_summary BY total_net DESCENDING.

  ENDMETHOD.


  METHOD display_header.

    io_out->write( '==========================================================' ).
    io_out->write( '            SALES ORDER REPORT - SAP BTP ABAP             ' ).
    io_out->write( '==========================================================' ).

  ENDMETHOD.


  METHOD display_selection_info.

    io_out->write( '' ).
    io_out->write( |Report Date    : { format_date( sy-datum ) }| ).
    io_out->write( |Date Range     : { format_date( gv_date_from ) } to { format_date( gv_date_to ) }| ).

    IF gv_cust_id <> '000000'.
      io_out->write( |Customer       : { gv_cust_id }| ).
    ELSE.
      io_out->write( 'Customer       : ALL' ).
    ENDIF.

    IF gv_status IS NOT INITIAL.
      io_out->write( |Status         : { gv_status }| ).
    ELSE.
      io_out->write( 'Status         : ALL' ).
    ENDIF.

    io_out->write( |Records Found  : { lines( gt_sales ) }| ).
    io_out->write( '' ).

  ENDMETHOD.


  METHOD display_detail_report.

    DATA lv_total_gross TYPE p LENGTH 8 DECIMALS 2.
    DATA lv_total_disc  TYPE p LENGTH 8 DECIMALS 2.
    DATA lv_total_tax   TYPE p LENGTH 8 DECIMALS 2.
    DATA lv_total_net   TYPE p LENGTH 8 DECIMALS 2.
    DATA lv_row         TYPE i.

    io_out->write( '----------------------------------------------------------' ).
    io_out->write( '  SECTION 1: ORDER DETAILS                                ' ).
    io_out->write( '----------------------------------------------------------' ).
    io_out->write( '' ).

    io_out->write( |{ 'No' WIDTH = 4 }{ 'OrderID' WIDTH = 10 }{ 'CustID' WIDTH = 10 }{ 'Date' WIDTH = 12 }{ 'Payment' WIDTH = 10 }{ 'Status' WIDTH = 12 }{ 'Gross' WIDTH = 14 }{ 'Discount' WIDTH = 14 }{ 'Tax' WIDTH = 14 }{ 'Net' WIDTH = 14 }| ).
    io_out->write( |{ '--' WIDTH = 4 }{ '-------' WIDTH = 10 }{ '------' WIDTH = 10 }{ '----' WIDTH = 12 }{ '-------' WIDTH = 10 }{ '------' WIDTH = 12 }{ '-----' WIDTH = 14 }{ '--------' WIDTH = 14 }{ '---' WIDTH = 14 }{ '---' WIDTH = 14 }| ).

    LOOP AT gt_sales INTO DATA(ls).
      lv_row = lv_row + 1.
      io_out->write( |{ lv_row WIDTH = 4 }{ ls-order_id WIDTH = 10 }{ ls-cust_id WIDTH = 10 }{ format_date( ls-order_date ) WIDTH = 12 }{ ls-payment_mode WIDTH = 10 }{ ls-status WIDTH = 12 }{ ls-gross_amount WIDTH = 14 }{ ls-discount_amount WIDTH = 14 }{
ls-tax_amount WIDTH = 14 }{ ls-net_amount WIDTH = 14 }| ).
      lv_total_gross = lv_total_gross + ls-gross_amount.
      lv_total_disc  = lv_total_disc + ls-discount_amount.
      lv_total_tax   = lv_total_tax + ls-tax_amount.
      lv_total_net   = lv_total_net + ls-net_amount.
    ENDLOOP.

    io_out->write( |{ '--' WIDTH = 4 }{ '-------' WIDTH = 10 }{ '------' WIDTH = 10 }{ '----' WIDTH = 12 }{ '-------' WIDTH = 10 }{ '------' WIDTH = 12 }{ '-----' WIDTH = 14 }{ '--------' WIDTH = 14 }{ '---' WIDTH = 14 }{ '---' WIDTH = 14 }| ).
    io_out->write( |{ '' WIDTH = 4 }{ '' WIDTH = 10 }{ '' WIDTH = 10 }{ '' WIDTH = 12 }{ '' WIDTH = 10 }{ 'TOTAL' WIDTH = 12 }{ lv_total_gross WIDTH = 14 }{ lv_total_disc WIDTH = 14 }{ lv_total_tax WIDTH = 14 }{ lv_total_net WIDTH = 14 }| ).
    io_out->write( '' ).

  ENDMETHOD.


  METHOD display_customer_summary.

    io_out->write( '----------------------------------------------------------' ).
    io_out->write( '  SECTION 2: CUSTOMER-WISE SUMMARY                        ' ).
    io_out->write( '----------------------------------------------------------' ).
    io_out->write( '' ).

    io_out->write( |{ 'CustID' WIDTH = 10 }{ 'Orders' WIDTH = 10 }{ 'Total Gross' WIDTH = 16 }{ 'Total Net' WIDTH = 16 }| ).
    io_out->write( |{ '------' WIDTH = 10 }{ '------' WIDTH = 10 }{ '-----------' WIDTH = 16 }{ '---------' WIDTH = 16 }| ).

    LOOP AT gt_cust_summary INTO DATA(ls).
      io_out->write( |{ ls-cust_id WIDTH = 10 }{ ls-total_orders WIDTH = 10 }{ ls-total_gross WIDTH = 16 }{ ls-total_net WIDTH = 16 }| ).
    ENDLOOP.

    io_out->write( '' ).

  ENDMETHOD.


  METHOD display_month_summary.

    io_out->write( '----------------------------------------------------------' ).
    io_out->write( '  SECTION 3: MONTH-WISE SUMMARY                           ' ).
    io_out->write( '----------------------------------------------------------' ).
    io_out->write( '' ).

    io_out->write( |{ 'Year' WIDTH = 8 }{ 'Month' WIDTH = 8 }{ 'Orders' WIDTH = 10 }{ 'Total Gross' WIDTH = 16 }{ 'Total Net' WIDTH = 16 }| ).
    io_out->write( |{ '----' WIDTH = 8 }{ '-----' WIDTH = 8 }{ '------' WIDTH = 10 }{ '-----------' WIDTH = 16 }{ '---------' WIDTH = 16 }| ).

    LOOP AT gt_month_summary INTO DATA(ls).
      io_out->write( |{ ls-sale_year WIDTH = 8 }{ ls-sale_month WIDTH = 8 }{ ls-total_orders WIDTH = 10 }{ ls-total_gross WIDTH = 16 }{ ls-total_net WIDTH = 16 }| ).
    ENDLOOP.

    io_out->write( '' ).

  ENDMETHOD.


  METHOD display_payment_summary.

    io_out->write( '----------------------------------------------------------' ).
    io_out->write( '  SECTION 4: PAYMENT MODE SUMMARY                         ' ).
    io_out->write( '----------------------------------------------------------' ).
    io_out->write( '' ).

    io_out->write( |{ 'Payment Mode' WIDTH = 14 }{ 'Orders' WIDTH = 10 }{ 'Total Net' WIDTH = 16 }| ).
    io_out->write( |{ '------------' WIDTH = 14 }{ '------' WIDTH = 10 }{ '---------' WIDTH = 16 }| ).

    LOOP AT gt_payment_summary INTO DATA(ls).
      io_out->write( |{ ls-payment_mode WIDTH = 14 }{ ls-total_orders WIDTH = 10 }{ ls-total_net WIDTH = 16 }| ).
    ENDLOOP.

    io_out->write( '' ).

  ENDMETHOD.


  METHOD display_grand_total.

    DATA lv_total_gross TYPE p LENGTH 8 DECIMALS 2.
    DATA lv_total_disc  TYPE p LENGTH 8 DECIMALS 2.
    DATA lv_total_tax   TYPE p LENGTH 8 DECIMALS 2.
    DATA lv_total_net   TYPE p LENGTH 8 DECIMALS 2.
    DATA lv_completed   TYPE i.
    DATA lv_pending     TYPE i.
    DATA lv_cancelled   TYPE i.

    LOOP AT gt_sales INTO DATA(ls).
      lv_total_gross = lv_total_gross + ls-gross_amount.
      lv_total_disc  = lv_total_disc + ls-discount_amount.
      lv_total_tax   = lv_total_tax + ls-tax_amount.
      lv_total_net   = lv_total_net + ls-net_amount.
      CASE ls-status.
        WHEN 'COMPLETED'. lv_completed = lv_completed + 1.
        WHEN 'PENDING'.   lv_pending = lv_pending + 1.
        WHEN 'CANCELLED'. lv_cancelled = lv_cancelled + 1.
      ENDCASE.
    ENDLOOP.

    io_out->write( '==========================================================' ).
    io_out->write( '                   REPORT SUMMARY                          ' ).
    io_out->write( '==========================================================' ).
    io_out->write( |Total Orders          : { lines( gt_sales ) }| ).
    io_out->write( |Completed Orders      : { lv_completed }| ).
    io_out->write( |Pending Orders        : { lv_pending }| ).
    io_out->write( |Cancelled Orders      : { lv_cancelled }| ).
    io_out->write( |Total Gross Amount    : { lv_total_gross }| ).
    io_out->write( |Total Discount        : { lv_total_disc }| ).
    io_out->write( |Total Tax             : { lv_total_tax }| ).
    io_out->write( |Grand Total Net       : { lv_total_net }| ).
    io_out->write( |Unique Customers      : { lines( gt_cust_summary ) }| ).
    io_out->write( '==========================================================' ).
    io_out->write( '' ).
    io_out->write( |Report generated by { sy-uname } on { format_date( sy-datum ) }| ).
    io_out->write( 'End of Report.' ).

  ENDMETHOD.


  METHOD format_date.

    IF iv_date IS NOT INITIAL.
      rv_text = |{ iv_date+6(2) }.{ iv_date+4(2) }.{ iv_date(4) }|.
    ELSE.
      rv_text = ''.
    ENDIF.

  ENDMETHOD.

ENDCLASS.