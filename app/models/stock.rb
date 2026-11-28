class Stock < ApplicationRecord
  belongs_to :ticker
  # ... other associations and validations
end
