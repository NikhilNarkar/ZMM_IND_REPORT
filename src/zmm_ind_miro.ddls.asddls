@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Indent register - MIRO per GRN item'
define view entity ZMM_IND_MIRO
  as select from I_SuplrInvcItemPurOrdRefAPI01 as itm
    inner join   I_SupplierInvoiceAPI01        as hdr on  hdr.SupplierInvoice = itm.SupplierInvoice
                                                      and hdr.FiscalYear      = itm.FiscalYear
{
  key itm.PurchaseOrder,
  key itm.PurchaseOrderItem,
  key itm.ReferenceDocument,
  key itm.ReferenceDocumentFiscalYear,
  key itm.ReferenceDocumentItem,
      max( hdr.SupplierInvoice )               as MiroNo,
      max( hdr.PostingDate )                   as MiroDate,
      max( hdr.SupplierInvoiceIDByInvcgParty ) as VendorInvoiceNo,     // supplier's own bill no.

      itm.PurchaseOrderQuantityUnit            as MiroQtyUnit,
      @Semantics.quantity.unitOfMeasure: 'MiroQtyUnit'
      sum( itm.QuantityInPurchaseOrderUnit )   as MiroQty
}
where
      hdr.ReverseDocument                = ''   // ignore reversed MIROs
  and hdr.IsInvoice                      = 'X'  // invoices only, no credit memos
  and itm.SuplrInvcDeliveryCostCndnType  = ''   // NEW: material lines only, skip freight/delivery cost (ZFRB, ZDCB, ZCLR ...)
group by
  itm.PurchaseOrder,
  itm.PurchaseOrderItem,
  itm.ReferenceDocument,
  itm.ReferenceDocumentFiscalYear,
  itm.ReferenceDocumentItem,
  itm.PurchaseOrderQuantityUnit
