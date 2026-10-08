class BalanceSheet::HistoricalAccountScope
  def initialize(family, user: nil)
    @family = family
    @user = user
  end

  # The last date each disabled or closed account in `accounts` still counts
  # for (Account#active_until): the day before a disabled account was disabled,
  # or a closed account's closed_on. One definition for every historical
  # series -- net worth and the investment statement's -- so a closed account
  # leaves both charts on the same day.
  def self.active_until_dates(accounts)
    accounts.each_with_object({}) do |account, dates|
      active_until = account.active_until
      dates[account.id] = active_until if active_until
    end
  end

  def account_ids
    relation.pluck(:id)
  end

  def relation
    scope = family.accounts.historical.included_in_reports
    user.present? ? scope.included_in_finances_for(user) : scope
  end

  private
    attr_reader :family, :user
end
