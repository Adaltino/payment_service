class PaymentsController < ApplicationController
  def create
    existing_payment = Payment.find_by(
      idempotency_key: payment_params[:idempotency_key]
    )

    if existing_payment
      return render json: existing_payment
    end

    payment = Payment.create!(
      payment_params.merge(
        status: :pending
      )
    )

    payment.processing!

    ProcessPaymentService.new(payment).call

    render json: payment
  rescue => error
    render json: {
      error: error.message
    }, status: :unprocessable_entity
  end

  private

  def payment_params
    params.require(:payment).permit(
      :external_order_id,
      :amount,
      :payment_method,
      :installments,
      :card_number,
      :cvv,
      :expiration_date,
      :holder_name,
      :idempotency_key
    )
  end
end
