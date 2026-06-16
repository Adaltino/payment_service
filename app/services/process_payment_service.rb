class ProcessPaymentService
  def initialize(payment)
    @payment = payment
    @bank_api = BankApiService.new
  end

  def call
    if payment.pix?
      process_payment
      payment
    else
      validate_account!
      process_payment
      notify_order
      payment
    end
  end

  private

  attr_reader :payment, :bank_api

  def validate_account!
    response = bank_api.validate_card(payment.card_number, payment.cvv)

    raise "Account blocked" if response["status"] == "blocked"
    raise "Account inactive" if response["status"] == "inactive"
  end

  def process_payment
    case payment.payment_method.to_sym

    when :debit_card
      process_debit

    when :credit_card
      process_credit

    when :pix
      process_pix

    else
      raise "Invalid payment method"
    end
  end

  def process_debit
    response = bank_api.debit(payment.card_number, payment.amount)

    update_payment_status(response)
  end

  def process_credit
    response = bank_api.credit(payment.card_number, payment.amount)

    update_payment_status(response)
  end

  def update_payment_status(response)
    if response["status"] == "approved"
      payment.approved!
    else
      payment.refused!
    end
  end

  def process_pix
    PixPaymentService.new(payment).call
  end

  def notify_order
    OrderNotifierService.new(payment).call
  end
end
