require 'rails_helper'

RSpec.describe CollectionShowController do
  let(:controller) do
    described_class.new
  end
  let(:collection_params) do
    { collection_id: collection.friendlier_id }
  end
  let(:collection) { create(:collection, title: "The Collection", default_sort_field: nil) }
  let(:search_state) { controller.send :search_state }
  let(:search_service) { controller.search_service }

  subject(:search_builder) do
    search_service.search_builder.with(search_state)
  end

  context "showing a collection" do
    let(:collection_fq) { "{!term f=collection_id_ssim}#{collection.id}" }
    let(:base_processor_chain) { ::SearchBuilder.default_processor_chain.dup }
    let(:expected_processor_chain) { base_processor_chain + [:within_collection] }
    let(:access_control_fq) { "{!term f=published_bsi}1" }
    let(:expected_solr_params_fq) { [access_control_fq, collection_fq] }
    let(:actual_solr_params) { search_builder.to_h }

    before do
      controller.params = ActionController::Parameters.new(collection_params)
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