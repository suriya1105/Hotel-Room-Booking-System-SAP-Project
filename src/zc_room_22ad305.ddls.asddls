@EndUserText.label: 'Room Projection View'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.allowExtensions: true
define root view entity ZC_ROOM_22AD305 
  provider contract transactional_query
  as projection on ZI_ROOM_22AD305
{
  key RoomId,
  RoomType,
  Price,
  Currency,
  Status,
  LastChangedAt,
  
  _Bookings : redirected to composition child ZC_BOOK_22AD305
}
