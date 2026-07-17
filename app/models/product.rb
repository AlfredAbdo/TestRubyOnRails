class Product < ApplicationRecord
  include Notifications

  has_one_attached :featured_image
  has_rich_text :description

  validates :name, presence: true
  validates :inventory_count, numericality: { greater_than_or_equal_to: 0 }

  before_save :update_plain_description

  scope :search_by_query, ->(query) {
    # v1:
    # joins(:rich_text_description)
    #   .where("products.name LIKE :q OR action_text_rich_texts.body LIKE :q", q: "%#{sanitize_sql_like(query)}%")

    # v2:
    # where("name LIKE :q OR description_plain LIKE :q", q: "%#{sanitize_sql_like(query)}%")

    # v3:
    sanitized_query = "%#{sanitize_sql_like(query)}%"
    where("name LIKE ?", sanitized_query).or(where("description_plain LIKE ?", sanitized_query))
  }


  def as_json(options = {})
    result = super(
      {
        except: [ :created_at, :updated_at, :description_plain ]
      }.merge(options)
    )

    result[:description] = self.description&.body

    result
  end


  private
    def update_plain_description
      self.description_plain = description.to_plain_text
    end
end
