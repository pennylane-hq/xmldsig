module Xmldsig
  class Transforms < Array
    class AttachmentContentSignature < Transform
      def transform
        node
      end
    end
  end
end
