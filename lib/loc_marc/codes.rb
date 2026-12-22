# frozen_string_literal: true

module LocMarc
  module Codes
    class CodeList
      # Each subclass keeps its own entries in a class-level instance
      # variable, so codes from different lists do not overwrite each other.
      def self.database
        @database ||= {}
      end

      def self.parse_raw(raw_data)
        raw_data.split("\n").each do |line|
          next if line.empty?
          code, desc = line.split("\t")
          deprecated = (code[0] == '-')
          code = code[1..-1] if deprecated

          database[code] = {
            code: code,
            description: desc,
            deprecated: deprecated
          }
        end
      end

      def self.lookup(code)
        database[code]
      end
    end

    # Each list parses its data lazily, on first reference.
    autoload :Relator, "loc_marc/codes/relator"
    autoload :Language, "loc_marc/codes/language"
    autoload :Country, "loc_marc/codes/country"
    autoload :GeographicArea, "loc_marc/codes/geographic_area"
  end
end
