PYTHON=python3

.PHONY: format lint typecheck test run prepare requirements

format:
	ruff format .

lint:
	ruff check .

typecheck:
	mypy .

test:
	pytest

run:
	python3 main.py

install-deps:
	pip install -r requirements.txt

requirements:
	pip freeze > requirements.txt

prepare: format lint typecheck test requirements
