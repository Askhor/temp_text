py=.venv/bin/python
pip=.venv/bin/pip
user=guenthner
program-name=temp_text

install_dependencies:
	$(pip) install build hatchling twine

set_user:
	cp ~/.pypirc_$(user) ~/.pypirc

build: clean version
	$(py) -m build

version:
	vinc

clean:
	mkdir dist -p
	touch dist/fuck
	rm dist/*

upload: set_user build
	$(py) -m twine upload --repository pypi dist/* $(flags)
