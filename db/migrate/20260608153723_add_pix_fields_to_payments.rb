class AddPixFieldsToPayments < ActiveRecord::Migration[8.0]
  def change
    add_column :payments, :pix_token, :string
    add_column :payments, :pix_code, :string
    add_column :payments, :expires_at, :datetime
  end
end
