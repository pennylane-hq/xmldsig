module Xmldsig
  class Transforms < Array
    class AttachmentContentSignatureTransform < Transform
      def transform
        node
      end
    end
  end
end
