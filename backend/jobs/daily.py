"""M8 Планировщик: ежедневная проверка (запускается cron)."""
FINE_PER_DAY = 10
FINE_LIMIT = 500  # предел за одну выдачу (БП)


def fine_for(days_overdue: int) -> int:
    """ФТ19–ФТ20: сумма пересчитывается заново, повторный запуск её не меняет."""
    return min(FINE_PER_DAY * max(days_overdue, 0), FINE_LIMIT)
