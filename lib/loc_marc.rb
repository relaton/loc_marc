# frozen_string_literal: true

module LocMarc
  autoload :VERSION, "loc_marc/version"

  class Error < StandardError; end

  autoload :MarcNamespace, "loc_marc/namespace"
  autoload :Collection, "loc_marc/collection"
  autoload :Record, "loc_marc/record"
  autoload :LeaderFieldType, "loc_marc/leader_field_type"
  autoload :ControlFieldType, "loc_marc/control_field_type"
  autoload :DataFieldType, "loc_marc/data_field_type"
  autoload :SubfieldatafieldType, "loc_marc/subfieldatafield_type"
  autoload :Codes, "loc_marc/codes"
end
