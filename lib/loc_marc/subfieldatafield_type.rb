# frozen_string_literal: true

require "lutaml/model"

module LocMarc
  class SubfieldatafieldType < Lutaml::Model::Serializable
    attribute :content, :string
    attribute :id, :string
    attribute :code, :string

    xml do
      root "subfieldatafieldType"
      namespace MarcNamespace

      map_content to: :content
      map_attribute "id", to: :id
      map_attribute "code", to: :code
    end
  end
end
