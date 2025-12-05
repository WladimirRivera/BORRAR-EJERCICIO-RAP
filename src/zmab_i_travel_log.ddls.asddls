//@AbapCatalog.compiler.compareFilter: true
//@AbapCatalog.preserveKey: true
//@AbapCatalog.sqlViewName: 'ZV_TRAV_LOG_MAB'

@AccessControl.authorizationCheck: #CHECK

@EndUserText.label: 'Interface - Travel'

define root view entity zmab_i_travel_log
  as select from ztravel_log_mab as Travel

  composition [0..*] of zmab_i_booking_log as _Booking  
  association [0..1] to /DMO/I_Agency      as _Agency   on $projection.agency_id = _Agency.AgencyID
  association [0..1] to /DMO/I_Customer    as _Customer on $projection.customer_id = _Customer.CustomerID
  association [0..1] to I_Currency         as _Currency on $projection.currency_code = _Currency.Currency
//  association [1..1] to /DMO/I_Overall_Status_VH as _OverallStatus on $projection.overall_status = _OverallStatus.OverallStatus
{
  key travel_id,

      agency_id,
      customer_id,
      begin_date,
      end_date,

      @Semantics.amount.currencyCode: 'currency_code'
      booking_fee,

      @Semantics.amount.currencyCode: 'currency_code'
      total_price,

//      @Semantics.currencyCode: true
      currency_code,

      description,
      overall_status,

      @Semantics.user.createdBy: true
      create_by,

      @Semantics.systemDateTime.createdAt: true
      create_at,

      @Semantics.user.lastChangedBy: true
      last_change_by,

      @Semantics.systemDateTime.lastChangedAt: true
      last_changed_at,

// _________________________________
      _Booking,
      _Agency,
      _Customer,
      _Currency
}
