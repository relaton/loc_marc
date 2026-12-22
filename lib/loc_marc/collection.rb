# frozen_string_literal: true

require "lutaml/model"

module LocMarc
  class Collection < Lutaml::Model::Serializable
    attribute :id, :string
    attribute :record, Record, collection: true

    xml do
      root "collection"
      namespace MarcNamespace

      map_attribute "id", to: :id
      map_element "record", to: :record
    end
  end
end
