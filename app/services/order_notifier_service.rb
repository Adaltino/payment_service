class OrderNotifierService
  SHOP_URL = ENV["SHOP_API_URL"]

  def initialize(payment)
    @payment = payment
  end

  def call
    Faraday.patch(
      "#{SHOP_URL}/orders/#{payment.external_order_id}/payment_callback",
      request_body.to_json,
      headers
    )
  end

  private

  attr_reader :payment

  def request_body
    {
      status: payment.status
    }
  end

  def headers
    {
      "Content-Type" => "application/json",
      "Authorization" =>
        "Bearer #{ENV['SHOP_API_TOKEN']}"
    }
  end
end
