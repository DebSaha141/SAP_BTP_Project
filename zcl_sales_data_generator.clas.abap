CLASS zcl_sales_data_generator DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.


CLASS zcl_sales_data_generator IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.

    DELETE FROM zsales_order.

    DATA lt_sales TYPE TABLE OF zsales_order.
    DATA ls TYPE zsales_order.

    CLEAR ls.
    ls-order_id        = '000001'.
    ls-cust_id         = '000101'.
    ls-order_date      = '20250105'.
    ls-sale_year       = '2025'.
    ls-sale_month      = '01'.
    ls-sale_day        = '05'.
    ls-payment_mode    = 'CREDIT'.
    ls-status          = 'COMPLETED'.
    ls-gross_amount    = '18000.00'.
    ls-discount_amount = '1800.00'.
    ls-tax_amount      = '2916.00'.
    ls-net_amount      = '19116.00'.
    ls-salesperson_id  = '0001'.
    APPEND ls TO lt_sales.

    CLEAR ls.
    ls-order_id        = '000002'.
    ls-cust_id         = '000102'.
    ls-order_date      = '20250112'.
    ls-sale_year       = '2025'.
    ls-sale_month      = '01'.
    ls-sale_day        = '12'.
    ls-payment_mode    = 'CASH'.
    ls-status          = 'COMPLETED'.
    ls-gross_amount    = '25000.00'.
    ls-discount_amount = '2500.00'.
    ls-tax_amount      = '4050.00'.
    ls-net_amount      = '26550.00'.
    ls-salesperson_id  = '0002'.
    APPEND ls TO lt_sales.

    CLEAR ls.
    ls-order_id        = '000003'.
    ls-cust_id         = '000103'.
    ls-order_date      = '20250203'.
    ls-sale_year       = '2025'.
    ls-sale_month      = '02'.
    ls-sale_day        = '03'.
    ls-payment_mode    = 'UPI'.
    ls-status          = 'COMPLETED'.
    ls-gross_amount    = '12000.00'.
    ls-discount_amount = '600.00'.
    ls-tax_amount      = '2052.00'.
    ls-net_amount      = '13452.00'.
    ls-salesperson_id  = '0001'.
    APPEND ls TO lt_sales.

    CLEAR ls.
    ls-order_id        = '000004'.
    ls-cust_id         = '000101'.
    ls-order_date      = '20250218'.
    ls-sale_year       = '2025'.
    ls-sale_month      = '02'.
    ls-sale_day        = '18'.
    ls-payment_mode    = 'CREDIT'.
    ls-status          = 'PENDING'.
    ls-gross_amount    = '8500.00'.
    ls-discount_amount = '425.00'.
    ls-tax_amount      = '1453.50'.
    ls-net_amount      = '9528.50'.
    ls-salesperson_id  = '0003'.
    APPEND ls TO lt_sales.

    CLEAR ls.
    ls-order_id        = '000005'.
    ls-cust_id         = '000104'.
    ls-order_date      = '20250310'.
    ls-sale_year       = '2025'.
    ls-sale_month      = '03'.
    ls-sale_day        = '10'.
    ls-payment_mode    = 'DEBIT'.
    ls-status          = 'COMPLETED'.
    ls-gross_amount    = '32000.00'.
    ls-discount_amount = '4800.00'.
    ls-tax_amount      = '4896.00'.
    ls-net_amount      = '32096.00'.
    ls-salesperson_id  = '0002'.
    APPEND ls TO lt_sales.

    CLEAR ls.
    ls-order_id        = '000006'.
    ls-cust_id         = '000102'.
    ls-order_date      = '20250322'.
    ls-sale_year       = '2025'.
    ls-sale_month      = '03'.
    ls-sale_day        = '22'.
    ls-payment_mode    = 'CASH'.
    ls-status          = 'CANCELLED'.
    ls-gross_amount    = '5000.00'.
    ls-discount_amount = '0.00'.
    ls-tax_amount      = '900.00'.
    ls-net_amount      = '5900.00'.
    ls-salesperson_id  = '0001'.
    APPEND ls TO lt_sales.

    CLEAR ls.
    ls-order_id        = '000007'.
    ls-cust_id         = '000105'.
    ls-order_date      = '20250405'.
    ls-sale_year       = '2025'.
    ls-sale_month      = '04'.
    ls-sale_day        = '05'.
    ls-payment_mode    = 'UPI'.
    ls-status          = 'COMPLETED'.
    ls-gross_amount    = '15500.00'.
    ls-discount_amount = '1550.00'.
    ls-tax_amount      = '2511.00'.
    ls-net_amount      = '16461.00'.
    ls-salesperson_id  = '0004'.
    APPEND ls TO lt_sales.

    CLEAR ls.
    ls-order_id        = '000008'.
    ls-cust_id         = '000103'.
    ls-order_date      = '20250420'.
    ls-sale_year       = '2025'.
    ls-sale_month      = '04'.
    ls-sale_day        = '20'.
    ls-payment_mode    = 'CREDIT'.
    ls-status          = 'COMPLETED'.
    ls-gross_amount    = '22000.00'.
    ls-discount_amount = '3300.00'.
    ls-tax_amount      = '3366.00'.
    ls-net_amount      = '22066.00'.
    ls-salesperson_id  = '0002'.
    APPEND ls TO lt_sales.

    CLEAR ls.
    ls-order_id        = '000009'.
    ls-cust_id         = '000101'.
    ls-order_date      = '20250508'.
    ls-sale_year       = '2025'.
    ls-sale_month      = '05'.
    ls-sale_day        = '08'.
    ls-payment_mode    = 'DEBIT'.
    ls-status          = 'PENDING'.
    ls-gross_amount    = '9800.00'.
    ls-discount_amount = '490.00'.
    ls-tax_amount      = '1675.80'.
    ls-net_amount      = '10985.80'.
    ls-salesperson_id  = '0003'.
    APPEND ls TO lt_sales.

    CLEAR ls.
    ls-order_id        = '000010'.
    ls-cust_id         = '000104'.
    ls-order_date      = '20250515'.
    ls-sale_year       = '2025'.
    ls-sale_month      = '05'.
    ls-sale_day        = '15'.
    ls-payment_mode    = 'UPI'.
    ls-status          = 'COMPLETED'.
    ls-gross_amount    = '28000.00'.
    ls-discount_amount = '4200.00'.
    ls-tax_amount      = '4284.00'.
    ls-net_amount      = '28084.00'.
    ls-salesperson_id  = '0001'.
    APPEND ls TO lt_sales.

    CLEAR ls.
    ls-order_id        = '000011'.
    ls-cust_id         = '000105'.
    ls-order_date      = '20250602'.
    ls-sale_year       = '2025'.
    ls-sale_month      = '06'.
    ls-sale_day        = '02'.
    ls-payment_mode    = 'CASH'.
    ls-status          = 'COMPLETED'.
    ls-gross_amount    = '7500.00'.
    ls-discount_amount = '375.00'.
    ls-tax_amount      = '1282.50'.
    ls-net_amount      = '8407.50'.
    ls-salesperson_id  = '0004'.
    APPEND ls TO lt_sales.

    CLEAR ls.
    ls-order_id        = '000012'.
    ls-cust_id         = '000102'.
    ls-order_date      = '20250618'.
    ls-sale_year       = '2025'.
    ls-sale_month      = '06'.
    ls-sale_day        = '18'.
    ls-payment_mode    = 'CREDIT'.
    ls-status          = 'COMPLETED'.
    ls-gross_amount    = '41000.00'.
    ls-discount_amount = '6150.00'.
    ls-tax_amount      = '6273.00'.
    ls-net_amount      = '41123.00'.
    ls-salesperson_id  = '0002'.
    APPEND ls TO lt_sales.

    INSERT zsales_order FROM TABLE @lt_sales.

    IF sy-subrc = 0.
      out->write( |{ lines( lt_sales ) } records inserted successfully.| ).
    ELSE.
      out->write( 'Error inserting data.' ).
    ENDIF.

  ENDMETHOD.

ENDCLASS.