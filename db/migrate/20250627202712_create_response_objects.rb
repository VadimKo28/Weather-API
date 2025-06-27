class CreateResponseObjects < ActiveRecord::Migration[7.2]
  def change
    create_table :response_objects do |t|
      t.string :code
      t.string :resourse_name
      t.json :body
      t.timestamps
    end
  end
end
