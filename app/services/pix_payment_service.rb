class PixPaymentService
  def initialize(payment)
    @payment = payment
  end

  def call
    payment.update!(
      pix_token: SecureRandom.hex(10),
      pix_code: SecureRandom.uuid,
      expires_at: 15.minutes.from_now
    )

    {
      payment_url: "#{ENV['BANK_API_URL']}/pix/pay/#{payment.pix_code}",
      pix_code: payment.pix_code,
      expires_at: payment.expires_at
    }
  end

  private

  attr_reader :payment
end
