RSpec.describe "has_many :through with polymorphic associations" do
  it "adds CAST in the join SQL for Tag.joins(:posts)" do
    sql = Tag.joins(:posts).to_sql

    expect(sql).to include("CAST")
    expect(sql).to include("AS TEXT")
  end

  it "returns correct records through the polymorphic intermediate" do
    tag = Tag.create!(name: "ruby")
    post = Post.create!(title: "Rails tips")
    Tagging.create!(tag: tag, taggable: post)

    results = Tag.joins(:posts).where(posts: { title: "Rails tips" })
    expect(results).to contain_exactly(tag)
  end

  it "traverses has_many :through from Post to Tag" do
    tag = Tag.create!(name: "ruby")
    post = Post.create!(title: "Rails tips")
    Tagging.create!(tag: tag, taggable: post)

    expect(post.tags).to contain_exactly(tag)
  end
end
