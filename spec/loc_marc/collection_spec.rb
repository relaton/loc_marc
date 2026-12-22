# frozen_string_literal: true

RSpec.describe LocMarc::Collection do
  let(:fixture) { File.expand_path("../fixtures/record_1.xml", __dir__) }
  let(:xml) { File.read(fixture) }

  it "parses the MARCXML fixture into records, fields and subfields" do
    coll = described_class.from_xml(xml)

    expect(coll.record.size).to eq 1

    record = coll.record.first
    expect(record.leader.content).to eq "02502aam a2200541Ii 4500"
    expect(record.controlfield.map(&:tag)).to eq %w[001 005 008]
    expect(record.controlfield.first.content).to eq "991000245609708106"

    datafield = record.datafield.first
    expect(datafield.tag).to eq "035"
    expect(datafield.ind1).to eq " "
    expect(datafield.ind2).to eq " "
    expect(datafield.subfield.map { |s| [s.code, s.content] })
      .to eq [["a", "(MdGbNIST)u188326"]]
  end

  it "serializes to MARCXML and round-trips through the parser" do
    coll = described_class.from_xml(xml)
    reparsed = described_class.from_xml(coll.to_xml)

    expect(reparsed.record.size).to eq 1

    original = coll.record.first
    copy = reparsed.record.first
    expect(copy.leader.content).to eq original.leader.content
    expect(copy.controlfield.map { |f| [f.tag, f.content] })
      .to eq original.controlfield.map { |f| [f.tag, f.content] }
    expect(copy.datafield.map { |f| [f.tag, f.ind1, f.ind2] })
      .to eq original.datafield.map { |f| [f.tag, f.ind1, f.ind2] }
    expect(copy.datafield.flat_map { |f| f.subfield.map { |s| [s.code, s.content] } })
      .to eq original.datafield.flat_map { |f| f.subfield.map { |s| [s.code, s.content] } }
  end

  it "serializes to YAML" do
    coll = described_class.from_xml(xml)

    expect(coll.to_yaml).to_not be_nil
  end
end
