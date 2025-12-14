defmodule FinanceCore.Repo do
  use Ecto.Repo,
    otp_app: :finance_core,
    adapter: Ecto.Adapters.Postgres
end
