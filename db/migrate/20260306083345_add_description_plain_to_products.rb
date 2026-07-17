class AddDescriptionPlainToProducts < ActiveRecord::Migration[8.1]
  def change
    add_column :products, :description_plain, :text
  end
end
