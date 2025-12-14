defmodule FinanceCore.Settlements.Settlement do
  use Ecto.Schema
  import Ecto.Changeset

  @moduledoc """
  정산 정보를 정의하는 Ecto 스키마입니다.

  이 스키마는 `settlements` 테이블에 매핑되며,
  각 사용자가 상환해야 할 총 금액과 그 상태를 관리합니다.
  """

  @statuses [:pending, :processing, :completed, :failed] # 정산 상태 정의

  schema "settlements" do
    field :amount, :decimal
    field :status, Ecto.Enum, values: @statuses, default: :pending
    field :settled_at, :naive_datetime # 정산이 이루어져야 할 시점

    # User 스키마와 N:1 관계 (하나의 사용자가 여러 정산을 가질 수 있음)
    # user_id는 자동으로 생성됩니다.
    belongs_to :user, FinanceCore.Accounts.User

    timestamps()
  end

  @doc """
  Settlement Changeset를 생성합니다.

  새로운 정산 데이터를 생성하거나 기존 데이터를 업데이트할 때 사용됩니다.
  """
  def changeset(settlement, attrs) do
    settlement
    |> cast(attrs, [:amount, :status, :settled_at, :user_id])
    |> validate_required([:amount, :status, :settled_at, :user_id])
    |> validate_number(:amount, greater_than: 0) # 금액은 0보다 커야 합니다.
    |> validate_inclusion(:status, @statuses) # 정의된 상태값만 허용합니다.
  end
end
