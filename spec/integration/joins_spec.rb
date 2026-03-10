RSpec.describe "joins with polymorphic associations" do
  describe "integer PK + text FK" do
    it "adds CAST to the join SQL" do
      sql = Post.joins(:activities).to_sql

      expect(sql).to include("CAST")
      expect(sql).to include("AS TEXT")
      expect(sql).to include("INNER JOIN")
    end

    it "returns correct records" do
      post = Post.create!(title: "Hello")
      Activity.create!(subject: post, action: "view")
      Activity.create!(subject_type: "Post", subject_id: "999", action: "other")

      results = Post.joins(:activities).where(activities: { action: "view" })
      expect(results).to contain_exactly(post)
    end
  end

  describe "bigint PK + text FK (Comment)" do
    it "adds CAST to the join SQL" do
      sql = Comment.joins(:activities).to_sql

      expect(sql).to include("CAST")
      expect(sql).to include("AS TEXT")
    end

    it "returns correct records" do
      comment = Comment.create!(body: "Great post")
      Activity.create!(subject: comment, action: "like")

      results = Comment.joins(:activities).where(activities: { action: "like" })
      expect(results).to contain_exactly(comment)
    end
  end

  describe "string PK + text FK (Document)" do
    it "does NOT add CAST (types are compatible)" do
      sql = Document.joins(:activities).to_sql

      expect(sql).not_to include("CAST")
    end

    it "returns correct records" do
      doc = Document.create!(id: "doc-uuid-123", name: "readme")
      Activity.create!(subject: doc, action: "download")

      results = Document.joins(:activities).where(activities: { action: "download" })
      expect(results).to contain_exactly(doc)
    end
  end
end
