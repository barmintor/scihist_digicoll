class ProcessorChainSearchService < ::Blacklight::SearchService
  include Kithe::BlacklightTools::SearchServiceBulkLoad 

  def search_builder
    super.tap { |builder| builder.processor_chain.concat @context.fetch(:additional_processor_chain, []) }
  end
end
