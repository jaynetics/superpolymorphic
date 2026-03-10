RSpec.describe Superpolymorphic::CastNode do
  let(:table) { Arel::Table.new(:posts) }
  let(:attribute) { table[:id] }

  describe "#initialize" do
    it "stores the expression and cast_type" do
      node = described_class.new(attribute, "TEXT")

      expect(node.expr).to eq(attribute)
      expect(node.cast_type).to eq("TEXT")
    end
  end

  describe "#eq" do
    it "produces an equality node" do
      other_table = Arel::Table.new(:activities)
      node = described_class.new(attribute, "TEXT")
      equality = node.eq(other_table[:subject_id])

      expect(equality).to be_a(Arel::Nodes::Equality)
    end
  end

  describe "#eql? / #hash" do
    it "considers identical nodes equal" do
      node_a = described_class.new(attribute, "TEXT")
      node_b = described_class.new(attribute, "TEXT")

      expect(node_a).to eql(node_b)
      expect(node_a.hash).to eq(node_b.hash)
    end

    it "considers nodes with different cast_type not equal" do
      node_a = described_class.new(attribute, "TEXT")
      node_b = described_class.new(attribute, "INTEGER")

      expect(node_a).not_to eql(node_b)
    end
  end

  describe "SQL generation" do
    it "generates CAST SQL via the visitor" do
      node = described_class.new(attribute, "TEXT")
      sql = node.to_sql

      expect(sql).to match(/CAST\("posts"\."id" AS TEXT\)/)
    end
  end
end
