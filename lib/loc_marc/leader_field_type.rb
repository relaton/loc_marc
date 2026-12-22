# frozen_string_literal: true

require "lutaml/model"

module LocMarc
  class LeaderFieldType < Lutaml::Model::Serializable
    attribute :content, :string
    attribute :id, :string

    xml do
      root "leaderFieldType"
      namespace MarcNamespace

      map_content to: :content
      map_attribute "id", to: :id
    end
  end
end
