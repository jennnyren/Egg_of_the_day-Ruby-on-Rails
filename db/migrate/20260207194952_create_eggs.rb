class CreateEggs < ActiveRecord::Migration[8.1]
  def change
    create_table :eggs do |t|
      t.string :species
      t.string :image_url

      t.timestamps
    end
  end
end
