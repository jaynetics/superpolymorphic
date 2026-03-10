ActiveRecord::Schema.define do
  create_table :posts, force: true do |t|
    # integer PK (default for SQLite)
    t.string :title
  end

  create_table :comments, force: true do |t|
    # bigint PK (default)
    t.string :body
  end

  create_table :documents, force: true, id: false do |t|
    t.string :id, primary_key: true
    t.string :name
  end

  create_table :activities, force: true do |t|
    t.string :subject_type
    t.string :subject_id
    t.string :action
  end

  create_table :taggings, force: true do |t|
    t.string :taggable_type
    t.string :taggable_id
    t.integer :tag_id
  end

  create_table :tags, force: true do |t|
    t.string :name
  end

  # For testing non-polymorphic associations (no type mismatch)
  create_table :authors, force: true do |t|
    t.string :name
  end

  create_table :articles, force: true do |t|
    t.integer :author_id
    t.string :title
  end
end
