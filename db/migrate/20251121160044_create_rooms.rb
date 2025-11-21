class CreateRooms < ActiveRecord::Migration[8.0]
  def change
    create_table :rooms do |t|
      t.string  :name
      t.integer :creator_id

      t.timestamps
    end

    add_index :rooms, :creator_id
  end
end
