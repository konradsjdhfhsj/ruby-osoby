class CreateLudzies < ActiveRecord::Migration[8.0]
  def change
    create_table :ludzies do |t|
      t.string :imie
      t.string :nazwisko
      t.integer :wiek
      t.text :opis

      t.timestamps
    end
  end
end
