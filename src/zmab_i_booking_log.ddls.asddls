//
//@AbapCatalog.compiler.compareFilter: true
//@AbapCatalog.preserveKey: true
//@AbapCatalog.sqlViewName: 'ZVBOOK_LOG_MAB'

//@AccessControl.authorizationCheck: #CHECK
@AccessControl.authorizationCheck: #NOT_REQUIRED

@EndUserText.label: 'Interface - Booking'

define view entity zmab_i_booking_log
  as select from zbooking_log_mab as Booking


  association           to parent zmab_i_travel_log    as _Travel            on $projection.travel_id = _Travel.travel_id
  composition [0..*] of           zmab_i_booksuppl_log as _BookingSupplement


  association [1..1]    to        /DMO/I_Customer      as
               _Customer                                                     on $projection.customer_id =
                                                                                _Customer.CustomerID

  association [1..1]    to        /DMO/I_Carrier       as
                _Carrier                                                     on $projection.carrier_id =
                                                                                _Carrier.AirlineID

  association [1..*]    to        /DMO/I_Connection    as
             _Connection                                                     on $projection.connection_id =
                                                                                _Connection.ConnectionID

{
  key travel_id,
  key booking_id,
      begin_date,
      customer_id,
      carrier_id,
      connection_id,
      flight_date,
      flight_price,
      currency_code,
      booking_status,
      last_change_at,
      _Travel,
      _BookingSupplement,
      _Customer,
      _Carrier,
      _Connection
}
