class AddCardFieldsToPayments < ActiveRecord::Migration[8.0]
  def change
    add_column :payments, :installments, :integer
    add_column :payments, :card_number, :string
    add_column :payments, :cvv, :string
    add_column :payments, :expiration_date, :string
    add_column :payments, :holder_name, :string
  end
end
