# frozen_string_literal: true

describe AdventOfCode::Year2027::Day02::Part2 do
  describe "result" do
    subject { described_class.new(data).result }

    data = {
      "rybryb"             => 32,
      "vrvbvg"             => 33,
      "groovyyoyo"         => 55,
      "roygbvroygbvroygbv" => 103,
    }

    data.each do |string, result|
      context "with the input #{string}" do
        let(:data) { string }

        it { is_expected.to eq result }
      end
    end
  end
end
