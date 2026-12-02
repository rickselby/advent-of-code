# frozen_string_literal: true

describe AdventOfCode::Year2027::Day01::Part2 do
  describe "result" do
    subject { described_class.new(data).result }

    let(:data) do
      <<~DATA
        57
        57
        55
        57
        76
        78
        57
        45
        43
        78
        43
        76
        43
        78
        57
        45
        57
        76
        43
        43
        76
      DATA
    end

    it { is_expected.to eq 193_050 }
  end
end
