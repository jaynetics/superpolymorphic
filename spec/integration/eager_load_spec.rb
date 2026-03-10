RSpec.describe "eager_load with polymorphic associations" do
  it "adds CAST in the JOIN SQL" do
    sql = Post.eager_load(:activities).to_sql

    expect(sql).to include("CAST")
    expect(sql).to include("AS TEXT")
    expect(sql).to include("LEFT OUTER JOIN")
  end

  it "loads associated records correctly" do
    post = Post.create!(title: "Hello")
    activity = Activity.create!(subject: post, action: "view")

    loaded_post = Post.eager_load(:activities).find(post.id)
    expect(loaded_post.activities).to contain_exactly(activity)
  end
end
