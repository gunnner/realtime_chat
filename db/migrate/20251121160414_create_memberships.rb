class CreateMemberships < ActiveRecord::Migration[8.0]
  def change
    create_table :memberships do |t|
      t.references :user, null: false, foreign_key: true
      t.references :room, null: false, foreign_key: true
      t.datetime   :last_seen_at
      t.string     :role

      t.timestamps
    end

    add_index :memberships, %i[user_id room_id], unique: true
  end
end
