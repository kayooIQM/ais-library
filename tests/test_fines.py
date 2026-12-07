from backend.jobs.daily import fine_for


def test_fine_limit():
    assert fine_for(3) == 30
    assert fine_for(100) == 500
    assert fine_for(0) == 0
