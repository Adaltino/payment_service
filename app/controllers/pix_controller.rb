class PixController < ApplicationController
  def show
    payment = Payment.find_by!(
      pix_code: params[:pix_code]
    )

    render json: {
      merchant: "System Shop",
      amount: payment.amount,
      status: payment.status,
      expires_at: payment.expires_at
    }
  end

  def confirm
    payment = Payment.find_by!(
      pix_code: params[:pix_code]
    )

    return render json: {
      status: "already_approved"
    } if payment.approved?

    return render json: {
      error: "PIX expired"
    }, status: :unprocessable_entity if payment.expires_at < Time.current

    payment.approved!

    OrderNotifierService.new(payment).call

    render json: {
      status: "success"
    }
  end
end
