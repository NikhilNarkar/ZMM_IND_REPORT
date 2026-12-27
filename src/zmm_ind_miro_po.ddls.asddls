@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Indent register - total MIRO qty per PO item'
define view entity ZMM_IND_MIRO_PO
  as select from ZMM_IND_MIRO
{
  key PurchaseOrder,
  key PurchaseOrderItem,
      MiroQtyUnit,
      @Semantics.quantity.unitOfMeasure: 'MiroQtyUnit'
      sum( MiroQty ) as TotalMiroQty
}
group by
  PurchaseOrder,
  PurchaseOrderItem,
  MiroQtyUnit
