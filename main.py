
# RideSharing Database Program
# This program creates tables, adds sample data, and runs SQL queries.

import mysql.connector
from getpass import getpass
import os

# Name of the database
database_name = "RideSharing"

# Find the folder where this Python file is saved
folder = os.path.dirname(os.path.abspath(__file__))


# Read SQL commands from a file
def read_sql_file(file_name):
    file_path = os.path.join(folder, file_name)

    file = open(file_path, "r")
    sql_text = file.read()
    file.close()

    # Remove SQL comments
    lines = sql_text.splitlines()
    clean_lines = []

    for line in lines:
        line = line.strip()

        if line != "" and not line.startswith("--"):
            clean_lines.append(line)

    sql_text = " ".join(clean_lines)

    # Separate commands using semicolons
    commands = sql_text.split(";")
    sql_commands = []

    for command in commands:
        command = command.strip()

        # Ignore empty commands and USE statements
        if command != "" and not command.upper().startswith("USE"):
            sql_commands.append(command)

    return sql_commands


# Ask for the MySQL login details
def get_connection(database=False):
    host = input("MySQL host [localhost]: ")

    if host == "":
        host = "localhost"

    username = input("MySQL username [root]: ")

    if username == "":
        username = "root"

    password = getpass("MySQL password: ")

    if database:
        connection = mysql.connector.connect(
            host=host,
            user=username,
            password=password,
            database=database_name
        )
    else:
        connection = mysql.connector.connect(
            host=host,
            user=username,
            password=password
        )

    return connection


# Create the database tables
def create_tables():
    try:
        connection = get_connection()
        cursor = connection.cursor()

        cursor.execute("CREATE DATABASE IF NOT EXISTS " + database_name)

        cursor.close()
        connection.close()

        connection = get_connection(True)
        cursor = connection.cursor()

        commands = read_sql_file("SchemaDesign.sql")

        for command in commands:
            cursor.execute(command)

        # Create the views
        view_commands = read_sql_file("Views.sql")

        for command in view_commands:
            cursor.execute(command)

        connection.commit()

        print("\nDatabase tables and views created successfully.")

        cursor.close()
        connection.close()

    except Exception as error:
        print("\nCould not create the tables:", error)


# Add sample data to the database
def populate_database():
    try:
        connection = get_connection(True)
        cursor = connection.cursor()

        commands = read_sql_file("PopulatedData.sql")

        for command in commands:
            cursor.execute(command)

        connection.commit()

        print("\nSample data added successfully.")

        cursor.close()
        connection.close()

    except Exception as error:
        print("\nCould not add sample data:", error)


# Run one of the saved SQL queries
def execute_queries():

    query_names = [
        "Ride Details",
        "Driver Completed Rides and Earnings",
        "Average Driver Ratings",
        "Passengers With No Rides",
        "Rides Above Average Fare",
        "Rides With Active Promotions",
        "Passengers With Above-Average Ride Counts",
        "Ratings Above Driver's Average",
        "Rides Above Average Pickup Location Fare",
        "Ride Cancellation Report"
    ]

    try:
        commands = read_sql_file("Queries.sql")

        print("\n========================================")
        print("          AVAILABLE QUERIES")
        print("========================================")

        for number in range(len(commands)):

            if number < len(query_names):
                print(str(number + 1) + ". " + query_names[number])

            else:
                print(str(number + 1) + ". SQL Query")

        print("\n0. Back to main menu")

        choice = input("\nChoose a query number: ")

        if choice == "0":
            return

        if not choice.isdigit() or int(choice) < 1 or int(choice) > len(commands):
            print("Invalid query number.")
            return

        connection = get_connection(True)
        cursor = connection.cursor()

        cursor.execute(commands[int(choice) - 1])

        # Display the query results
        if cursor.description:

            columns = cursor.column_names
            rows = cursor.fetchall()

            print("\n" + " | ".join(columns))
            print("-" * 80)

            for row in rows:
                print(" | ".join(str(value) for value in row))

            print("\n" + str(len(rows)) + " row(s) returned.")

        else:
            print("Query completed successfully.")

        cursor.close()
        connection.close()

    except Exception as error:
        print("\nError running query:", error)


# Main menu
def main():

    while True:

        print("\n========================================")
        print("          RIDESHARING DATABASE")
        print("========================================")
        print("1. Create Database Tables")
        print("2. Populate Database")
        print("3. Execute Queries")
        print("4. Exit")
        print("========================================")

        choice = input("Enter your choice: ")

        if choice == "1":
            create_tables()

        elif choice == "2":
            populate_database()

        elif choice == "3":
            execute_queries()

        elif choice == "4":
            print("Goodbye!")
            break

        else:
            print("Please enter 1, 2, 3, or 4.")


# Start the program
main()
