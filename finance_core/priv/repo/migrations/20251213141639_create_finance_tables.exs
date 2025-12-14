defmodule FinanceCore.Repo.Migrations.CreateFinanceTables do
  use Ecto.Migration

  def change do
    create table(:users) do
      add :email, :string, null: false
      add :name, :string, null: false

      timestamps()
    end

    create unique_index(:users, [:email])

    create table(:settlements) do
      add :user_id, references(:users, on_delete: :nothing), null: false
      add :amount, :decimal, precision: 10, scale: 2, null: false # 예: 총 10자리, 소수점 이하 2자리
      add :status, :string, null: false
      add :settled_at, :naive_datetime, null: false

      timestamps()
    end

    create index(:settlements, [:user_id])

    create table(:repayments) do
      add :settlement_id, references(:settlements, on_delete: :nothing), null: false
      add :amount, :decimal, precision: 10, scale: 2, null: false
      add :status, :string, null: false
      add :processed_at, :naive_datetime, null: false

      timestamps()
    end

    create index(:repayments, [:settlement_id])
  end
end
