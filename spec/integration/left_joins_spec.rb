RSpec.describe "left_joins with polymorphic associations" do
  it "adds CAST with LEFT OUTER JOIN for integer PK" do
    sql = Post.left_joins(:activities).to_sql

    expect(sql).to include("CAST")
    expect(sql).to include("AS TEXT")
    expect(sql).to include("LEFT OUTER JOIN")
  end

  it "returns all posts including those without activities" do
    post_with = Post.create!(title: "Active")
    post_without = Post.create!(title: "Inactive")
    Activity.create!(subject: post_with, action: "view")

    results = Post.left_joins(:activities).distinct
    expect(results).to contain_exactly(post_with, post_without)
  end
end
