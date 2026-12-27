@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Indent - Material Group VH'
@ObjectModel.dataCategory: #VALUE_HELP
@Search.searchable: true
define view entity ZMM_IND_MATGRP_VH
  as select distinct from ZMM_IND_REP1
{
      @Search.defaultSearchElement: true
  key MaterialGroup
}
where MaterialGroup <> ''
