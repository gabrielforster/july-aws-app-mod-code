#!/bin/bash

echo "Creating a new virtualenv..."
rm -rf env || true     
python3 -m venv env
echo "Done, now you need to activate it. Run:"

echo "source env/bin/activate"
echo "Activating this Python3 Virtual Env:"
source "./env/bin/activate"
if [ -z "${VIRTUAL_ENV}" ]; then echo "Not inside a virtualenv."; exit 1; fi

echo "Upgrading pip..."
pip install --upgrade pip
echo "Updating pip packages:"
pip install -r "requirements.txt"

echo "Self installing this package in edit mode:"
pip install -e .
echo "You are ready to go ;-)"

if [ -z "${VIRTUAL_ENV}" ]; then echo "Not inside a virtualenv."; exit 1; fi
echo "Upgrading pip..."
pip install --upgrade pip
echo "Updating pip packages:"
pip install -r "requirements_dev.txt"

echo "Executing unit tests..." 
tox
