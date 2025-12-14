defmodule FinanceCore.Settlements.Repayment do
  use Ecto.Schema
  import Ecto.Changeset

  @moduledoc """
  상환 정보를 정의하는 Ecto 스키마입니다.

  이 스키마는 `repayments` 테이블에 매핑되며,
  각 정산에 대한 개별 상환 시도 및 그 결과를 기록합니다.
  """

  @statuses [:pending, :success, :failed] # 상환 상태 정의

  schema "repayments" do
    field :amount, :decimal
    field :status, Ecto.Enum, values: @statuses, default: :pending
    field :processed_at, :naive_datetime # 상환이 처리되거나 시도된 시점

    # Settlement 스키마와 N:1 관계 (하나의 정산에 여러 상환이 있을 수 있음)
    # settlement_id는 자동으로 생성됩니다.
    belongs_to :settlement, FinanceCore.Settlements.Settlement

    timestamps()
  end

  @doc """
  Repayment Changeset를 생성합니다.

  새로운 상환 데이터를 생성하거나 기존 데이터를 업데이트할 때 사용됩니다.
  """
  def changeset(repayment, attrs) do
    repayment
    |> cast(attrs, [:amount, :status, :processed_at, :settlement_id])
    |> validate_required([:amount, :status, :processed_at, :settlement_id])
    |> validate_number(:amount, greater_than: 0) # 금액은 0보다 커야 합니다.
    |> validate_inclusion(:status, @statuses) # 정의된 상태값만 허용합니다.
  end
end
