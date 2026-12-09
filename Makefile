.PHONY: test run install

install:
	pip install -e .

test:
	PYTHONPATH=src python -m unittest discover -s tests -v

run:
	python -m tool_enshrouded_2026 --list
# cdb9-2b69
