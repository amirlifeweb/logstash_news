def get_tbi(tbi_date, tbi_year, tbi_delimiter)
  # Get year and month
  date_year = tbi_date[0..3]
  date_month = tbi_date[5..6]

  # Check year for month
  if date_year.to_i <= tbi_year
    return "#{date_year}#{tbi_delimiter}00"
  end

  # Result
  "#{date_year}#{tbi_delimiter}#{date_month}"
end

######################### execution part #########################

def register(params)
  @tbi_field = params["field"]
  @tbi_year = params["year"].to_i
  @tbi_delimiter = params["delimiter"]

  if 0 == @tbi_year
    @tbi_year = 2015
  end
end

def filter(event)
  event.set("[@metadata][tbi_date]", get_tbi(event.get(@tbi_field), @tbi_year, @tbi_delimiter))
  [event]
end
