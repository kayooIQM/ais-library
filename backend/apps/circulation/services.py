"""M4 Обслуживание: выдача и возврат (заготовка)."""
from datetime import timedelta

from django.db import transaction
from django.utils import timezone

LOAN_DAYS = 14


class IssueDenied(Exception):
    pass


@transaction.atomic
def issue(reader, copy):
    """ФТ10: атомарная выдача. Экземпляр блокируется (SELECT ... FOR UPDATE)."""
    copy = type(copy).objects.select_for_update().get(pk=copy.pk)
    if copy.status != 'AVAILABLE':
        raise IssueDenied(f'Экземпляр недоступен: {copy.status}')
    copy.status = 'ON_LOAN'
    copy.save(update_fields=['status'])
    due = timezone.localdate() + timedelta(days=LOAN_DAYS)
    return copy.loans.create(reader=reader, due_at=due)
# НФТ4: блокировка строки экземпляра при выдаче
