# frozen_string_literal: true

class FacetSearchBuilder < Blacklight::FacetSearchBuilder
  include Blacklight::Solr::FacetSearchBuilderBehavior
  include BlacklightRangeLimit::RangeLimitBuilder

  # Scihist SearchBuilder extensions
  include SearchBuilder::AccessControlFilter
  include SearchBuilder::AdminOnlySearchFields
  include SearchBuilder::CustomSortLogic
  include SearchBuilder::AllSearchResultIdsBuilder

  # Controller-optional extensions
  include SearchBuilder::WithinCollectionBuilder
  include SearchBuilder::WithinFeaturedTopicBuilder
end
