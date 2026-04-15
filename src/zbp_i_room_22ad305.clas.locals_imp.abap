CLASS lhc_Room DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR Room RESULT result.

    METHODS create FOR MODIFY
      IMPORTING entities FOR CREATE Room.

    METHODS update FOR MODIFY
      IMPORTING entities FOR UPDATE Room.

    METHODS delete FOR MODIFY
      IMPORTING keys FOR DELETE Room.

    METHODS read FOR READ
      IMPORTING keys FOR READ Room RESULT result.

    METHODS lock FOR LOCK
      IMPORTING keys FOR LOCK Room.

    METHODS rba_Bookings FOR READ
      IMPORTING keys_rba FOR READ Room\_Bookings FULL result_requested RESULT result LINK association_links.

    METHODS cba_Bookings FOR MODIFY
      IMPORTING entities_cba FOR CREATE Room\_Bookings.
ENDCLASS.

CLASS lhc_Room IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD create.
    LOOP AT entities ASSIGNING FIELD-SYMBOL(<ls_room>).
      INSERT zroom_22ad305 FROM @( VALUE #(
        client          = sy-mandt
        room_id         = <ls_room>-RoomID
        room_type       = <ls_room>-RoomType
        price           = <ls_room>-Price
        currency        = <ls_room>-Currency
        status          = <ls_room>-Status
        last_changed_at = <ls_room>-LastChangedAt
      ) ).
    ENDLOOP.
  ENDMETHOD.

  METHOD update.
    LOOP AT entities ASSIGNING FIELD-SYMBOL(<ls_room_upd>).
      UPDATE zroom_22ad305
        SET room_type = @<ls_room_upd>-RoomType,
            price     = @<ls_room_upd>-Price,
            currency  = @<ls_room_upd>-Currency,
            status    = @<ls_room_upd>-Status
        WHERE room_id = @<ls_room_upd>-RoomID.
    ENDLOOP.
  ENDMETHOD.

  METHOD delete.
    LOOP AT keys ASSIGNING FIELD-SYMBOL(<ls_del_key>).
      DELETE FROM zroom_22ad305 WHERE room_id = @<ls_del_key>-RoomID.
    ENDLOOP.
  ENDMETHOD.

  METHOD read.
    SELECT * FROM zroom_22ad305
      FOR ALL ENTRIES IN @keys
      WHERE room_id = @keys-RoomID
      INTO CORRESPONDING FIELDS OF TABLE @result.
  ENDMETHOD.

  METHOD lock.
    " Implementation for locking if required
  ENDMETHOD.

  METHOD rba_Bookings.
  ENDMETHOD.

  METHOD cba_Bookings.
    LOOP AT entities_cba ASSIGNING FIELD-SYMBOL(<ls_cba>).
      LOOP AT <ls_cba>-%target ASSIGNING FIELD-SYMBOL(<ls_book_create>).
        INSERT zbook_22ad305 FROM @( VALUE #(
          client     = sy-mandt
          booking_id = <ls_book_create>-BookingID
          room_id    = <ls_cba>-RoomID
          guest_name = <ls_book_create>-GuestName
          start_date = <ls_book_create>-StartDate
          end_date   = <ls_book_create>-EndDate
        ) ).
      ENDLOOP.
    ENDLOOP.
  ENDMETHOD.

ENDCLASS.

CLASS lsc_saver DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.
    METHODS finalize REDEFINITION.
    METHODS check_before_save REDEFINITION.
    METHODS save REDEFINITION.
    METHODS cleanup REDEFINITION.
    METHODS cleanup_finalize REDEFINITION.
ENDCLASS.

CLASS lsc_saver IMPLEMENTATION.
  METHOD finalize.
  ENDMETHOD.

  METHOD check_before_save.
  ENDMETHOD.

  METHOD save.
  ENDMETHOD.

  METHOD cleanup.
  ENDMETHOD.

  METHOD cleanup_finalize.
  ENDMETHOD.
ENDCLASS.
