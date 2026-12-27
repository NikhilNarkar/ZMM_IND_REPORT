@AbapCatalog.sqlViewName: 'ZMMGRNS'
@AbapCatalog.compiler.compareFilter: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'intend to grn report cds'
@Metadata.ignorePropagatedAnnotations: true
define view ZMM_INDGRN_REPORTS as select distinct from I_PurchaseOrderAPI01   as p
    inner join            I_PurchaseOrderItemAPI01  as c on c.PurchaseOrder = p.PurchaseOrder

//       left outer join            I_GoodsMovementCube    as i on p.PurchaseOrder = i.PurchaseOrder
//                                                       and i.PurchaseOrderItem = c.PurchaseOrderItem 
     
     
    inner join            I_GoodsMovementCube    as i on p.PurchaseOrder = i.PurchaseOrder
                                                       and i.PurchaseOrderItem = c.PurchaseOrderItem
    left outer join       I_InspectionLot        as g on  g.PurchasingDocument     = p.PurchaseOrder
                                                      and g.PurchasingDocumentItem = c.PurchaseOrderItem
                                                      and g.MaterialDocument = i.MaterialDocument
                                                      and g.MaterialDocumentItem = i.MaterialDocumentItem
                                                      and g.MaterialDocumentYear = i.MaterialDocumentYear
    left outer join       I_InspLotUsageDecision as j on j.InspectionLot = g.InspectionLot
    left outer join       I_MaterialDocumentItem_2 as k on k.PurchaseOrder =  p.PurchaseOrder
                                                        and k.PurchaseOrderItem =  c.PurchaseOrderItem
                                                       and k.MaterialDocument = i.MaterialDocument
                                                      and k.MaterialDocumentItem = i.MaterialDocumentItem 
                                                      and k.MaterialDocumentYear = i.MaterialDocumentYear
    inner join I_ProductGroupText_2 as l on l.ProductGroup  = c.MaterialGroup
    inner join I_ProductTypeText as m on m.ProductType = c.MaterialType    
                                      and m.Language = 'E'
    left outer join C_SupplierInvoiceItemDEX as n on n.PurchaseOrder = p.PurchaseOrder
                                                and n.PurchaseOrderItem = c.PurchaseOrderItem  
                                                and n.PrmtHbReferenceDocument = i.MaterialDocument
                                                and n.PrmtHbReferenceDocumentFsclYr = i.MaterialDocumentYear                                     
    left outer join C_SupplierInvoiceDEX as o on o.SupplierInvoice = n.SupplierInvoice    
    left outer join I_MaterialDocumentHeader_2 as q on q.MaterialDocument =  i.MaterialDocument  
    and q.MaterialDocumentYear = i.MaterialDocumentYear                                                                                                                                  
{ 
  key i.MaterialDocument,
  key i.MaterialDocumentItem,
  key i.MaterialDocumentYear,
  key i.MaterialDocumentRecordType,
  key g.InspectionLot,
  key i.PurchaseOrder,
  key c.PurchaseOrderItem,
  key n.SupplierInvoice,
      c.PurchaseOrderItemCategory,
      c.Plant,
      p.Supplier,
      p.PurchasingOrganization,
      p.PurchasingGroup,
      p.CreationDate,
      p.SupplyingPlant,
      p.PurchasingProcessingStatus,
      i.Batch,
      i.PostingDate,
      c.MaterialGroup,
      c.Material,
      c.MaterialType,
      c.OrderQuantity,
      c.UnderdelivTolrtdLmtRatioInPct,
      c.PurchaseOrderItemText,
      c.BaseUnit,
      i.GoodsReceiptQtyInBaseUnit,
//      k.QuantityInEntryUnit,
      k.QuantityInEntryUnit,
      i.GoodsMovementType,
      j.InspectionLotUsageDecisionCode,
      j.InspectionLotUsageDecidedOn,
      p.PurchaseOrderType,
      l.ProductGroupName,
      m.MaterialTypeName,
      c.IsCompletelyDelivered,      
      c.AccountAssignmentCategory,
      o.DocumentDate as zdocdate,
      o.PostingDate as zdate,
      o.SupplierInvoiceIDByInvcgParty,
      q.MaterialDocumentHeaderText
}
where
// c.PurchaseOrderItemCategory <> '7' 
//and  n.ReverseDocument = ''
//or (
//        c.PurchaseOrderItemCategory = '7'
//        and i.Batch <> ''
//    )
//and
 ( i.GoodsMovementType = '101' or i.GoodsMovementType = '102' or i.GoodsMovementType = '122' 
   or i.GoodsMovementType ='161' or i.GoodsMovementType = '641' or i.GoodsMovementType = '541' )   



    
