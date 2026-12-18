import pytest
from lib import average


def test_average():
    values = [11, -11, 10, 20]
    expected_result = 7.5

    actual_result = average(values)

    assert actual_result == expected_result


def test_average_negative_numbers():
    assert average([-10, -20, -30]) == -20


def test_average_single_value():
    assert average([10]) == 10


def test_average_empty_list():
    with pytest.raises(ValueError):
        average([])