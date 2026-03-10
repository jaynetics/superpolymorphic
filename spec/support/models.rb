class Activity < ActiveRecord::Base
  belongs_to :subject, polymorphic: true
end

class Post < ActiveRecord::Base
  has_many :activities, as: :subject, foreign_key: :subject_id
  has_many :taggings, as: :taggable, foreign_key: :taggable_id
  has_many :tags, through: :taggings
end

class Comment < ActiveRecord::Base
  has_many :activities, as: :subject, foreign_key: :subject_id
end

class Document < ActiveRecord::Base
  self.primary_key = "id"

  has_many :activities, as: :subject, foreign_key: :subject_id
end

class Tag < ActiveRecord::Base
  has_many :taggings
  has_many :posts, through: :taggings, source: :taggable, source_type: "Post"
end

class Tagging < ActiveRecord::Base
  belongs_to :taggable, polymorphic: true
  belongs_to :tag
end

class Author < ActiveRecord::Base
  has_many :articles
end

class Article < ActiveRecord::Base
  belongs_to :author
end
