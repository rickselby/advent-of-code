# frozen_string_literal: true

describe AdventOfCode::Year2027::Day02::Part1 do
  describe "result" do
    subject { described_class.new(data).result }

    data = {
      "obbvb"  => 16,
      "roygbv" => 11,
      "vbgyor" => 30,
      "vvvvvv" => 35,
    }

    data.each do |string, result|
      context "with the input #{string}" do
        let(:data) { string }

        it { is_expected.to eq result }
      end
    end
  end
end
