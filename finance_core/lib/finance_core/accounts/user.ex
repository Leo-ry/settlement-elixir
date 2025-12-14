defmodule FinanceCore.Accounts.User do
  use Ecto.Schema
  import Ecto.Changeset

  @moduledoc """
  사용자 정보를 정의하는 Ecto 스키마입니다.

  이 스키마는 `users` 테이블에 매핑되며,
  정산 시스템의 주체가 되는 사용자의 기본 정보를 담습니다.
  """

  schema "users" do
    field :email, :string
    field :name, :string

    timestamps()
  end

  @doc """
  사용자 Changeset를 생성합니다.

  유효성 검사 및 데이터 변환을 처리합니다.
  """
  def changeset(user, attrs) do
    user
    |> cast(attrs, [:email, :name])
    |> validate_required([:email, :name])
    |> unique_constraint(:email) # 이메일은 고유해야 합니다.
  end
end
