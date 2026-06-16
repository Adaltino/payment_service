class Payment < ApplicationRecord
  enum :status, {
    pending: 0,
    processing: 1,
    approved: 2,
    refused: 3
  }

  enum :payment_method, {
    pix: 0,
    debit_card: 1,
    credit_card: 2
  }

  validates :external_order_id, presence: true
  validates :amount, presence: true
  validates :idempotency_key, presence: true, uniqueness: true
end
