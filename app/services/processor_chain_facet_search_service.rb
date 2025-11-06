class ProcessorChainFacetSearchService < ::Blacklight::FacetSearchService
  def search_builder
    super.tap { |builder| builder.processor_chain.concat @context.fetch(:additional_processor_chain, []) }
  end
end
