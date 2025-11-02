#!/bin/bash

source venv/bin/activate

echo "Step 1: Converting CSV to XML"
cd scripts
python convert.py
cd ..

echo "Step 2: Validating XML"
java -jar tool/jing.jar schema/article.rng output/articles.xml

echo "Step 3: Inserting XML into MongoDB"
cd scripts
python transfer.py
cd ..

echo "Step 4: Exporting MongoDB data to JSON"
cd scripts
python export.py
cd ..

echo "Step 5: Launching data at http://localhost:8000"
cd viewer
python -m http.server 8000
