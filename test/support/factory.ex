defmodule Budget.Factory do
  use ExMachina.Ecto, repo: Budget.Repo
  alias Budget.Finance

  def account_factory do
    %Finance.Account{
      name: sequence("account")
    }
  end

  def transfer_factory do
    %Finance.Transfer{
      due_by: Date.utc_today(),
      completed_at: Date.utc_today(),
      description: sequence("transfer"),
      from: build(:account),
      to: build(:account)
    }
  end

  def income_factory(transfer) do
    %Finance.Transfer{transfer | from: nil}
  end

  # def item_factory do
  #   transfer = build(:transfer)

  #   %Finance.Item{
  #     description: sequence("transfer item"),
  #     amount: transfer.amount,
  #     transfer: transfer
  #   }
  # end
end
