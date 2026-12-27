@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Indent - Purchase Requisition VH'
@ObjectModel.dataCategory: #VALUE_HELP
@Search.searchable: true
define view entity ZMM_IND_PR_VH
  as select distinct from ZMM_IND_REP1
{
      @Search.defaultSearchElement: true
  key PurchaseRequisition
}
