@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Room Interface View'
define root view entity ZI_ROOM_22AD305 
  as select from zroom_22ad305
  composition [0..*] of ZI_BOOK_22AD305 as _Bookings
{
  key room_id as RoomId,
  room_type as RoomType,
  @Semantics.amount.currencyCode: 'Currency'
  price as Price,
  currency as Currency,
  status as Status,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  last_changed_at as LastChangedAt,
  
  _Bookings // Make association public
}
