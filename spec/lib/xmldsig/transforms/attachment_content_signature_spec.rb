require 'spec_helper'
require 'byebug'

describe Xmldsig::Transforms::AttachmentContentSignature do
  let(:unsigned_xml) { File.read('spec/fixtures/unsigned_attachment_content_signature.xml') }
  let(:unsigned_document) { Xmldsig::SignedDocument.new(unsigned_xml) }

  let(:transform_node) { unsigned_document.signatures.first.references[2].transforms[0] }
  subject(:attachment_content_transform) { described_class.new(unsigned_document.document, transform_node) }

  it 'returns the node' do
    expect(attachment_content_transform.transform).to eq(unsigned_document.document)
  end
end
