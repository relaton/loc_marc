# frozen_string_literal: true

require_relative "../spec_helper"

# The code lists follow the two-tier Context law: the raw TSV is global
# read-only content (a frozen string every Ractor reads), the parsed
# entries are per Ractor. A worker builds its own table on first lookup;
# nothing is written to a class ivar from a non-main Ractor.
RSpec.describe "LocMarc::Codes from a non-main Ractor" do
  def ractor_value(ractor)
    ractor.respond_to?(:value) ? ractor.value : ractor.take
  end

  before do
    skip "Ractor is required" unless defined?(Ractor) && Ractor.respond_to?(:new)
  end

  it "builds a code list's table in a worker Ractor from the frozen raw data" do
    # Load the list on the main Ractor (a worker must not autoload) and
    # leave its table unbuilt, so the worker builds its own copy.
    LocMarc::Codes::Country.name

    got = ractor_value(Ractor.new do
      [
        LocMarc::Codes::Country.lookup("aa")[:description],
        LocMarc::Codes::Country.lookup("ac"),
        LocMarc::Codes::Country.lookup("no-such-code"),
      ]
    end)

    expect(got).to eq([
      "Albania",
      { code: "ac", description: "Ashmore and Cartier Islands", deprecated: true },
      nil,
    ])
  end

  it "keeps each list's worker table its own" do
    LocMarc::Codes::Country.name
    LocMarc::Codes::GeographicArea.name

    got = ractor_value(Ractor.new do
      [
        LocMarc::Codes::Country.lookup("aa")[:description],
        LocMarc::Codes::GeographicArea.lookup("aa")[:description],
      ]
    end)

    expect(got).to eq(["Albania", "Amur River (China and Russia)"])
  end

  it "does not share the main Ractor's table with the worker" do
    LocMarc::Codes::Relator.name
    main_table = LocMarc::Codes::Relator.database

    got = ractor_value(Ractor.new do
      LocMarc::Codes::Relator.lookup("aut")[:description]
    end)

    expect(got).to eq("Author")
    expect(LocMarc::Codes::Relator.database).to equal(main_table)
  end
end
