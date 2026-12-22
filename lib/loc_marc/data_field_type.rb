# frozen_string_literal: true

require "lutaml/model"

module LocMarc
  class DataFieldType < Lutaml::Model::Serializable
    attribute :id, :string
    attribute :tag, :string
    attribute :ind1, :string
    attribute :ind2, :string
    attribute :subfield, SubfieldatafieldType, collection: true

    xml do
      root "dataFieldType"
      namespace MarcNamespace

      map_attribute "id", to: :id
      map_attribute "tag", to: :tag
      map_attribute "ind1", to: :ind1
      map_attribute "ind2", to: :ind2
      map_element "subfield", to: :subfield
    end
  end
end
