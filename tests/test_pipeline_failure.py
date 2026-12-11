def test_pipeline_failure():
    """Intentional failure to verify the CI/CD deployment safety gate."""
    assert False, "Intentional CI/CD pipeline failure test"