RSpec.describe Superpolymorphic::TypeResolver do
  describe ".column_type" do
    it "detects integer PK on Post" do
      expect(described_class.column_type(Post, "id")).to eq(:integer)
    end

    it "detects integer PK on Comment" do
      expect(described_class.column_type(Comment, "id")).to eq(:integer)
    end

    it "detects string PK on Document" do
      expect(described_class.column_type(Document, "id")).to eq(:string)
    end

    it "detects string FK on Activity.subject_id" do
      expect(described_class.column_type(Activity, "subject_id")).to eq(:string)
    end

    it "detects string type column on Activity.subject_type" do
      expect(described_class.column_type(Activity, "subject_type")).to eq(:string)
    end

    it "returns :other for unknown column" do
      expect(described_class.column_type(Post, "nonexistent")).to eq(:other)
    end
  end

  describe ".types_compatible?" do
    it "considers same types compatible" do
      expect(described_class.types_compatible?(:integer, :integer)).to be true
      expect(described_class.types_compatible?(:string, :string)).to be true
    end

    it "considers integer and bigint compatible" do
      expect(described_class.types_compatible?(:integer, :bigint)).to be true
      expect(described_class.types_compatible?(:bigint, :integer)).to be true
    end

    it "considers integer and string incompatible" do
      expect(described_class.types_compatible?(:integer, :string)).to be false
    end

    it "considers bigint and string incompatible" do
      expect(described_class.types_compatible?(:bigint, :string)).to be false
    end

    it "considers uuid and string compatible (same type family)" do
      expect(described_class.types_compatible?(:string, :string)).to be true
    end

    it "considers integer and uuid incompatible" do
      expect(described_class.types_compatible?(:integer, :uuid)).to be false
    end
  end
end
