@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Booking Interface View'
define view entity ZI_BOOK_22AD305 
  as select from zbook_22ad305
  association to parent ZI_ROOM_22AD305 as _Room on $projection.RoomId = _Room.RoomId
{
  key booking_id as BookingId,
  room_id as RoomId,
  guest_name as GuestName,
  start_date as StartDate,
  end_date as EndDate,
  
  _Room // Make association public
}
