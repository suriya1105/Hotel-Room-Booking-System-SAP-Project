@EndUserText.label: 'Booking Projection View'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.allowExtensions: true
define view entity ZC_BOOK_22AD305 
  as projection on ZI_BOOK_22AD305
{
  key BookingId,
  RoomId,
  GuestName,
  StartDate,
  EndDate,
  
  /* Associations */
  _Room : redirected to parent ZC_ROOM_22AD305
}
