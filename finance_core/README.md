# FinanceCore

`FinanceCore`는 Elixir와 Ecto를 사용하여 구축된 금융 정산 관리 시스템의 핵심 백엔드 애플리케이션입니다.

이 프로젝트는 사용자, 정산, 상환 간의 관계를 관리하며, 데이터베이스 스키마를 통해 금융 데이터의 일관성과 무결성을 보장합니다.

## 기능

- **사용자 관리**: 시스템의 기본 주체인 사용자의 정보를 관리합니다.
- **정산 관리**: 각 사용자에 대한 정산 정보를 생성하고 상태를 추적합니다.
- **상환 처리**: 각 정산에 대한 개별 상환 시도를 기록하고 관리합니다.

## 설치 및 설정

1. **의존성 설치**:
   ```sh
   mix deps.get
   ```

2. **데이터베이스 생성**:
   `config/config.exs` 파일에 설정된 데이터베이스 정보에 따라 아래 명령어로 데이터베이스를 생성합니다.
   ```sh
   mix ecto.create
   ```

3. **데이터베이스 마이그레이션**:
   테이블을 생성하고 스키마를 적용합니다.
   ```sh
   mix ecto.migrate
   ```

## 데이터베이스 스키마

### 사용자 (User)

사용자 정보를 정의합니다.

```elixir
# lib/finance_core/accounts/user.ex

defmodule FinanceCore.Accounts.User do
  use Ecto.Schema
  import Ecto.Changeset

  schema "users" do
    field :email, :string
    field :name, :string

    timestamps()
  end

  def changeset(user, attrs) do
    user
    |> cast(attrs, [:email, :name])
    |> validate_required([:email, :name])
    |> unique_constraint(:email)
  end
end
```

### 정산 (Settlement)

사용자가 상환해야 할 총액과 상태를 관리합니다.

```elixir
# lib/finance_core/settlements/settlement.ex

defmodule FinanceCore.Settlements.Settlement do
  use Ecto.Schema
  import Ecto.Changeset

  @statuses [:pending, :processing, :completed, :failed]

  schema "settlements" do
    field :amount, :decimal
    field :status, Ecto.Enum, values: @statuses, default: :pending
    field :settled_at, :naive_datetime

    belongs_to :user, FinanceCore.Accounts.User

    timestamps()
  end

  def changeset(settlement, attrs) do
    settlement
    |> cast(attrs, [:amount, :status, :settled_at, :user_id])
    |> validate_required([:amount, :status, :settled_at, :user_id])
    |> validate_number(:amount, greater_than: 0)
    |> validate_inclusion(:status, @statuses)
  end
end
```

### 상환 (Repayment)

개별 상환 시도 및 결과를 기록합니다.

```elixir
# lib/finance_core/settlements/repayment.ex

defmodule FinanceCore.Settlements.Repayment do
  use Ecto.Schema
  import Ecto.Changeset

  @statuses [:pending, :success, :failed]

  schema "repayments" do
    field :amount, :decimal
    field :status, Ecto.Enum, values: @statuses, default: :pending
    field :processed_at, :naive_datetime

    belongs_to :settlement, FinanceCore.Settlements.Settlement

    timestamps()
  end

  def changeset(repayment, attrs) do
    repayment
    |> cast(attrs, [:amount, :status, :processed_at, :settlement_id])
    |> validate_required([:amount, :status, :processed_at, :settlement_id])
    |> validate_number(:amount, greater_than: 0)
    |> validate_inclusion(:status, @statuses)
  end
end
```

## 데이터베이스 마이그레이션

Ecto 마이그레이션 파일은 아래와 같이 테이블과 인덱스를 생성합니다.

```elixir
# priv/repo/migrations/20251213141639_create_finance_tables.exs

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
      add :amount, :decimal, precision: 10, scale: 2, null: false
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
```