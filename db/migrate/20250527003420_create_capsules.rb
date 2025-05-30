class CreateCapsules < ActiveRecord::Migration[8.0]
  def change
    create_table :capsules do |t|
      t.references :sender, foreign_key: {to_table: :users}
      t.references :recipient, foreign_key: {to_table: :users}
      t.text :content
      t.datetime :open_at

      t.timestamps
    end
  end
end
