from django.db import models


class Reader(models.Model):
    """Читатель (M2). Статусы: ACTIVE, BLOCKED."""
    ticket_no = models.CharField('Номер билета', max_length=12, unique=True)
    full_name = models.CharField('ФИО', max_length=150)
    birth_date = models.DateField('Дата рождения')
    email = models.EmailField(blank=True)
    phone = models.CharField(max_length=20, blank=True)
    pd_consent = models.BooleanField('Согласие на обработку ПДн')
    status = models.CharField(max_length=10, default='ACTIVE')
    block_reason = models.CharField(max_length=200, blank=True)
# M2: регистрация читателя (ФТ02)
