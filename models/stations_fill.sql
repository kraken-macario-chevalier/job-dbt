select
    station_id,
    name,
    bikes_available,
    docks_available,
    round(
        bikes_available / (bikes_available + docks_available), 2
    ) as fill_rate,
    case
        when bikes_available = 0 then 'empty'
        when docks_available = 0 then 'full'
        else 'ok'
    end as status
from {{ ref('stations') }}
where bikes_available + docks_available > 0
