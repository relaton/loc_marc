# frozen_string_literal: true

require "lutaml/model"

module LocMarc
  class ControlFieldType < Lutaml::Model::Serializable
    attribute :content, :string
    attribute :id, :string
    attribute :tag, :string

    xml do
      root "controlFieldType"
      namespace MarcNamespace

      map_content to: :content
      map_attribute "id", to: :id
      map_attribute "tag", to: :tag
    end
  end
end
