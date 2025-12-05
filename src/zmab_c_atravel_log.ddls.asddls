@AccessControl.authorizationCheck: #CHECK

@EndUserText.label: 'Consumption - Travel Approval'

@Metadata.allowExtensions: true

define root view entity ZMAB_C_ATRAVEL_LOG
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
      _Booking : redirected to composition child
      zmab_c_abooking_log,

      _Agency,
      _Customer
}
