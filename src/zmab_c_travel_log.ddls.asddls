@AccessControl.authorizationCheck: #CHECK

@EndUserText.label: 'Consumption - Travel'

@Metadata.allowExtensions: true

define root view entity zmab_c_travel_log
  as projection on zmab_i_travel_log

{
  key travel_id          as TravelID,

      @ObjectModel.text.element: [ 'AgencyName' ]
      agency_id          as AgencyID,

      _Agency.Name       as AgencyName,

      @ObjectModel.text.element: [ 'CustomerName' ]
      customer_id        as CustomerID,

      _Customer.LastName as CustomerName,
      begin_date         as BeginDate,
      end_date           as EndDate,

      @Semantics.amount.currencyCode: 'CurrencyCode'
      booking_fee        as BookingFee,

      @Semantics.amount.currencyCode: 'CurrencyCode'
      total_price        as TotalPrice,

      @Semantics.currencyCode: true
      currency_code      as CurrencyCode,

      description        as Description,
      overall_status     as TravelStatus,
      last_changed_at    as LastChangedAt,
      /* Associations */
      _Agency,
      _Booking : redirected to composition child zmab_c_booking_log,

      _Currency,
      _Customer
}
