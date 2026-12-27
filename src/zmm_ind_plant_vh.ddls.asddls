@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Indent - Plant VH'
@ObjectModel.dataCategory: #VALUE_HELP
@Search.searchable: true
define view entity ZMM_IND_PLANT_VH
  as select distinct from ZMM_IND_REP1
{
      @Search.defaultSearchElement: true
  key Plant
}
where Plant <> ''
