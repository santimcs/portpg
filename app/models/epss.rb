class Epss < ApplicationRecord
    self.table_name = 'epss'
  belongs_to :ticker, foreign_key: 'ticker_id'
end
