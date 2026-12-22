# frozen_string_literal: true

module LocMarc
  # XML namespace of the MARC 21 slim schema (references/MARC21slim.xsd).
  class MarcNamespace < Lutaml::Xml::Namespace
    uri "http://www.loc.gov/MARC21/slim"
  end
end
