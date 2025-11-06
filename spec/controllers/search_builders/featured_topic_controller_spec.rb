require 'rails_helper'

RSpec.describe FeaturedTopicController do
  let(:controller) do
    described_class.new
  end
  let(:slug_params) do
    { slug: slug }
  end
  let(:featured_topic) { FeaturedTopic.from_slug(slug) }
  let(:search_state) { controller.send :search_state }
  let(:search_service) { controller.search_service }

  subject(:search_builder) do
    search_service.search_builder.with(search_state)
  end

  context "basic featured topic" do
    let(:slug) { 'scientific_education' }
    let(:base_processor_chain) { ::SearchBuilder.default_processor_chain.dup }
    let(:expected_processor_chain) { base_processor_chain + [:within_featured_topic] }
    let(:access_control_fq) { "{!term f=published_bsi}1" }
    let(:expected_solr_params_fq) { [access_control_fq, featured_topic.solr_fq] }
    let(:actual_solr_params) { search_builder.to_h }

    before do
      controller.params = ActionController::Parameters.new(slug_params)
      allow(controller).to receive(:current_user) # in params ref in .search_service_context
    end

    it "has the correct param processors" do
      expect(search_builder.processor_chain).to eql(expected_processor_chain)
    end

    it "produces expected solr query" do
      expect(actual_solr_params['fq']).to eql(expected_solr_params_fq)
      expect(actual_solr_params['q']).to be_nil
    end
  end
end