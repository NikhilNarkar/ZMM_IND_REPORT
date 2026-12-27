@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Indent - Company Code VH'
@ObjectModel.dataCategory: #VALUE_HELP
@Search.searchable: true
define view entity ZMM_IND_COMPCODE_VH
  as select distinct from ZMM_IND_REP1
{
      @Search.defaultSearchElement: true
  key CompanyCode
}
where CompanyCode <> ''
