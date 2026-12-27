@AbapCatalog.sqlViewName: 'ZMM_IND1'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'indent register'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
@Search.searchable: true
define view ZMM_IND_REP1

  as select from    I_PurchaseRequisitionAPI01     as e

    left outer join I_PurchaseRequisitionItemAPI01 as d on d.PurchaseRequisition = e.PurchaseRequisition

    left outer join I_PurchaseOrderItemAPI01       as a on  a.PurchaseRequisition     = d.PurchaseRequisition
                                                        and a.PurchaseRequisitionItem = d.PurchaseRequisitionItem

    left outer join I_PurchaseOrderHistoryAPI01    as b
                                                        on  b.PurchaseOrder             = a.PurchaseOrder
                                                        and b.PurchaseOrderItem         = a.PurchaseOrderItem
                                                        and b.PurchasingHistoryCategory = 'E'

    left outer join ZMM_INDGRN_REPORTS             as c on  c.PurchaseOrder        = a.PurchaseOrder
                                                        and c.PurchaseOrderItem    = a.PurchaseOrderItem
                                                        and c.MaterialDocument     = b.PurchasingHistoryDocument
                                                        and c.MaterialDocumentItem = b.PurchasingHistoryDocumentItem
                                                        and c.MaterialDocumentYear = b.PurchasingHistoryDocumentYear

    left outer join ZMM_IND_MIRO                   as m on  m.PurchaseOrder               = b.PurchaseOrder
                                                        and m.PurchaseOrderItem           = b.PurchaseOrderItem
                                                        and m.ReferenceDocument           = b.PurchasingHistoryDocument
                                                        and m.ReferenceDocumentFiscalYear = b.PurchasingHistoryDocumentYear
                                                        and m.ReferenceDocumentItem       = b.PurchasingHistoryDocumentItem

    left outer join ZMM_IND_MIRO_PO                as mp on  mp.PurchaseOrder     = a.PurchaseOrder
                                                         and mp.PurchaseOrderItem = a.PurchaseOrderItem

{
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZMM_IND_PR_VH', element: 'PurchaseRequisition' } }]
      @Search.defaultSearchElement: true
  key d.PurchaseRequisition,
  key d.PurchaseRequisitionItem,

  key coalesce( a.PurchaseOrder, 'NA' )                  as PurchaseOrder,
  key coalesce( a.PurchaseOrderItem, '00000' )           as PurchaseOrderItem,

  key coalesce( b.PurchasingHistoryDocument, 'NA' )      as PurchasingHistoryDocument,
  key coalesce( b.PurchasingHistoryDocumentItem, '0000' ) as PurchasingHistoryDocumentItem,
  key coalesce( b.PurchasingHistoryDocumentYear, '0000' ) as PurchasingHistoryDocumentYear,

  key coalesce( c.MaterialDocument, 'NA' )               as MaterialDocument,
  key coalesce( c.MaterialDocumentItem, '0000' )         as MaterialDocumentItem,
  key coalesce( c.MaterialDocumentYear, '0000' )         as MaterialDocumentYear,

      /* Fields */

      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZMM_IND_COMPCODE_VH', element: 'CompanyCode' } }]
      coalesce( a.CompanyCode, '' )                      as CompanyCode,

      a.Material,
      a.PurchaseOrderItemText,
      d.PurchasingOrganization,

      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZMM_IND_PLANT_VH', element: 'Plant' } }]
      d.Plant,

      d.PurReqCreationDate,
      b.PostingDate,
      b.PurchaseOrderQuantityUnit,
      @Semantics.quantity.unitOfMeasure:'PurchaseOrderQuantityUnit'
      b.Quantity,
      c.InspectionLotUsageDecisionCode,
      d.PurchaseRequisitionType,
      d.DeliveryDate,
      d.MaterialPlannedDeliveryDurn,
      d.PurchaseRequisitionStatus,

      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZMM_IND_MATGRP_VH', element: 'MaterialGroup' } }]
      d.MaterialGroup,

      a.OrderQuantity,
      @Semantics.quantity.unitOfMeasure:'PurchaseOrderQuantityUnit'
      d.RequestedQuantity,

      m.MiroNo,
      m.MiroDate,
      m.VendorInvoiceNo,
      m.MiroQtyUnit,
      @Semantics.quantity.unitOfMeasure:'MiroQtyUnit'
      m.MiroQty,

      // Pending Qty = PO Order Qty - total MIRO Qty of the PO item
      cast( a.OrderQuantity as abap.dec( 13, 3 ) )
        - coalesce( cast( mp.TotalMiroQty as abap.dec( 13, 3 ) ), cast( 0 as abap.dec( 13, 3 ) ) )
                                                          as PendingQty,

      case
            when a.PurchasingDocumentDeletionCode <> '' then 'Deleted'
            else ''
          end                                 as Status,

      case
       when d.IsDeleted = 'X' then 'Deleted'
       else ''
      end                                     as PRStatus

}
where
  d.PurchaseRequisition is not initial


union

select from       I_PurchaseRequisitionAPI01     as e
  left outer join I_PurchaseRequisitionItemAPI01 as d on e.PurchaseRequisition = d.PurchaseRequisition

  left outer join I_PurchaseOrderItemAPI01       as a on  a.PurchaseRequisition     = d.PurchaseRequisition
                                                      and a.PurchaseRequisitionItem = d.PurchaseRequisitionItem

  left outer join I_PurchaseOrderHistoryAPI01    as b on  b.PurchaseOrder             = a.PurchaseOrder
                                                      and b.PurchaseOrderItem         = a.PurchaseOrderItem
                                                      and b.PurchasingHistoryCategory = 'E'

  left outer join ZMM_INDGRN_REPORTS             as c on  c.PurchaseOrder        = a.PurchaseOrder
                                                      and c.PurchaseOrderItem    = a.PurchaseOrderItem
                                                      and c.MaterialDocument     = b.PurchasingHistoryDocument
                                                      and c.MaterialDocumentItem = b.PurchasingHistoryDocumentItem
                                                      and c.MaterialDocumentYear = b.PurchasingHistoryDocumentYear

  left outer join ZMM_IND_MIRO                   as m on  m.PurchaseOrder               = b.PurchaseOrder
                                                      and m.PurchaseOrderItem           = b.PurchaseOrderItem
                                                      and m.ReferenceDocument           = b.PurchasingHistoryDocument
                                                      and m.ReferenceDocumentFiscalYear = b.PurchasingHistoryDocumentYear
                                                      and m.ReferenceDocumentItem       = b.PurchasingHistoryDocumentItem

  left outer join ZMM_IND_MIRO_PO                as mp on  mp.PurchaseOrder     = a.PurchaseOrder
                                                       and mp.PurchaseOrderItem = a.PurchaseOrderItem

{
  key d.PurchaseRequisition,
  key d.PurchaseRequisitionItem,

  key coalesce( a.PurchaseOrder, 'NA' )                  as PurchaseOrder,
  key coalesce( a.PurchaseOrderItem, '00000' )           as PurchaseOrderItem,

  key coalesce( b.PurchasingHistoryDocument, 'NA' )      as PurchasingHistoryDocument,
  key coalesce( b.PurchasingHistoryDocumentItem, '0000' ) as PurchasingHistoryDocumentItem,
  key coalesce( b.PurchasingHistoryDocumentYear, '0000' ) as PurchasingHistoryDocumentYear,

  key coalesce( c.MaterialDocument, 'NA' )               as MaterialDocument,
  key coalesce( c.MaterialDocumentItem, '0000' )         as MaterialDocumentItem,
  key coalesce( c.MaterialDocumentYear, '0000' )         as MaterialDocumentYear,

      /* Fields */

      coalesce( a.CompanyCode, '' )                      as CompanyCode,
      a.Material,
      a.PurchaseOrderItemText,
      d.PurchasingOrganization,
      d.Plant,
      d.PurReqCreationDate,
      b.PostingDate,
      b.PurchaseOrderQuantityUnit,
      b.Quantity,
      c.InspectionLotUsageDecisionCode,
      d.PurchaseRequisitionType,
      d.DeliveryDate,
      d.MaterialPlannedDeliveryDurn,
      d.PurchaseRequisitionStatus,
      d.MaterialGroup,
      a.OrderQuantity,
      d.RequestedQuantity,

      m.MiroNo,
      m.MiroDate,
      m.VendorInvoiceNo,
      m.MiroQtyUnit,
      m.MiroQty,

      cast( a.OrderQuantity as abap.dec( 13, 3 ) )
        - coalesce( cast( mp.TotalMiroQty as abap.dec( 13, 3 ) ), cast( 0 as abap.dec( 13, 3 ) ) )
                                                          as PendingQty,

      case
         when a.PurchasingDocumentDeletionCode <> '' then 'Deleted'
         else ''
       end                                    as Status,

      case
      when d.IsDeleted = 'X' then 'Deleted'
      else ''
      end                                     as PRStatus

}
where
  d.PurchaseRequisition is not initial
