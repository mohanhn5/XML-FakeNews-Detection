# XML-FakeNews-Detection 
This project identifies and classifies fake and real news articles. The process includes converting CSV data into XML, validating it, storing in MongoDB, and viewing the result in a browser.


# Project Folders
1. data/ → Contains original CSV files (Fake.csv and True.csv)
2. output/ → Stores the generated XML file (articles.xml)
3. schema/ → Holds the RelaxNG schema (article.rng)
4. tool/ → Includes jing.jar used for validation
5. scripts/ → Python files to convert, transfer, and export data
6. viewer/ → HTML viewer with search, filter, and full-article display
7. venv/ → A virtual environment helps run inbuilt and external libraries in an isolated setup.
8. run.sh → Shell file used to automate the project execution
9. MongoDB_queries.txt → This file contains Various MongoDB queries


# Steps to Run the Project
1. Open terminal and go to the Project folder:
    cd TTProject
2. Make the run script executable (only once):
    chmod +x run.sh
3. Run the project:
    ./run.sh


# Steps to Run the MongoDB queries
1. First Run project so it will create and insert data into the MongoDB database
2. Open the MongoDB shell :
    mongosh
3. Switch to the project database:
    use FakeNewsDB
4. Now Insert queries from MongoDB_queries.txt file
5. Once done with it Exit from MongoDB shell
    quit
     

# This commands will:
- Convert CSV to XML
- Validate XML using RelaxNG
- Insert into MongoDB
- Export all articles as JSON
- Launch a local HTML viewer


# Tools Used
- Python
- MongoDB
- XML + RelaxNG
- Java (for validation)
- HTML + JavaScript (for frontend)


# Output
- After running, open this in your browser:
    http://localhost:8000
(You can search, filter, sort, and expand articles inside the web viewer.)