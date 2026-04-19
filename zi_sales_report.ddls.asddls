@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Sales Report View'
define view entity ZI_SALES_REPORT
  as select from zsales_order
{
  key order_id        as OrderID,
      cust_id         as CustomerID,
      order_date      as OrderDate,
      sale_year       as SaleYear,
      sale_month      as SaleMonth,
      sale_day        as SaleDay,
      payment_mode    as PaymentMode,
      status          as Status,
      gross_amount    as GrossAmount,
      discount_amount as DiscountAmount,
      tax_amount      as TaxAmount,
      net_amount      as NetAmount,
      salesperson_id  as SalespersonID
}
