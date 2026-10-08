class Account::Search
  include ScopedSearch

  attribute :include_disabled, :boolean
  # Closed accounts are history. Like the app's account list, the API leaves
  # them out unless asked, for listing and for fetching one by id.
  attribute :include_closed, :boolean

  def accounts_scope
    return scope if include_disabled
    return scope.reportable if include_closed

    scope.visible
  end
end
