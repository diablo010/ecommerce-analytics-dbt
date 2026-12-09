

{{ config(materialized='table') }}

with dates as (

    select
        dateadd(
            day,
            seq4(),
            '2020-01-01'::date
        ) as calendar_date

    from table(generator(rowcount => 1000))

)

select
    to_number(to_char(calendar_date, 'YYYYMMDD')) as date_sk
  , calendar_date

  , day(calendar_date) as day_of_month
  , dayname(calendar_date) as day_name
  , dayofweek(calendar_date) as day_of_week

  , weekofyear(calendar_date) as week_of_year

  , month(calendar_date) as month_number
  , monthname(calendar_date) as month_name

  , quarter(calendar_date) as quarter_number
  , 'Q' || quarter(calendar_date) as quarter_name

  , year(calendar_date) as year_number

  , iff(dayofweek(calendar_date) in (0,6), true, false) as is_weekend

  , last_day(calendar_date) = calendar_date as is_month_end

from dates
