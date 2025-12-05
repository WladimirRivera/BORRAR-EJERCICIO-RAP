//@AccessControl.authorizationCheck: #CHECK
@AccessControl.authorizationCheck: #NOT_REQUIRED

@EndUserText.label: 'Consumption - Booking Supplement'

@Metadata.allowExtensions: true

define view entity zmab_c_booksuppl_log
  as projection on zmab_i_booksuppl_log

{
  key travel_id                   as TravelID,
  key booking_id                  as BookingID,

  key booking_supplement_id       as
        BookingSupplementID,

      @ObjectModel.text.element: [ 'SupplementDescription' ]
      supplement_id               as SupplementID,

      _SupplementText.Description as
      SupplementDescription : localized,

      @Semantics.amount.currencyCode: 'CurrencyCode'
      price                       as Price,

      @Semantics.currencyCode: true
      currency                    as CurrencyCode,

      last_changed_at             as LastChangedAt,
      /* Associations */
      _Travel : redirected to zmab_c_travel_log,
      _Booking : redirected to parent zmab_c_booking_log,

      _Product,
      _SupplementText
}
