RSpec.describe "no unnecessary CAST" do
  describe "non-polymorphic associations with matching types" do
    it "does not add CAST for standard belongs_to/has_many" do
      sql = Author.joins(:articles).to_sql

      expect(sql).not_to include("CAST")
    end

    it "works correctly without CAST" do
      author = Author.create!(name: "Jane")
      article = Article.create!(author: author, title: "Testing")

      results = Author.joins(:articles).where(articles: { title: "Testing" })
      expect(results).to contain_exactly(author)
    end
  end

  describe "string PK + string FK (Document)" do
    it "does not add CAST when types are compatible" do
      sql = Document.joins(:activities).to_sql

      expect(sql).not_to include("CAST")
    end
  end
end
