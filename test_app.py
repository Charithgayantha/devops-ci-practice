from app import add, subtract, multiply, health_check


def test_add():
    assert add(5, 3) == 8


def test_subtract():
    assert subtract(10, 4) == 6


def test_multiply():
    assert multiply(4, 5) == 20


def test_health_check():
    assert health_check() == {"status": "healthy"}
