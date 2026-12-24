# frozen_string_literal: true

module LocMarc
  module Codes
    # A MARC code list: the raw TSV is global read-only content (a frozen
    # string every Ractor can read), the parsed entries are per Ractor —
    # a class-level Hash populated on the main Ractor cannot be read from
    # a non-main Ractor (Ractor::IsolationError), and a worker that
    # arrived first would try to write the ivar. The main Ractor keeps its
    # table in the list's own ivar; a worker builds its own copy in that
    # Ractor's local storage on first lookup.
    class CodeList
      # A worker Ractor's parsed tables, keyed by the code-list class.
      RACTOR_DATABASES_SLOT = :loc_marc_codes_ractor_databases

      class << self
        # Record the list's raw TSV (called from each list's class body).
        def parse_raw(raw_data)
          @raw_data = raw_data.freeze
        end

        # The list's entries: code => { code:, description:, deprecated: }.
        def database
          if main_ractor?
            @database ||= build_database
          else
            tables = (Thread.current[RACTOR_DATABASES_SLOT] ||= {})
            tables[self] ||= build_database
          end
        end

        def lookup(code)
          database[code]
        end

        private

        def main_ractor?
          !defined?(::Ractor) || ::Ractor.current == ::Ractor.main
        end

        def build_database
          (@raw_data || "").split("\n").each_with_object({}) do |line, table|
            next if line.empty?

            code, desc = line.split("\t")
            deprecated = (code[0] == "-")
            code = code[1..-1] if deprecated

            table[code] = {
              code: code,
              description: desc,
              deprecated: deprecated,
            }
          end
        end
      end
    end

    # Each list parses its data lazily, on first reference.
    autoload :Relator, "loc_marc/codes/relator"
    autoload :Language, "loc_marc/codes/language"
    autoload :Country, "loc_marc/codes/country"
    autoload :GeographicArea, "loc_marc/codes/geographic_area"
  end
end
