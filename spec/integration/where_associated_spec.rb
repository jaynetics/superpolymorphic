RSpec.describe "where.associated and where.missing" do
  describe "where.associated" do
    it "adds CAST for integer PK + text FK" do
      sql = Post.where.associated(:activities).to_sql

      expect(sql).to include("CAST")
      expect(sql).to include("AS TEXT")
    end

    it "returns only posts with activities" do
      post_with = Post.create!(title: "Active")
      Post.create!(title: "Inactive")
      Activity.create!(subject: post_with, action: "view")

      results = Post.where.associated(:activities)
      expect(results).to contain_exactly(post_with)
    end
  end

  describe "where.missing" do
    it "adds CAST for integer PK + text FK" do
      sql = Post.where.missing(:activities).to_sql

      expect(sql).to include("CAST")
      expect(sql).to include("AS TEXT")
    end

    it "returns only posts without activities" do
      post_with = Post.create!(title: "Active")
      post_without = Post.create!(title: "Inactive")
      Activity.create!(subject: post_with, action: "view")

      results = Post.where.missing(:activities)
      expect(results).to contain_exactly(post_without)
    end
  end
end
