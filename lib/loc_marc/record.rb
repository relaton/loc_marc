# frozen_string_literal: true

require "lutaml/model"

module LocMarc
  class Record < Lutaml::Model::Serializable
    attribute :type, :string
    attribute :id, :string
    attribute :leader, LeaderFieldType
    attribute :controlfield, ControlFieldType, collection: true
    attribute :datafield, DataFieldType, collection: true

    xml do
      root "record"
      namespace MarcNamespace

      map_attribute "type", to: :type
      map_attribute "id", to: :id
      map_element "leader", to: :leader
      map_element "controlfield", to: :controlfield
      map_element "datafield", to: :datafield
    end
  end
end
