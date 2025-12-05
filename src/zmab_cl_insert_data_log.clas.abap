CLASS zmab_cl_insert_data_log DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZMAB_CL_INSERT_DATA_LOG IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    DATA lt_travel   TYPE TABLE OF ztravel_log_mab.
    DATA lt_booking  TYPE TABLE OF zbooking_log_mab.
    DATA lt_book_sup TYPE TABLE OF zbooksup_log_mab.

    SELECT travel_id,
           agency_id,
           customer_id,
           begin_date,
           end_date,
           booking_fee,
           total_price,
           currency_code,
           description,
           status        AS overall_status,
           createdby     AS create_by,
           createdat     AS create_at,
           lastchangedby AS last_change_by,
           lastchangedat AS last_changed_at
      FROM /dmo/travel
      INTO CORRESPONDING FIELDS OF TABLE @lt_travel
      UP TO 50 ROWS.

    SELECT * FROM /dmo/booking
      FOR ALL ENTRIES IN @lt_travel
      WHERE travel_id = @lt_travel-travel_id
      INTO CORRESPONDING FIELDS OF TABLE @lt_booking.

    SELECT * FROM /dmo/book_suppl
      FOR ALL ENTRIES IN @lt_booking
      WHERE travel_id  = @lt_booking-travel_id
        AND booking_id = @lt_booking-booking_id
      INTO CORRESPONDING FIELDS OF TABLE @lt_book_sup.

    DELETE FROM ztravel_log_mab.
    DELETE FROM zbooking_log_mab.
    DELETE FROM zbooksup_log_mab.

    INSERT: ztravel_log_mab FROM TABLE @lt_travel,
            zbooking_log_mab FROM TABLE @lt_booking,
            zbooksup_log_mab FROM TABLE @lt_book_sup.

    out->write('DONE' ).

  ENDMETHOD.
ENDCLASS.
