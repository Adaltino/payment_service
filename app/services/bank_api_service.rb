class BankApiService
  BASE_URL = ENV["BANK_API_URL"]

  def validate_card(card_number, cvv)
    response = Faraday.post(
      "#{BASE_URL}/cards/validate",
      {
        card_number: card_number,
        cvv: cvv
      }.to_json,
      headers
    )

    JSON.parse(response.body)
  end

  def debit(card_number, amount)
    response = Faraday.post(
      "#{BASE_URL}/transactions/debit",
      {
        card_number: card_number,
        amount: amount
      }.to_json,
      headers
    )

    JSON.parse(response.body)
  end

  def credit(card_number, amount)
    response = Faraday.post(
      "#{BASE_URL}/transactions/credit",
      {
        card_number: card_number,
        amount: amount
      }.to_json,
      headers
    )

    JSON.parse(response.body)
  end

  private

  def headers
    {
      "Content-Type" => "application/json",
      "Authorization" =>
        "Bearer #{ENV['BANK_API_TOKEN']}"
    }
  end
end
